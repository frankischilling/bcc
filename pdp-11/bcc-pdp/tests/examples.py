#!/usr/bin/env python3
"""Run the example sources with binary files and real command-line arguments."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile


NATIVE = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', type=Path, help='host compiler for a second execution model')
    parser.add_argument('--native-driver', action='store_true')
    args = parser.parse_args()
    passed = 0
    with tempfile.TemporaryDirectory(prefix='bcc-utility-examples-') as directory:
        work = Path(directory)
        tools = work/'bin'
        tools.mkdir()
        env = dict(os.environ, APOUT_UNIX_VERSION='V2', APOUT_ROOT=str(work))
        emulator = NATIVE.parent/'unix-v1/tools/apout/apout'
        for src in sorted((NATIVE/'examples').glob('*.b')):
            binary = tools/src.stem
            if args.compiler:
                flags = [] if args.native_driver else ['--strict', '--pedantic']
                command = [args.compiler.resolve(), *flags, src, '-o', binary]
            else:
                command = [NATIVE/'tools/run-apout.sh', '--emit-image', binary, src]
            result = subprocess.run(command, cwd=work, capture_output=True, timeout=90)
            assert result.returncode == 0, (src.name, result.stderr)
            passed += 1

        def check(name, operands=(), data=b'', output=b'', status=0, error=b''):
            nonlocal passed
            command = [tools/name, *operands]
            if not args.compiler: command.insert(0, emulator)
            result = subprocess.run(command, cwd=work, env=env, input=data, capture_output=True, timeout=20)
            assert (result.returncode, result.stdout, result.stderr) == (status, output, error), (name, operands, result)
            passed += 1

        payload = bytes(range(256)) + b'last'
        original, target = work/'from', work/'to'
        original.write_bytes(payload)
        check('copy', ['from', 'to'])
        assert original.read_bytes() == target.read_bytes() == payload
        check('cmp', ['from', 'to'], output=b'same\n')
        target.write_bytes(payload[:-1] + b'!')
        check('cmp', ['from', 'to'], output=b'differ\n', status=1)
        target.write_bytes(payload[:-1])
        check('cmp', ['from', 'to'], output=b'differ\n', status=1)
        check('cmp', ['from'], status=1, error=b'usage: cmp f1 f2\n')
        check('cmp', ['absent', 'to'], status=1, error=b'cmp: open f1\n')
        check('cmp', ['from', 'absent'], status=1, error=b'cmp: open f2\n')
        if args.compiler:
            check('cmp', ['bin', 'bin'], status=1, error=b'cmp: read\n')
        check('copy', ['from'], output=b'usage: copy from to\n', status=1)
        (work/'alias').hardlink_to(original)
        check('copy', ['from', 'alias'], output=b'copy: same inode number\n', status=1)
        assert original.read_bytes() == payload
        check('test', data=payload, output=payload)
        check('test', ['from', 'to'], output=payload + payload[:-1])
        check('echo', ['hello', 'world'], output=b'hello world\n')
        check('echo', ['a\x04b', ''], output=b'a\x04b \n')
        check('fact', output=b'120\n')
        check('fact', ['4'], output=b'24\n')
        check('fact', ['7'], output=b'5040\n')
        for operand in ('8', '4x', ''):
            check('fact', [operand], output=b'usage: fact [0-7]\n', status=1)
        check('argv', ['a\x04b'], output=b'2\n' + os.fsencode(tools/'argv') + b'\na\x04b\n')
        for name in ('art', 'fib', 'printn', 'printfdemo', 'sieve'):
            check(name, output=(NATIVE/'examples'/(name + '.out')).read_bytes())
        check('wc', data=b'one two\nthree\n', output=b'2 3 14\n')
        numerator, denominator = 0, 1
        for k in range(2, 202):
            numerator = numerator*k + 1
            denominator *= k
        digits = str(numerator * 10**400 // denominator).zfill(400)
        groups = [digits[i:i+5] for i in range(0,400,5)]
        rows = [' '.join(groups[i:i+10]) for i in range(0,len(groups),10)]
        check('e', output=('\n'.join(rows) + '\n\n').encode())
        check('count', data=b'1' * 12, output=b'0:0\n1:12\n' + b''.join(f'{i}:0\n'.encode() for i in range(2,10)))
        check('gdata', output=b'global\n')
        check('hello', output=b'hello from V1 B\n')
        print(f'Results: {passed} passed, 0 failed')


if __name__ == '__main__':
    main()
