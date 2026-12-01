#!/usr/bin/env python3
"""Validate streamed Unix V1 archives with the B reader."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MAGIC = struct.pack('<H', 0o177555)


def member(name, size):
    return struct.pack('<8sHHBBH', name, 0x1234, 0x7654, 3, 0o16, size)


def reference_stream(data):
    assert data[:2] == MAGIC
    offset = 2
    unpacked = bytearray()
    headers = bytearray()
    while offset < len(data):
        header = data[offset:offset + 16]
        size, = struct.unpack_from('<H', header, 14)
        offset += 16
        payload = data[offset:offset + size]
        assert len(payload) == size
        headers.extend(header)
        unpacked.extend(header)
        unpacked.extend(payload)
        offset += size + (size & 1)
    return bytes(unpacked), bytes(headers)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    parser.add_argument('--bootstrap', action='store_true')
    parser.add_argument('--reference', type=Path, action='append', default=[])
    args = parser.parse_args()
    flags = ['--strict', '--pedantic']
    good = [
        ('empty', MAGIC),
        ('zero-member', MAGIC + member(b'zero', 0)),
        ('odd-final-unpadded', MAGIC + member(b'eightchr', 1) + b'Z'),
        ('odd-final-padded', MAGIC + member(b'pad', 5) + b'abcde\0'),
        ('dirty-name-tail', MAGIC + member(b'abcdefgh', 1) + b'X\0' +
         member(b'pre\0efgh', 2) + b'YZ'),
        ('unsigned-size', MAGIC + member(b'large', 65535) + b'abcdefgh' * 8191 + b'abcdefg'),
    ]
    bad = [
        ('empty-file', b''),
        ('short-magic', MAGIC[:1]),
        ('wrong-magic', b'\xff\xff'),
        ('partial-header', MAGIC + member(b'broken', 2)[:-1]),
        ('partial-member', MAGIC + member(b'short', 400) + b'Z' * 399),
        ('partial-next-header', MAGIC + member(b'ok', 1) + b'A\0xy'),
    ]
    good.extend((path.name, path.read_bytes()) for path in args.reference)
    widths = [None] if args.bootstrap else ['16', '32', 'host']
    count = 0
    with tempfile.TemporaryDirectory(prefix='bcc-v1-archive-') as directory:
        work = Path(directory)
        binary = work / 'archive'
        archive = work / 'archive.a'
        # The bootstrap accepts host-sized compilation only.
        for width in widths:
            word_flags = ['--word=' + width] if width else []
            build = subprocess.run([str(args.compiler.resolve()), *flags, *word_flags,
                                    str(HERE / 'linker/archive.b'), str(HERE / 'linker/archive_test.b'),
                                    '-o', str(binary)], capture_output=True, timeout=120)
            assert build.returncode == 0, (width, build.stderr)
            for name, data in good:
                unpacked, headers = reference_stream(data)
                run = subprocess.run([binary], input=data, capture_output=True, timeout=15)
                assert (run.returncode, run.stdout, run.stderr) == (0, unpacked, b''), (width, name, run)
                archive.write_bytes(data)
                run = subprocess.run([binary, archive, 'skip'], capture_output=True, timeout=15)
                assert (run.returncode, run.stdout, run.stderr) == (0, headers, b''), (width, name, run)
                count += 2
            for name, data in bad:
                run = subprocess.run([binary], input=data, capture_output=True, timeout=15)
                assert run.returncode == 1, (width, name, run)
                archive.write_bytes(data)
                run = subprocess.run([binary, archive, 'skip'], capture_output=True, timeout=15)
                assert run.returncode == 1, (width, name, run)
                count += 2
    print(f'{count} Unix V1 archive checks passed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
