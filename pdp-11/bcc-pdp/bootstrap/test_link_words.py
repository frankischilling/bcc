#!/usr/bin/env python3
"""Check symbol records and resolved PDP-11 relocation arithmetic."""

import argparse
from pathlib import Path
import struct
import subprocess
import tempfile

from test_archive import MAGIC, member

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def symbols(image):
    magic, text, data, _, size = struct.unpack_from('<5H', image)
    if magic == 0o405:
        return image[text:text + data]
    assert magic == 0o407
    stripped, = struct.unpack_from('<H', image, 14)
    start = 16 + (text + data) * (1 if stripped else 2)
    return image[start:start + size]


def archive_symbols(image):
    assert image[:2] == MAGIC
    result = bytearray()
    offset = 2
    while offset < len(image):
        size, = struct.unpack_from('<H', image, offset + 14)
        offset += 16
        result.extend(symbols(image[offset:offset + size]))
        offset += size + (size & 1)
    return bytes(result)


def cases(probe=None, linked=None):
    requests = bytearray()
    expected = bytearray()

    def add(magic, tag, operand, word, reference, result, *, address=0,
            target=0, origin=0, text=0, data=0, bss=0, place=0, count=0):
        values = magic, tag, operand, word, address, target, origin, text, data, bss, place, count
        requests.extend(struct.pack('<12H', *(value & 0xffff for value in values)))
        expected.extend(struct.pack('<hH', reference, result & 0xffff))

    add(0o405, 0, 0, 0x8000, -2, 0x8000)
    add(0o405, 1, 0, 0xffff, -2, 3, text=4)
    add(0o405, 2, 0, 0, 0, -18, target=0o40000, address=0o40020, count=1)
    add(0o405, 12, -4, 12, 1, 10, target=0o40040, address=0o40020, count=2)
    add(0o405, 13, 0, 65520, 5460, 0xffff, target=0xffff, count=5461)
    add(0o405, 14, -3, 12, 1, 0x7ffd, target=0x8000, count=2)
    for bad in (2, 4, 12, 0xffff):
        add(0o405, 13, 0, bad, -1, 0, count=1)
    add(0o407, 8, 4096, 0, -1, 0, count=4096)
    for kind, delta in enumerate((0, 8, 32, -16)):
        add(0o407, 2 * kind, 0, 0x8000, -2, 0x8000 + delta, text=8, data=32, bss=-16)
        add(0o407, 2 * kind + 1, 0, 4, -2, 4 + delta - 32,
            text=8, data=32, bss=-16, place=32)
    add(0o407, 8, 0, -2, 0, 14, target=16, count=1)
    add(0o407, 9, 4095, 4, 4095, -12, target=0o40010, origin=0o40000, place=24, count=4096)

    if probe:
        # The defining object adds four bytes of text after the probe.
        pt, pd = struct.unpack_from('<2H', probe, 2)
        lt, ld = struct.unpack_from('<2H', linked, 2)
        assert (lt, ld) == (pt + 4, pd)
        want = linked[16:16 + pt] + linked[16 + lt:16 + lt + ld]
        payload = probe[16:16 + pt + pd]
        relocation = probe[16 + pt + pd:16 + 2 * (pt + pd)]
        for i, ((word,), (rel,), (result,)) in enumerate(zip(
                struct.iter_unpack('<H', payload), struct.iter_unpack('<H', relocation),
                struct.iter_unpack('<H', want), strict=True)):
            tag = rel & 15
            add(0o407, tag, rel >> 4, word, 0 if tag >= 8 else -2, result,
                target=0o40000 + pt, origin=0o40000, data=4,
                place=4 if i * 2 >= pt else 0, count=1)
    return bytes(requests), bytes(expected)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    builder = parser.add_mutually_exclusive_group()
    builder.add_argument('--compiler', type=Path, default=ROOT / 'bcc')
    builder.add_argument('--binary', type=Path)
    parser.add_argument('--bootstrap', action='store_true')
    parser.add_argument('--object', type=Path, action='append', default=[])
    parser.add_argument('--archive', type=Path, action='append', default=[])
    parser.add_argument('--linker-fixture', type=Path, nargs=2, metavar=('INPUT', 'LINKED'))
    args = parser.parse_args()
    if args.binary and args.bootstrap:
        parser.error('--bootstrap requires compiling the reader')

    inputs = [path.read_bytes() for path in args.linker_fixture] if args.linker_fixture else []
    requests, expected = cases(*inputs)
    symbol = struct.pack('<8sHH', b'abcd\0efg', 0o44, 0x8000)
    old = struct.pack('<6H', 0o405, 12, len(symbol), 0, 0, 0) + symbol
    new = struct.pack('<8H', 0o407, 2, 2, 4, len(symbol), 0, 0, 0) + bytes(8) + symbol
    objects = [old, new, *(p.read_bytes() for p in args.object), *inputs]
    archives = [MAGIC + member(b'old', len(old)) + old + member(b'new', len(new)) + new,
                *(p.read_bytes() for p in args.archive)]
    checks = 0
    with tempfile.TemporaryDirectory(prefix='bcc-link-words-') as directory:
        work = Path(directory)
        binary = args.binary.resolve() if args.binary else work / 'link'
        path = work / 'object'
        widths = [None] if args.binary or args.bootstrap else ['16', '32', 'host']
        for width in widths:
            if not args.binary:
                flags = ['--word=' + width] if width else []
                source = [str(HERE / 'linker' / name) for name in
                          ('archive.b', 'object.b', 'symbol.b', 'apply.b', 'link_test.b')]
                subprocess.run([str(args.compiler.resolve()), '--strict', '--pedantic',
                                *flags, *source, '-o', binary], check=True, timeout=120)
            run = subprocess.run([binary], input=requests, capture_output=True, timeout=15)
            assert run.returncode == 0, (width, run)
            actual = list(struct.iter_unpack('<hH', run.stdout))
            wanted = list(struct.iter_unpack('<hH', expected))
            for i, (entry, reference) in enumerate(zip(actual, wanted, strict=True)):
                assert entry == reference, (width, i, entry, reference)
            checks += len(wanted)
            for index, obj in enumerate(objects):
                path.write_bytes(obj)
                run = subprocess.run([binary, path], capture_output=True, timeout=15)
                assert (run.returncode, run.stdout) == (0, symbols(obj)), (width, index, run.stderr)
                checks += 1
            for index, archive in enumerate(archives):
                path.write_bytes(archive)
                run = subprocess.run([binary, path, 'archive'], capture_output=True, timeout=15)
                assert (run.returncode, run.stdout) == (0, archive_symbols(archive)), (width, index, run.stderr)
                checks += 1
            path.write_bytes(old[:-1])
            run = subprocess.run([binary, path], capture_output=True, timeout=15)
            assert (run.returncode, run.stdout) == (1, b''), (width, run)
            checks += 1
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
