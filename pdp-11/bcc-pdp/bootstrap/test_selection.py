#!/usr/bin/env python3
"""Check B archive traversal against the two linker search orders."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

from test_archive import MAGIC, member

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def fixture(magic, symbols):
    table = b''.join(struct.pack('<8sHH', *entry) for entry in symbols)
    if magic == 0o405:
        return struct.pack('<6H', magic, 12, len(table), 0, 0, 0) + table
    return struct.pack('<8H', magic, 0, 0, 0, len(table), 0, 0, 0) + table


def archive(*objects):
    result = bytearray(MAGIC)
    for name, image in objects:
        result.extend(member(name, len(image)))
        result.extend(image)
        if len(image) & 1:
            result.extend(b'\0')
    return bytes(result)


def cases():
    for magic in (0o405, 0o407):
        leaf = fixture(magic, [(b'leaf', 0o43, 0)])
        front = fixture(magic, [(b'front', 0o43, 0), (b'leaf', 0o40, 0)])
        miss = fixture(magic, [(b'other', 0o43, 0)])
        late = archive((b'same', leaf), (b'same', front), (b'unused', miss))
        ordered = archive((b'front', front), (b'leaf', leaf))
        expected = (0, 2, 1, 0, 2, 0o43, 0, 0o43, 0) if magic == 0o405 else (0, 1, 1, 2, 0o43, 0, 0o40, 0)
        yield magic, late, 9, 9, expected
        yield magic, ordered, 9, 9, (0, 2, 0, 1, 2, 0o43, 0, 0o43, 0)
        yield magic, archive((b'unused', miss)), 9, 9, (0, 0, 1, 0o40, 0)
        yield magic, ordered, 1, 9, (-2,)
        yield magic, ordered, 9, 1, (-2,)
        yield magic, ordered[:-1], 9, 9, (-1,)
        yield magic, archive((b'same', fixture(0o407 if magic == 0o405 else 0o405, []))), 9, 9, (-1,)
        common = fixture(magic, [(b'front', 0o40, 7), (b'other', 0o40, 1)])
        yield magic, archive((b'common', common)), 9, 9, (
            (0, 0, 1, 0o40, 0) if magic == 0o405 else (0, 0, 1, 0o40, 7))
    yield 0o405, MAGIC, 0, 0, (0, 0, 1, 0o40, 0)
    yield 0o407, MAGIC, 0, 0, (-1,)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    builder = parser.add_mutually_exclusive_group()
    builder.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    builder.add_argument('--binary', type=Path)
    parser.add_argument('--bootstrap', action='store_true')
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires compiling the test program')
    count = 0
    with tempfile.TemporaryDirectory(prefix='bcc-archive-selection-') as directory:
        root = Path(directory)
        binary = args.binary.resolve() if args.binary else root / 'select'
        path = root / 'lib.a'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                sources = [str(HERE / 'linker' / name) for name in
                           ('archive.b', 'object.b', 'symbol.b', 'global.b', 'select.b', 'select_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', binary], check=True, timeout=120)
            for magic, data, plan, scratch, expected in cases():
                path.write_bytes(data)
                with path.open('rb') as stream:
                    run = subprocess.run([binary, str(magic & 7), str(plan), str(scratch)],
                                         stdin=stream, capture_output=True, timeout=15)
                actual = tuple(v for (v,) in struct.iter_unpack('<h', run.stdout))
                assert (run.returncode, actual) == (int(expected[0] < 0), expected), (width, magic, run, expected)
                count += 1
    print(f'Results: {count} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
