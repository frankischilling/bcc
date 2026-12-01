#!/usr/bin/env python3
"""Compare generated B expressions with an independent target-word evaluator."""
import argparse
import operator
from pathlib import Path
import random
import struct
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
OPERATORS = {
    '+': operator.add, '-': operator.sub, '*': operator.mul, '&': operator.and_,
    '|': operator.or_, '<': operator.lt, '>': operator.gt, '==': operator.eq,
    '!=': operator.ne, '<=': operator.le, '>=': operator.ge,
    '<<': operator.lshift, '>>': operator.rshift, '/': operator.floordiv, '%': operator.mod,
}
INPUTS = [(0, 1), (1, -1), (32767, -3), (-32768, 7), (320, 17), (-15, -2)]


def trees():
    rng = random.Random(197201)
    operations = list(OPERATORS)
    for root in operations:
        operands = []
        for _ in range(2):
            op = rng.choice(operations)
            operands.append((op, rng.choice(('x', 'y')), rng.choice(('x', 'y'))))
        yield root, *operands


def expression(tree):
    if isinstance(tree, str):
        return tree
    op, left, right = tree
    a, b = expression(left), expression(right)
    if op in ('<<', '>>'):
        b = f'({b}&15)'
    if op in ('/', '%'):
        a, b = f'(({a}&255)+1)', f'(({b}&15)+1)'
    return f'({a} {op} {b})'


def evaluate(tree, x, y, bits):
    if tree == 'x': return x
    if tree == 'y': return y
    op, left, right = tree
    a = evaluate(left, x, y, bits)
    b = evaluate(right, x, y, bits)
    mask = (1 << bits) - 1
    if op in ('<<', '>>'):
        a, b = a & mask, b & 15
    if op in ('/', '%'):
        a, b = (a & 255) + 1, (b & 15) + 1
    value = OPERATORS[op](a, b) & mask
    return value - (1 << bits) if value >> (bits - 1) else value


def source(batch):
    rows = ['show(z){extrn putchar;auto i;putchar(65+(z<0));putchar(65+(z==0));',
            'i=12;while(i>=0){putchar(65+((z>>i)&15));i=-4;}return(0);}',
            'row(x,y){extrn show;']
    rows += [f'show({expression(tree)});' for tree in batch]
    rows += ["return(0);}", "main(){extrn row,putchar;"]
    for x, y in INPUTS:
        a = '(-32767-1)' if x == -32768 else str(x)
        rows.append(f"row({a},{y});putchar('*n');")
    rows.append('return(0);}')
    return '\n'.join(rows) + '\n'


def expected(batch, bits):
    output = bytearray()
    for x, y in INPUTS:
        for tree in batch:
            z = evaluate(tree, x, y, bits)
            output.extend((65 + (z < 0), 65 + (z == 0)))
            output.extend(65 + ((z >> i) & 15) for i in (12, 8, 4, 0))
        output.append(10)
    return bytes(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--backend', choices=('host', 'bootstrap', 'native', 'pdp11', 'unix-v1'), default='host')
    parser.add_argument('--compiler', type=Path, default=ROOT/'bcc')
    parser.add_argument('--word', choices=('16', '32', 'host'), default='host')
    args = parser.parse_args()
    bits = 16 if args.backend in ('pdp11', 'unix-v1') else (
        struct.calcsize('P') * 8 if args.word == 'host' else int(args.word))
    if args.backend in ('bootstrap', 'native') and args.word != 'host':
        parser.error('this backend uses host words')
    corpus = list(trees())
    count = 0
    with tempfile.TemporaryDirectory(prefix='bcc-differential-') as directory:
        work = Path(directory)
        for start in range(0, len(corpus), 5):
            batch = corpus[start:start + 5]
            src = work/f'expr{start}.b'
            src.write_text(source(batch))
            reference = expected(batch, bits)
            if args.backend == 'unix-v1':
                src.with_suffix('.out').write_bytes(reference)
                subprocess.run(['bash', str(ROOT/'pdp-11/bcc-pdp/tools/v1-run.sh'), str(src)],
                               cwd=work, check=True, timeout=600)
            else:
                if args.backend == 'pdp11':
                    command = [str(ROOT/'pdp-11/bcc-pdp/tools/run-apout.sh'), '--timeout', '15', str(src)]
                else:
                    binary = work/f'expr{start}'
                    flags = [] if args.backend == 'native' else ['--strict', '--pedantic']
                    if args.backend == 'host': flags.append('--word=' + args.word)
                    subprocess.run([str(args.compiler.resolve()), *flags, str(src), '-o', str(binary)],
                                   cwd=work, check=True, timeout=120)
                    command = [str(binary)]
                run = subprocess.run(command, cwd=work, capture_output=True, timeout=120)
                if run.returncode or run.stdout != reference:
                    raise AssertionError((src.read_text(), run.returncode, run.stderr, run.stdout, reference))
            count += len(batch) * len(INPUTS)
    print(f'Results: {count} passed, 0 failed')


if __name__ == '__main__':
    main()
