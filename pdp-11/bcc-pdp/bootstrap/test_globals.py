#!/usr/bin/env python3
"""Check PDP-11 global symbol directory and archive selection rules."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def cases():
    inputs = bytearray()
    outputs = bytearray()

    def entry(op, name, kind, value, status, count, stored=(0, 0)):
        inputs.extend(struct.pack('<B8sHH', op, name, kind, value))
        outputs.extend(struct.pack('<h3H', status, count, *stored))

    def init(magic, limit):
        entry(0, b'', magic, limit, 0, 0)

    def add(name, kind, value, status, count, stored=(0, 0)):
        entry(1, name, kind, value, status, count, stored)

    def needed(name, kind, status, count, stored=(0, 0)):
        entry(2, name, kind, 0, status, count, stored)

    init(0o407, 3)
    add(b'helper', 0o37, 7, 0, 0)
    needed(b'alpha', 0o42, 0, 0)
    add(b'alpha\0x', 0o40, 3, 1, 1, (0o40, 3))
    needed(b'alpha\0y', 0o40, 0, 1, (0o40, 3))
    needed(b'alpha', 0o42, 1, 1, (0o40, 3))
    add(b'alpha\0z', 0o40, 8, 0, 1, (0o40, 8))
    add(b'alpha', 0o40, 0, 0, 1, (0o40, 0))
    entry(4, b'other', 0o40, 9, 0, 1)
    entry(4, b'alpha', 0o42, 9, 0, 1, (0o40, 0))
    entry(4, b'alpha', 0o40, 8, 1, 1, (0o40, 8))
    entry(4, b'alpha', 0o40, 0, 1, 1, (0o40, 0))
    add(b'alpha', 0o40, 2, 0, 1, (0o40, 2))
    add(b'alpha', 0o41, 34, 2, 1, (0o41, 34))
    add(b'alpha', 0o41, 34, 0, 1, (0o41, 34))
    add(b'alpha', 0o41, 35, -1, 1, (0o41, 34))
    add(b'alpha', 0o42, 34, -1, 1, (0o41, 34))
    add(b'alpha', 0o40, 7, 0, 1, (0o41, 34))
    entry(4, b'alpha', 0o40, 8, 0, 1, (0o41, 34))
    needed(b'alpha', 0o41, 0, 1, (0o41, 34))
    add(b'Abcdefgh', 0o43, 65535, 1, 2, (0o43, 65535))
    add(b'abcdefgh', 0o44, 32768, 1, 3, (0o44, 32768))
    add(b'abcd', 0o40, 4, -2, 3)
    add(b'Abcdefgh', 0o43, 65535, 0, 3, (0o43, 65535))
    add(b'', 0o40, 0, -1, 3)
    add(b'unknown', 0xffff, 0, -1, 3)

    init(0o407, 3)
    add(b'alpha', 0o40, 3, 1, 1, (0o40, 3))
    add(b'beta', 0o40, 7, 1, 2, (0o40, 7))
    add(b'alpha', 0o40, 8, 0, 2, (0o40, 8))
    add(b'beta', 0o40, 2, 0, 2, (0o40, 2))
    add(b'zeta', 0o40, 0, 1, 3, (0o40, 0))
    entry(3, b'beta', 0, 65530, -1, 0, (0o40, 2))
    entry(3, b'alpha', 0, 65531, -1, 0, (0o40, 8))
    entry(3, b'beta', 0, 6, 0, 10, (0o44, 14))
    needed(b'alpha', 0o42, 0, 3, (0o44, 6))
    needed(b'zeta', 0o42, 1, 3, (0o40, 0))
    init(0o407, 1)
    add(b'huge', 0o40, 65535, 1, 1, (0o40, 65535))
    entry(3, b'huge', 0, 0, -1, 0, (0o40, 65535))
    add(b'huge', 0o40, 65534, 0, 1, (0o40, 65534))
    entry(3, b'huge', 0, 0, 0, 65534, (0o44, 0))

    init(0o405, 2)
    add(b'alpha', 0o40, 65535, 1, 1, (0o40, 0))
    entry(4, b'alpha', 0o40, 8, 0, 1, (0o40, 0))
    add(b'alpha', 0o42, 16384, -1, 1, (0o40, 0))
    needed(b'alpha', 0o43, 1, 1, (0o40, 0))
    add(b'alpha', 0o43, 16384, 2, 1, (0o43, 16384))
    add(b'alpha', 0o43, 16386, -1, 1, (0o43, 16384))
    add(b'beta', 0o40, 7, 1, 2, (0o40, 0))
    add(b'gamma', 0o41, 1, -2, 2)
    init(0o407, 0)
    add(b'alpha', 0o40, 1, -2, 0)
    return bytes(inputs), bytes(outputs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    builder = parser.add_mutually_exclusive_group()
    builder.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    builder.add_argument('--binary', type=Path)
    parser.add_argument('--bootstrap', action='store_true')
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires compiling the test program')

    inputs, expected = cases()
    checks = 0
    with tempfile.TemporaryDirectory(prefix='bcc-link-globals-') as directory:
        binary = args.binary.resolve() if args.binary else Path(directory) / 'globals'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                sources = [str(HERE / 'linker' / name) for name in
                           ('archive.b', 'object.b', 'global.b', 'common.b', 'global_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', binary], check=True, timeout=120)
            run = subprocess.run([binary], input=inputs, capture_output=True, timeout=15)
            assert (run.returncode, run.stderr) == (0, b''), (width, run)
            got = struct.iter_unpack('<h3H', run.stdout)
            want = struct.iter_unpack('<h3H', expected)
            for i, (actual, expected_entry) in enumerate(zip(got, want, strict=True)):
                assert actual == expected_entry, (width, i, actual, expected_entry)
                checks += 1
            run = subprocess.run([binary], input=inputs[:12], capture_output=True, timeout=15)
            assert (run.returncode, run.stdout) == (1, b''), (width, run)
            checks += 1
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
