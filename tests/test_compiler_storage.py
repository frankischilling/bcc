#!/usr/bin/env python3
"""Check representable arena and vector sizes before allocating storage."""
import os
from pathlib import Path
import shlex
import subprocess
import tempfile


def main():
    tests = Path(__file__).resolve().parent
    src = tests.parent/'bcc-c'
    with tempfile.TemporaryDirectory(prefix='bcc-compiler-storage-') as directory:
        binary = Path(directory)/'storage'
        subprocess.run([*shlex.split(os.environ.get('CC', 'cc')), '-std=c99', '-ffunction-sections',
                        '-fdata-sections', '-Wl,--gc-sections', '-I', str(src),
                        str(tests/'fixtures/compiler_storage.c'), str(src/'arena.c'),
                        str(src/'util.c'), '-o', str(binary)], check=True)
        for mode in ('alignment', 'header', 'used', 'vector', 'rewind'):
            result = subprocess.run([binary, mode], capture_output=True, timeout=5)
            diagnostic = b'vector capacity too large' if mode == 'vector' else b'arena request too large'
            if mode == 'rewind':
                assert result.returncode == 0 and not result.stderr, result
            else:
                assert result.returncode == 1 and diagnostic in result.stderr, result
            print(f'PASS: compiler-storage/{mode}')
    print('Results: 5 passed, 0 failed')


if __name__ == '__main__':
    main()
