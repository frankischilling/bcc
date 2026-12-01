#!/usr/bin/env python3
"""Check load offsets and size limits for the two PDP-11 object formats."""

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

    def entry(op, a=0, b=0, c=0, result=0, values=(0, 0, 0)):
        inputs.extend(struct.pack('<4H', op, a, b, c))
        outputs.extend(struct.pack('<h3H', result, *values))

    entry(0, 0o405, 3)
    entry(2, result=-1)
    entry(1, 2, 0, 3)
    entry(1, 4, 0, 2)
    entry(1, 6, 0, 5)
    entry(1, 2, 0, 0, -2)
    entry(2, 2, result=-1)
    entry(2, values=(30, 0, 5))
    entry(3, 0, values=(12, 0, 14))
    entry(3, 1, values=(18, 0, 22))
    entry(3, 2, values=(24, 0, 30))

    # The restored common fixture has 6 text bytes, 2 bytes of ordinary BSS
    # and two common slots (8 and 2 bytes) before ordinary BSS.
    prior = (30, 0, 5)
    entry(0, 0o407, 3, values=prior)
    entry(1, 4, 0, 2, values=prior)
    entry(1, 2, 0, 0, values=prior)
    entry(2, 10, values=(6, 0, 12))
    entry(3, 0, values=(0, 6, 16))
    entry(3, 1, values=(4, 6, 18))

    prior = (6, 0, 12)
    entry(0, 0o407, 3, values=prior)
    entry(1, 10, 4, 2, values=prior)
    entry(1, 4, 8, 6, values=prior)
    entry(2, 4, values=(14, 12, 12))
    entry(3, 0, values=(0, 14, 30))
    entry(3, 1, values=(10, 18, 32))
    entry(2, 0, values=(14, 12, 8))
    entry(3, 1, values=(10, 18, 28))

    prior = (14, 12, 8)
    entry(0, 0o407, 3, values=prior)
    for t, d, z in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]:
        entry(1, t, d, z, -1, values=prior)
    entry(1, 65534, 0, 0, values=prior)
    entry(1, 2, 0, 0, -1, values=prior)
    entry(2, 2, result=-1, values=prior)
    entry(2, 0, values=(65534, 0, 0))
    entry(3, 0, values=(0, 65534, 65534))
    entry(3, 1, result=-1, values=(65534, 0, 0))

    prior = (65534, 0, 0)
    entry(0, 0o405, 2, values=prior)
    entry(1, 0, 2, 0, -1, values=prior)
    entry(1, 0, 0, 65535, values=prior)
    entry(1, 0, 0, 0, -1, values=prior)
    entry(2, 0, result=-1, values=prior)
    entry(0, 0o405, 1, values=prior)
    entry(1, 65522, 0, 1, values=prior)
    entry(2, values=(65534, 0, 1))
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
    count = 0
    with tempfile.TemporaryDirectory(prefix='bcc-pdp-layout-') as directory:
        binary = args.binary.resolve() if args.binary else Path(directory) / 'layout'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                sources = [str(HERE / 'linker' / name) for name in ('layout.b', 'layout_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', binary], check=True, timeout=120)
            run = subprocess.run([binary], input=inputs, capture_output=True, timeout=15, check=True)
            assert run.stderr == b'', (width, run.stderr)
            entries = zip(struct.iter_unpack('<h3H', run.stdout), struct.iter_unpack('<h3H', expected), strict=True)
            for index, (got, want) in enumerate(entries):
                assert got == want, (width, index, got, want)
                count += 1
    print(f'Results: {count} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
