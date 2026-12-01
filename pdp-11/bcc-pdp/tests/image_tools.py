#!/usr/bin/env python3
"""Regression checks for safe V1 images and offset-preserving tool overlays."""
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile
import sys
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'tools'))
from v1_image import inspect, DATA_LIMIT, RF_BLOCKS, BLOCK
from prepare_v1_tools import relocate
from apout_image import native_image, test_image


class ImageSafety(unittest.TestCase):
    def image(self, reserved=True):
        data = bytearray(RF_BLOCKS*BLOCK)
        struct.pack_into('<H', data, 0, 128)
        data[2:130] = b'\xff'*128
        struct.pack_into('<H', data, 130, 32)
        if reserved:
            for block in range(DATA_LIMIT, RF_BLOCKS):
                data[2+block//8] &= ~(1 << (block%8))
        return data

    def test_rebuild_preserves_installed_disks_on_bad_rf(self):
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            tools = work / 'native/tools'
            tools.mkdir(parents=True)
            for name in ('rebuild_v1.sh', 'native-lock.sh', 'v1_image.py', 'prepare_v1_tools.py'):
                shutil.copy(Path(__file__).resolve().parents[1] / 'tools' / name, tools / name)
            v1 = work / 'unix-v1'
            build = v1 / 'build'
            installed = v1 / 'images'
            build.mkdir(parents=True)
            installed.mkdir()
            bins = v1 / 'prototype/bin'
            bins.mkdir(parents=True)
            (bins / 'as').write_bytes(b'/tmp/atm1a\0/tmp/atm2a\0/tmp/atm3a\0')
            (bins / 'cc').write_bytes(b'/tmp/ctm0a\0')
            (build / 'Makefile').write_text(
                'protofs:\n\tcp -R ../prototype root\n\ttouch protofs\n'
                'unix:\n\ttouch unix\n'
                'images: rf0.dsk rk0.dsk\n'
                'rf0.dsk:\n\tcp ../candidate $@\n'
                'rk0.dsk:\n\techo replacement > $@\n'
                'install: rf0.dsk rk0.dsk\n\tcp rf0.dsk rk0.dsk ../images/\n')
            for disk in ('rf0.dsk', 'rk0.dsk'):
                (installed / disk).write_bytes(b'previous ' + disk.encode())
            candidate = self.image(False)
            struct.pack_into('<HHHH', candidate, 2 * BLOCK + 42 * 32,
                             0o100000, 1, 1, DATA_LIMIT)
            (v1 / 'candidate').write_bytes(candidate)
            command = ['sh', str(tools / 'rebuild_v1.sh')]
            failure = subprocess.run(command, capture_output=True, timeout=30)
            self.assertNotEqual(failure.returncode, 0)
            self.assertIn(b'uses reserved block', failure.stderr)
            for disk in ('rf0.dsk', 'rk0.dsk'):
                self.assertEqual((installed / disk).read_bytes(), b'previous ' + disk.encode())
            (v1 / 'candidate').write_bytes(self.image(False))
            subprocess.run(command, check=True, capture_output=True, timeout=30)
            self.assertEqual(inspect((installed / 'rf0.dsk').read_bytes()), DATA_LIMIT)
            self.assertEqual((installed / 'rk0.dsk').read_bytes(), b'replacement\n')

    def test_reserved(self):
        self.assertEqual(inspect(self.image()), DATA_LIMIT)

    def test_free_swap_rejected(self):
        with self.assertRaisesRegex(ValueError, 'incorrectly marked free'):
            inspect(self.image(False))

    def test_reserved_file_rejected(self):
        data = self.image()
        offset = 2*BLOCK+42*32
        struct.pack_into('<HHHH', data, offset, 0o100000, 1, 512, DATA_LIMIT)
        with self.assertRaisesRegex(ValueError, 'uses reserved block'):
            inspect(data)

    def test_reserved_indirect_rejected(self):
        data = self.image()
        offset = 2*BLOCK+42*32
        struct.pack_into('<HHHH', data, offset, 0o110000, 1, 512, 100)
        struct.pack_into('<H', data, 100*BLOCK, DATA_LIMIT)
        with self.assertRaisesRegex(ValueError, 'uses reserved block'):
            inspect(data)

    def test_sparse_file_keeps_logical_block_positions(self):
        for flags in (0o100000, 0o110000):
            with self.subTest(flags=flags):
                data = self.image()
                offset = 2*BLOCK+42*32
                struct.pack_into('<HHHHH', data, offset, flags, 1, BLOCK, 0, DATA_LIMIT)
                self.assertEqual(inspect(data), DATA_LIMIT)
                struct.pack_into('<H', data, offset + 6, DATA_LIMIT)
                with self.assertRaisesRegex(ValueError, 'uses reserved block'):
                    inspect(data)

    def test_small_file_rejects_size_beyond_direct_pointers(self):
        data = self.image()
        offset = 2*BLOCK+42*32
        struct.pack_into('<HHH', data, offset, 0o100000, 1, 8*BLOCK + 1)
        with self.assertRaisesRegex(ValueError, 'exceeds direct block capacity'):
            inspect(data)

    def test_truncated_rejected(self):
        with self.assertRaisesRegex(ValueError, 'truncated'):
            inspect(self.image()[:BLOCK])

    def test_tool_offsets(self):
        original = b'code\xff/tmp/atm1a\0tail'
        result = relocate(original, [b'/tmp/atm1a\0'])
        self.assertEqual(result, b'code\xff/usr/atm1a\0tail')
        self.assertEqual(len(result), len(original))

    def test_missing_template_rejected(self):
        with self.assertRaises(ValueError):
            relocate(b'other', [b'/tmp/atm1a\0'])

    def test_duplicate_template_rejected(self):
        with self.assertRaises(ValueError):
            relocate(b'/tmp/atm1a\0'*2, [b'/tmp/atm1a\0'])

    def test_native_strips_incompatible_metadata(self):
        source = struct.pack('<8H', 0o407, 4, 0, 0, 24, 0, 0, 0) + b'code' + bytes(28)
        self.assertEqual(native_image(source), struct.pack('<6H', 0o405, 16, 0, 0, 0, 0) + b'code')

    def test_native_rejects_short_header(self):
        with self.assertRaisesRegex(ValueError, 'short assembler'):
            native_image(bytes(15))

    def test_native_rejects_wrong_magic(self):
        with self.assertRaisesRegex(ValueError, 'magic'):
            native_image(bytes(16))

    def test_native_rejects_data_and_bss(self):
        for data, bss in ((2, 0), (0, 2)):
            with self.assertRaisesRegex(ValueError, 'data/bss'):
                native_image(struct.pack('<8H', 0o407, 4, data, bss, 0, 0, 0, 0) + bytes(6))

    def test_native_rejects_truncated_text(self):
        with self.assertRaisesRegex(ValueError, 'truncated'):
            native_image(struct.pack('<8H', 0o407, 8, 0, 0, 0, 0, 0, 0) + bytes(4))

    def test_native_checks_relocation_before_stripping(self):
        header = struct.pack('<8H', 0o407, 4, 0, 0, 0, 0, 0, 0)
        for relocation in (0o10, 0o31, 0o177770):
            with self.subTest(relocation=relocation), self.assertRaisesRegex(ValueError, 'unresolved'):
                native_image(header + b'code' + struct.pack('<2H', 0, relocation))
        with self.assertRaisesRegex(ValueError, 'truncated assembler relocation'):
            native_image(header + b'code' + bytes(2))
        with self.assertRaisesRegex(ValueError, 'missing assembler relocation'):
            native_image(header[:-2] + b'\x01\x00' + b'code')
        self.assertEqual(native_image(header + b'code' + struct.pack('<2H', 2, 3))[12:], b'code')

    def test_native_rejects_large_or_odd_text(self):
        for length, diagnostic in ((16374, '16 KB'), (3, 'odd')):
            with self.assertRaisesRegex(ValueError, diagnostic):
                native_image(struct.pack('<8H', 0o407, length, 0, 0, 0, 0, 0, 0) + bytes(length))

    def test_observer_preserves_native_text(self):
        native = struct.pack('<6H', 0o405, 16, 0, 0, 0, 0) + b'code' + b'symbols'
        wrapped = test_image(native)
        self.assertEqual(struct.unpack_from('<8H', wrapped), (0o407, 16, 0, 0, 0, 0, 0, 1))
        self.assertEqual(wrapped[16:18], native[:2])
        self.assertEqual(struct.unpack_from('<H', wrapped, 18)[0], 0o177304)
        self.assertEqual(wrapped[20:], native[4:16])

    def test_observer_rejects_bad_header(self):
        with self.assertRaises(ValueError):
            test_image(bytes(16))

    def test_observer_rejects_short_text(self):
        with self.assertRaises(ValueError):
            test_image(struct.pack('<6H', 0o405, 40, 0, 0, 0, 0))


if __name__ == '__main__':
    unittest.main()
