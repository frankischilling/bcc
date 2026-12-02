#!/usr/bin/env python3
"""Compare the B object reader with the two PDP-11 file layouts."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

from test_archive import MAGIC, member

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def record(kind, data):
    return struct.pack('<BH', kind, len(data)) + data if data else b''


def object_records(data):
    magic, text, a, b, c, _ = struct.unpack_from('<6H', data)
    if magic == 0o405:
        return (data[:12] + record(1, data[12:text]) + record(5, data[text:text + a])
                + record(3, data[text + a:text + a + b]))
    assert magic == 0o407
    flags, = struct.unpack_from('<H', data, 14)
    text_end = 16 + text
    data_end = text_end + a
    result = data[:16] + record(1, data[16:text_end]) + record(2, data[text_end:data_end])
    sym_start = data_end
    if not flags:
        data_reloc_start = data_end + text
        sym_start = data_reloc_start + a
        result += record(3, data[data_end:data_reloc_start])
        result += record(4, data[data_reloc_start:sym_start])
    return result + record(5, data[sym_start:sym_start + c])


def archive_records(data):
    assert data[:2] == MAGIC
    start = 2
    result = bytearray()
    while start < len(data):
        head = data[start:start + 16]
        size, = struct.unpack_from('<H', head, 14)
        end = start + 16 + size
        result.extend(head)
        result.extend(object_records(data[start + 16:end]))
        start = end + (size & 1)
    return bytes(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    executable = parser.add_mutually_exclusive_group()
    executable.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    executable.add_argument('--binary', type=Path, help='run a previously built reader')
    parser.add_argument('--bootstrap', action='store_true')
    parser.add_argument('--object', type=Path, action='append', default=[])
    parser.add_argument('--archive', type=Path, action='append', default=[])
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires building the reader')
    symbols = b'example\0' + struct.pack('<HH', 0o42, 1)
    original = struct.pack('<6H', 0o405, 16, 12, 2, 7, 0) + b'text' + symbols + b'\x81\0'
    restored = (struct.pack('<8H', 0o407, 4, 2, 6, 12, 0, 0, 0) + b'textda'
                + struct.pack('<3H', 2, 9, 6) + symbols)
    tiny = struct.pack('<6H', 0o405, 12, 0, 0, 0, 0)
    stripped = struct.pack('<8H', 0o407, 2, 0, 0, 12, 0, 0, 1) + b'tx' + symbols
    big = struct.pack('<6H', 0o405, 32768, 65532, 32768, 0, 0) + b'a' * (32768 - 12)
    big += symbols * 5461 + b'bc' * 16384
    objects = [original, restored, tiny, stripped, big]
    objects.extend(path.read_bytes() for path in args.object)
    pair = MAGIC + member(b'original', len(original)) + original
    pair += member(b'restored', len(restored)) + restored
    archives = [pair, *(path.read_bytes() for path in args.archive)]

    bad = [b'', original[:1], b'\xff\xff', original[:11], restored[:15],
           original[:-1], restored[:-1], original + b'x', restored + b'x',
           struct.pack('<6H', 0o405, 10, 0, 0, 0, 0),
           struct.pack('<6H', 0o405, 13, 0, 0, 0, 0) + b't',
           struct.pack('<6H', 0o405, 12, 0, 1, 0, 0) + b'r',
           struct.pack('<8H', 0o407, 0, 1, 0, 0, 0, 0, 1) + b'd',
           struct.pack('<8H', 0o407, 0, 0, 0, 4, 0, 0, 1) + b'syms',
           struct.pack('<8H', 0o407, 2, 0, 0, 0, 0, 0, 0) + b'tx']
    # Place a valid member directly after a short one. The reader must
    # reject the short object at its own boundary.
    short_header = member(b'short', len(restored) - 2)
    bad_archive = MAGIC + short_header + restored[:-2]
    bad_archive += member(b'valid', len(original)) + original

    count = 0
    with tempfile.TemporaryDirectory(prefix='bcc-b-object-') as directory:
        work = Path(directory)
        binary = args.binary.resolve() if args.binary else work / 'object'
        archive = work / 'objects.a'
        widths = [None] if args.bootstrap or args.binary else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                sources = [str(HERE / 'linker' / name)
                           for name in ('archive.b', 'object.b', 'object_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', str(binary)], check=True, timeout=120)
            for obj in objects:
                run = subprocess.run([binary], input=obj, capture_output=True, timeout=15)
                assert (run.returncode, run.stdout, run.stderr) == (0, object_records(obj), b''), width
                count += 1
            for obj in bad:
                run = subprocess.run([binary], input=obj, capture_output=True, timeout=15)
                assert run.returncode == 1, (width, obj, run)
                count += 1
            for contents in archives:
                archive.write_bytes(contents)
                run = subprocess.run([binary, archive, 'archive'], capture_output=True, timeout=15)
                assert (run.returncode, run.stdout, run.stderr) == (0, archive_records(contents), b''), width
                count += 1
            archive.write_bytes(bad_archive)
            run = subprocess.run([binary, archive, 'archive'], capture_output=True, timeout=15)
            assert (run.returncode, run.stdout) == (1, short_header + object_records(restored)[:-2]), width
            count += 1
    print(f'Results: {count} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
