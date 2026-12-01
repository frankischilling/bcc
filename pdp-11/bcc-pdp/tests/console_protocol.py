#!/usr/bin/env python3
"""Check completion framing independently of the simulator and console transport."""
from pathlib import Path
import importlib.util
import socket
import unittest
from unittest.mock import Mock

path = Path(__file__).resolve().parents[1] / 'tools/console_protocol.py'
spec = importlib.util.spec_from_file_location('guest_console_protocol', path)
protocol = importlib.util.module_from_spec(spec)
spec.loader.exec_module(protocol)


class ConsoleProtocol(unittest.TestCase):
    marker = 'bccdone_0123456789abcdef'

    def frame(self, output, echo=True, crlf=False):
        line = protocol.command_line('./a.out one', self.marker)
        text = (line + '\n' if echo else '') + output + '\n' + self.marker + '\n# '
        if crlf:
            text = text.replace('\n', '\r\n')
        return line, text.encode('latin-1')

    def test_telnet_fragmentation(self):
        # Include every option verb, an escaped data byte, and escaped IAC
        # inside a subnegotiation that contains prompt-shaped text.
        wire = (b'A\xff\xfb\x01\xff\xfc\x02B\xff\xfd\x03\xff\xfe\x04'
                b'\xff\xffC\xff\xf1\xff\xfa\x18# \xff\xffX\xff\xf0D')
        partitions = [[wire], [bytes([byte]) for byte in wire]]
        partitions.extend([wire[:i], wire[i:]] for i in range(1, len(wire)))
        for chunks in partitions:
            with self.subTest(chunks=chunks):
                conn = Mock()
                conn.recv.side_effect = chunks + [b'']
                console = protocol.TelnetConsole(conn)
                self.assertEqual(b''.join(console.read() for _ in chunks), b'AB\xffCD')
                with self.assertRaises(EOFError):
                    console.read()

    def test_interrupted_console(self):
        reader, writer = socket.socketpair()
        with reader, writer:
            console = protocol.TelnetConsole(reader)
            reader.setblocking(False)
            with self.assertRaises(BlockingIOError):
                console.read()
            writer.sendall(b'prefix\xff')
            self.assertEqual(console.read(), b'prefix')
            writer.shutdown(socket.SHUT_WR)
            with self.assertRaises(EOFError):
                console.read()

    def test_command_transcript_respects_guest_echo(self):
        for echo in (True, False):
            line, raw = self.frame('result\n', echo=echo)
            expected = ('./a.out one\n' if echo else '') + 'result\n'
            self.assertEqual(protocol.program_output(raw, line, self.marker, show_command='./a.out one'), expected)

    def test_round_trip(self):
        for output in ('', 'OK\n', 'no newline', '# ', '# OK\n', '\n\n', 'A\0B'):
            for echo in (True, False):
                for crlf in (True, False):
                    with self.subTest(output=output, echo=echo, crlf=crlf):
                        line, raw = self.frame(output, echo, crlf)
                        self.assertTrue(protocol.completion_pattern(self.marker).search(raw))
                        self.assertEqual(protocol.program_output(raw, line, self.marker), output)

    def test_historical_echo_trailing_space(self):
        line, raw = self.frame('OK\n')
        raw = raw.replace(self.marker.encode() + b'\n# ', self.marker.encode() + b' \n# ')
        self.assertTrue(protocol.completion_pattern(self.marker).search(raw))
        self.assertEqual(protocol.program_output(raw, line, self.marker), 'OK\n')

    def test_plain_prompt_is_not_completion(self):
        self.assertIsNone(protocol.completion_pattern(self.marker).search(b'./a.out\r\n# '))

    def test_command_echo_is_not_completion(self):
        line = protocol.command_line('./a.out', self.marker)
        self.assertIsNone(protocol.completion_pattern(self.marker).search(line.encode() + b'\r\n# '))

    def test_marker_without_prompt_is_not_completion(self):
        self.assertIsNone(protocol.completion_pattern(self.marker).search(b'\n' + self.marker.encode() + b'\n'))

    def test_partial_frames(self):
        line, raw = self.frame('OK\n')
        for end in range(len(raw)):
            self.assertIsNone(protocol.completion_pattern(self.marker).search(raw[:end]))
            with self.assertRaises(ValueError):
                protocol.program_output(raw[:end], line, self.marker)

    def test_wrong_marker(self):
        line, raw = self.frame('OK\n')
        with self.assertRaises(ValueError):
            protocol.program_output(raw, line, 'different')

    def test_compiler_failure(self):
        output = b'bcc: compiler stack exhausted\nb: pass failed\n'
        self.assertTrue(protocol.compile_failure(output, False))
        self.assertTrue(protocol.compile_failure(output, False, 'compiler stack exhausted'))
        self.assertFalse(protocol.compile_failure(output, True))
        self.assertFalse(protocol.compile_failure(output, False, 'different error'))
        self.assertFalse(protocol.compile_failure(b'compiler stack exhausted\n', False))
        self.assertFalse(protocol.compile_failure(b'I\nII\n', False))
        self.assertTrue(protocol.compile_failure(b'b: assembler failed\n', False))

    def test_oversized_program_failure(self):
        output = b'b ./v1.b\r\nI\r\nII\r\nb: program exceeds 16 KB\r\n# '
        self.assertTrue(protocol.compile_failure(output, False))
        self.assertTrue(protocol.compile_failure(output, False, 'program exceeds 16 KB'))
        self.assertFalse(protocol.compile_failure(output, True))
        self.assertFalse(protocol.compile_failure(output, False, 'compiler stack exhausted'))
        self.assertFalse(protocol.compile_failure(b'echo b: program exceeds 16 KB\n', False))
        self.assertFalse(protocol.compile_failure(b'b: program exceeds 16 KB extra\n', False))

    def test_unresolved_relocation_failure(self):
        for diagnostic in ('unresolved assembler relocation', 'missing assembler relocation',
                           'truncated assembler relocation'):
            output = b'I\nII\n' + f'b: {diagnostic}\n'.encode()
            self.assertTrue(protocol.compile_failure(output, False, diagnostic))
            self.assertFalse(protocol.compile_failure(output, True, diagnostic))
            self.assertFalse(protocol.compile_failure(output, False, 'different error'))

    def test_stage_chunks(self):
        raw = b'command echo\r\nBCC_STAGE templates\r\nBCC_STAGE library\n'
        for split in range(len(raw) + 1):
            progress = protocol.StageProgress()
            stages = progress.feed(raw[:split]) + progress.feed(raw[split:])
            self.assertEqual(stages, ['templates', 'library'])
        progress = protocol.StageProgress()
        stages = []
        for byte in raw:
            stages += progress.feed(bytes([byte]))
        self.assertEqual(stages, ['templates', 'library'])

    def test_stage_partial_line(self):
        progress = protocol.StageProgress()
        self.assertEqual(progress.feed(b'BCC_STAGE engine'), [])
        self.assertEqual(progress.feed(b'\r'), ['engine'])
        self.assertEqual(progress.feed(b'\n'), [])

    def test_stage_rejects_controls_and_prefixes(self):
        progress = protocol.StageProgress()
        for raw in (b'# BCC_STAGE engine\n', b'BCC_STAGE engine\x1b[2J\n',
                    b'BCC_STAGE \n', b'BCC_STAGE a\0b\n', b'BCC_STAGE \xff\n',
                    b'BCC_STAGE ' + b'a' * 33 + b'\n'):
            self.assertEqual(progress.feed(raw), [])
        self.assertEqual(progress.feed(b'BCC_STAGE engine\n'), ['engine'])

    def test_stage_discards_long_lines(self):
        progress = protocol.StageProgress()
        self.assertEqual(progress.feed(b'x' * 10000), [])
        self.assertLessEqual(len(progress.line), 64)
        self.assertEqual(progress.feed(b'BCC_STAGE engine\n'), [])
        self.assertEqual(progress.feed(b'BCC_STAGE engine\n'), ['engine'])

    def test_execution_timeout(self):
        for value, expected in [('1', 1), ('0.5', 0.5), ('1800', 1800)]:
            self.assertEqual(protocol.positive_seconds(value), expected)
        for value in ('0', '-1', 'nan', 'inf', '-inf', '1e999', 'bad'):
            with self.assertRaises(ValueError):
                protocol.positive_seconds(value)

    def test_reject_marker_metacharacters(self):
        for marker in ('', 'a;b', 'a b', 'a\nb', '$x', "'x'"):
            with self.assertRaises(ValueError):
                protocol.command_line('./a.out', marker)


if __name__ == '__main__':
    unittest.main()
