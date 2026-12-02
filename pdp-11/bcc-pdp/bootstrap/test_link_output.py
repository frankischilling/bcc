#!/usr/bin/env python3
"""Check stripped executable output for both Unix V1 object formats."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def head5(text, bss):
    return struct.pack('<6H', 0o405, text, 0, 0, bss, 0)


def head7(text, data, bss):
    return struct.pack('<8H', 0o407, text, data, bss, 0, 0, 0, 1)


def cases():
    # Initialized words from the restored linker for a program that writes OK.
    body = struct.pack('<8H', 0o12700, 1, 0o104404, 0o40014, 3,
                       0o104401, 0x4b4f, 10)
    return (
        (0o407, 12, 4, 2, 0, body, 0, head7(12, 4, 2) + body),
        (0o405, 18, 0, 3, 0, b'ac\x00\x00gh', 0, head5(18, 3) + b'ac\x00\x00gh'),
        (0o405, 12, 0, 65523, 0, b'', 0, head5(12, 65523)),
        (0o407, 0, 0, 0, 0, b'', 0, head7(0, 0, 0)),
        (0o407, 65518, 0, 16, 0, b'B' * 65518, 0, head7(65518, 0, 16) + b'B' * 65518),
        (0o405, 65534, 0, 1, 0, b'L' * 65522, 0, head5(65534, 1) + b'L' * 65522),
        (0o405, 10, 0, 0, 0, b'', 11, b''),
        (0o405, 12, 2, 0, 0, b'', 11, b''),
        (0o405, 65534, 0, 2, 0, b'', 11, b''),
        (0o407, 65520, 0, 0, 0, b'', 11, b''),
        (0o407, 65534, 2, 0, 0, b'', 11, b''),
        (0o407, 2, 0, 65534, 0, b'', 11, b''),
        (0o407, 1, 0, 2, 0, b'', 11, b''),
        (0o407, 2, 1, 2, 0, b'', 11, b''),
        (0o407, 2, 2, 1, 0, b'', 11, b''),
        (0o406, 2, 2, 2, 0, b'', 11, b''),
        (0o407, 2, 0, 2, 1, b'', 11, b''),
        (0o407, 2, 0, 2, 2, b'HI', 12, head7(2, 0, 2)),
        (0o407, 2, 0, 2, 0, b'HIS', 12, head7(2, 0, 2)),
        (0o407, 2, 0, 2, 0, b'H', 13, head7(2, 0, 2) + b'H'),
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    builder = parser.add_mutually_exclusive_group()
    builder.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    builder.add_argument('--binary', type=Path)
    parser.add_argument('--bootstrap', action='store_true')
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires compiling the test program')

    checks = 0
    with tempfile.TemporaryDirectory(prefix='bcc-pdp-output-') as directory:
        binary = args.binary.resolve() if args.binary else Path(directory) / 'output'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                sources = [str(HERE / 'linker' / name)
                           for name in ('layout.b', 'output.b', 'output_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', binary], check=True, timeout=120)
            for index, case in enumerate(cases()):
                magic, text, data, bss, mode, payload, status, expected = case
                query = struct.pack('<5H', magic, text, data, bss, mode) + payload
                proc = subprocess.run([binary], input=query, capture_output=True, timeout=15)
                assert proc.returncode == status, (width, index, proc.returncode, status)
                assert proc.stderr == b'', (width, index, proc.stderr)
                assert proc.stdout == expected, (width, index, len(proc.stdout), len(expected))
                checks += 1
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
