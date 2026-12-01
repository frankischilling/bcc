#!/usr/bin/env python3
"""Check PDP-11 relocation decoding against the manual and assembler layout."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

from test_archive import MAGIC, member

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def records(data):
    magic, text, a, b = struct.unpack_from('<4H', data)
    output = bytearray()
    if magic == 0o405:
        if not b:
            return b''
        bits = ''.join(f'{word:016b}' for (word,) in struct.iter_unpack('<H', data[text + a:]))
        for _ in range((text - 12) // 2):
            tag = int(bits[:2], 2)
            extra = 0
            bits = bits[2:]
            if tag == 3:
                tag = 12 + int(bits[:2], 2)
                bits = bits[2:]
                if tag in (12, 14):
                    extra = int(bits[:16], 2)
                    bits = bits[16:]
            output.extend(struct.pack('<BH', tag, extra))
        assert len(bits) < 16 and '1' not in bits
    else:
        assert magic == 0o407
        flags, = struct.unpack_from('<H', data, 14)
        if not flags:
            start = 16 + text + a
            for (word,) in struct.iter_unpack('<H', data[start:start + text + a]):
                output.extend(struct.pack('<BH', word % 16, word // 16))
    return output


def archive_records(data):
    assert data[:2] == MAGIC
    offset = 2
    output = bytearray()
    while offset < len(data):
        size, = struct.unpack_from('<H', data, offset + 14)
        offset += 16
        output.extend(records(data[offset:offset + size]))
        offset += size + (size & 1)
    return output


def packed(codes, count=None, symbols=b''):
    bits = ''.join(codes)
    bits += '0' * (-len(bits) % 16)
    rel = b''.join(struct.pack('<H', int(bits[i:i+16], 2)) for i in range(0, len(bits), 16))
    text = 2 * (len(codes) if count is None else count)
    return struct.pack('<6H', 0o405, 12 + text, len(symbols), len(rel), 0, 0) + bytes(text) + symbols + rel


def wordwise(rel, symbol_count=1, data_words=0):
    text = 2 * (len(rel) - data_words)
    data = 2 * data_words
    symbols = b''.join(struct.pack('<8sHH', f's{i:04x}'.encode(), 0o40, 0)
                       for i in range(symbol_count))
    return (struct.pack('<8H', 0o407, text, data, 0, len(symbols), 0, 0, 0)
            + bytes(text + data) + struct.pack(f'<{len(rel)}H', *rel) + symbols)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    builder = parser.add_mutually_exclusive_group()
    builder.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    builder.add_argument('--binary', type=Path)
    parser.add_argument('--bootstrap', action='store_true')
    parser.add_argument('--object', type=Path, action='append', default=[])
    parser.add_argument('--archive', type=Path, action='append', default=[])
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires compiling the reader')

    original = packed(['00'] * 7 + ['1100' + '1111111111111111', '01', '10', '1101',
                                   '1110' + '1000000000000000'],
                      symbols=struct.pack('<8sHH', b'external', 0o40, 0))
    restored = wordwise(list(range(10)) + [0xfff8, 0xfff9], 4096, data_words=4)
    good = [original, restored, packed(['01'] * 32761), *(p.read_bytes() for p in args.object)]
    archives = [MAGIC + member(b'orig', len(original)) + original + member(b'next', 12)
                + struct.pack('<6H', 0o405, 12, 0, 0, 0, 0),
                *(p.read_bytes() for p in args.archive)]
    bad = [packed(['1111']), packed(['1100']), packed(['00'], count=9),
           packed(['001']), packed(['0' * 17]), wordwise([10]), wordwise([16]),
           wordwise([0x18]), restored[:-1]]
    checks = 0
    with tempfile.TemporaryDirectory(prefix='bcc-relocation-') as directory:
        work = Path(directory)
        binary = args.binary.resolve() if args.binary else work / 'reloc'
        archive = work / 'objects.a'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                source = [str(HERE / 'linker' / name) for name in
                          ('archive.b', 'object.b', 'reloc.b', 'reloc_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *source, '-o', binary], check=True, timeout=120)
            for index, obj in enumerate(good):
                run = subprocess.run([binary], input=obj, capture_output=True, timeout=15)
                assert (run.returncode, run.stdout) == (0, records(obj)), (width, index, run.stderr)
                checks += 1
            for index, obj in enumerate(bad):
                run = subprocess.run([binary], input=obj, capture_output=True, timeout=15)
                assert run.returncode == 1, (width, index, run)
                checks += 1
            for index, contents in enumerate(archives):
                archive.write_bytes(contents)
                run = subprocess.run([binary, archive, 'archive'], capture_output=True, timeout=15)
                assert (run.returncode, run.stdout) == (0, archive_records(contents)), (width, index, run.stderr)
                checks += 1
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
