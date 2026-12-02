#!/usr/bin/env python3
"""Check the PDP-11 linker on objects and archives."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

from test_archive import MAGIC, member
from tools.build_passes import MODULES

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ORIGIN = 0o40000


def words(*values):
    return b''.join(struct.pack('<H', value & 0xffff) for value in values)


def symbol(name, kind, value):
    return struct.pack('<8sHH', name, kind, value)


def object7(text, data, bss, rel, symbols=b'', stripped=False):
    text, data = words(*text), words(*data)
    return (words(0o407, len(text), len(data), bss, len(symbols), 0, 0, stripped)
            + text + data + words(*rel) + symbols)


def object5(text, bss, codes, symbols=b''):
    bits = ''.join(codes)
    bits += '0' * (-len(bits) % 16)
    rel = words(*(int(bits[i:i + 16], 2) for i in range(0, len(bits), 16)))
    return words(0o405, 12 + 2 * len(text), len(symbols), len(rel), bss, 0) + words(*text) + symbols + rel


def cases():
    ref = symbol(b'xref', 0o40, 0)
    define = symbol(b'xref', 0o42, 0)
    probe = object7([6, 0o16700, -2, 0o12701, 2], [-2, 0o40014], 0,
                    [8, 0, 9, 0, 8, 8, 4], ref)
    definition = object7([0o12345, 0o67770], [], 0, [0, 0], define)
    # The pinned source linker produced these bytes for the two-object fixture.
    linked = words(0o407, 14, 4, 0, 0, 0, 0, 1, 0o40020, 0o16700, 8,
                   0o12701, 0o40014, 0o12345, 0o67770, 0o40010, 0o40020)
    yield 'restored-externals', [probe, definition], linked

    common1 = symbol(b'alpha', 0o40, 3) + symbol(b'beta', 0o40, 7)
    common2 = symbol(b'alpha', 0o40, 8) + symbol(b'beta', 0o40, 2)
    use = object7([3, 7], [], 2, [8, 24], common1)
    other = object7([0], [], 0, [0], common2)
    yield 'common-last', [use, other], words(0o407, 6, 0, 12, 0, 0, 0, 1, 0o40011, 0o40025, 0)
    yield 'common-first', [other, use], words(0o407, 6, 0, 14, 0, 0, 0, 1, 0, 0o40011, 0o40021)

    printf = object7([0o12700, 1, 0o104404, 0, 3, 0o104401], [], 0,
                     [0, 0, 0, 8, 0, 0], symbol(b'xmsg', 0o40, 0))
    message = object7([], [0x4b4f, 10], 2, [0, 0], symbol(b'xmsg', 0o43, 0))
    executable = words(0o407, 12, 4, 2, 0, 0, 0, 1, 0o12700, 1, 0o104404, 0o40014,
                       3, 0o104401, 0x4b4f, 10)
    yield 'separate-data', [printf, message], executable

    small = object5([12, 0, 0, 0x4242], 3,
                    ['01', '1110' + '1111111111111110', '1100' + '0000000000000011', '00'], ref)
    tail = object5([12], 1, ['01'], symbol(b'xref', 0o43, 12))
    yield 'packed-relocation', [small, tail], words(0o405, 26, 0, 0, 1, 0, ORIGIN + 12,
                                                  ORIGIN + 22, 9, 0x4242, 0, 0, ORIGIN + 24)

    local = object7([0], [], 0, [0])
    absolute = object7([0, -2], [], 0, [8, 9], ref)
    constant = object7([], [], 0, [], symbol(b'xref', 0o41, ORIGIN + 20))
    yield 'absolute-symbol', [local, absolute, constant], words(0o407, 6, 0, 0, 0, 0, 0, 1, 0,
                                                               ORIGIN + 20, 16)

    prefix = object7([1], [2], 4, [0, 0])
    moved = object7([ORIGIN, ORIGIN + 10, ORIGIN + 12, 4, 0], [3], 2,
                    [2, 4, 6, 7, 8, 3], symbol(b'storage', 0o44, 12))
    yield 'section-movement', [prefix, moved], words(0o407, 12, 4, 6, 0, 0, 0, 1,
                                                     1, ORIGIN + 2, ORIGIN + 14,
                                                     ORIGIN + 20, 10, ORIGIN + 20, 2, 1)

    uninitialized = object7([], [], 2, [])
    yield 'bss-only', [uninitialized], words(0o407, 0, 0, 2, 0, 0, 0, 1)

    payload = list(range(1, 131))
    long = object7(payload, [], 0, [2] * len(payload))
    yield 'several-blocks', [local, long], (words(0o407, 262, 0, 0, 0, 0, 0, 1, 0)
                                            + words(*(x + 2 for x in payload)))

    yield 'unresolved', [probe], None
    yield 'unreferenced-undefined', [object7([0], [], 0, [0], ref)], None
    yield 'external-index-names-local', [object7([0], [], 0, [8], symbol(b'loc', 2, 0))], None
    yield 'bad-external-index', [object7([0], [], 0, [24], ref), definition], None
    yield 'short-object', [probe[:-1], definition], None
    yield 'trailing-bytes', [probe + b'\0', definition], None
    yield 'no-relocation', [object7([1], [], 0, [], stripped=True)], None
    yield 'bad-packed-padding', [object5([0], 0, ['0001'])], None
    yield 'conflicting-definition', [definition, definition], None
    yield 'mixed-formats', [definition, tail], None


def archive(*members):
    result = bytearray(MAGIC)
    for i, obj in enumerate(members):
        result.extend(member(f'mod{i}'.encode(), len(obj)))
        result.extend(obj)
        if len(obj) & 1:
            result.append(0)
    return bytes(result)


def archive_cases():
    leafsym = symbol(b'leaf', 0o43, 12)
    headsym = symbol(b'root', 0o43, 12) + symbol(b'leaf', 0o40, 0)
    leaf = object5([0x2222], 0, ['00'], leafsym)
    root = object5([12], 0, ['1101'], headsym)
    packed = words(0o405, 16, 0, 0, 0, 0, ORIGIN + 14, 0x2222)
    yield 'archive-rescan', [archive(leaf, root)], ['-u', 'root'], packed

    leafsym = symbol(b'leaf', 0o42, 0)
    headsym = symbol(b'root', 0o42, 0) + symbol(b'leaf', 0o40, 0)
    leaf = object7([0x2222], [], 0, [0], leafsym)
    root = object7([0], [], 0, [24], headsym)
    normal = words(0o407, 4, 0, 0, 0, 0, 0, 1, ORIGIN + 2, 0x2222)
    yield 'archive-forward', [archive(root, leaf)], ['-u', 'root'], normal
    yield 'archive-no-rescan', [archive(leaf, root)], ['-u', 'root'], None

    a = symbol(b'alpha', 0o40, 3) + symbol(b'beta', 0o40, 7)
    b = symbol(b'alpha', 0o40, 8) + symbol(b'beta', 0o40, 2)
    use = object7([3, 7], [], 2, [8, 24], a)
    hints = object7([], [], 0, [], b)
    hinted = words(0o407, 4, 0, 12, 0, 0, 0, 1, 0o40007, 0o40023)
    yield 'skipped-common-hints', [use, archive(hints)], [], hinted

    _, pair, linked = next(case for case in cases() if case[0] == 'separate-data')
    yield 'object-and-archive', [pair[0], archive(pair[1])], [], linked
    yield 'bad-archive-member', [use, archive(b'bad header')], [], None
    yield 'empty-restored-archive', [use, archive()], [], None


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
    with tempfile.TemporaryDirectory(prefix='bcc-pdp-move-') as directory:
        work = Path(directory)
        binary = args.binary.resolve() if args.binary else work / 'link'
        sources = [str(HERE / name) for name in MODULES['linker']]
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *sources, '-o', binary], check=True, timeout=120)
            vectors = [(name, objects, [], expected) for name, objects, expected in cases()]
            vectors.extend(archive_cases())
            for name, objects, options, expected in vectors:
                paths = [work / f'input{i}.o' for i in range(len(objects))]
                for path, data in zip(paths, objects, strict=True):
                    path.write_bytes(data)
                run = subprocess.run([binary, *options, *paths], capture_output=True, timeout=15)
                if expected is None:
                    assert run.returncode == 1, (width, name, run.returncode)
                    assert run.stderr.startswith(b'link:'), (width, name, run.stderr)
                else:
                    assert run.returncode == 0, (width, name, run.returncode, run.stderr)
                    assert run.stderr == b'', (width, name, run.stderr)
                    assert run.stdout == expected, (width, name, run.stdout.hex(), expected.hex())
                checks += 1
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
