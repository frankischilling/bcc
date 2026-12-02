#!/usr/bin/env python3
"""Check that the native driver preserves prior files when a build fails."""
import os
from pathlib import Path
import secrets
import shutil
import subprocess
import sys

NATIVE = Path(__file__).resolve().parents[1]
V1 = NATIVE.parent / 'unix-v1'
sys.path.insert(0, str(NATIVE / 'tools'))
from run_apout import build_snapshot_lock
from v1_files import FileSystem

SCRATCH = b'caller owned conversion file'
GOOD = "main(){extrn putchar;putchar('OK');putchar('*n');return(0);}\n"
BAD = 'wrong(){return(0);}\n'


def main():
    old = (V1 / 'fs/root/bin/echo').read_bytes()
    guest_dir = secrets.token_hex(4)
    stage = V1 / 'fs/usr/tmp' / guest_dir
    env = dict(os.environ, _BCC_NATIVE_LOCKED='1')
    with build_snapshot_lock(NATIVE, exclusive=True):
        stage.mkdir(parents=True)
        try:
            cases = ('bad', 'reserved', 'backup', 'dir', 'tail', 'good')
            for name in cases:
                directory = stage / name
                directory.mkdir()
                (directory / 'input.b').write_text(BAD if name == 'bad' else GOOD)
                output = directory / 'a.out'
                if name == 'dir':
                    output.mkdir()
                    (output / 'keep').write_bytes(SCRATCH)
                else:
                    output.write_bytes(old)
                    output.chmod(0o755)
            (stage / 'reserved/.b.aout').write_bytes(SCRATCH)
            (stage / 'backup/.b.prev').write_bytes(SCRATCH)

            subprocess.run(['make', 'all', 'v1-tools'], cwd=NATIVE, env=env, check=True, timeout=600)
            for tool in ('install_v1.sh', 'rebuild_v1.sh'):
                subprocess.run([str(NATIVE / 'tools' / tool)], env=env, check=True, timeout=300)
            commands = []
            for name in cases:
                commands.append(f'chdir /usr/tmp/{guest_dir}/{name}')
                if name == 'tail':
                    commands.append('cp /usr/lib/bguard.s guard.s')
                    # A plain assembler comment gives an I/II transcript without the tail.
                    commands += ['echo / >empty.s', 'cp empty.s /usr/lib/bguard.s']
                commands.append('b input.b')
                if name == 'tail':
                    commands.append('cp guard.s /usr/lib/bguard.s')
            commands.append('./a.out')
            result = subprocess.run([sys.executable, str(NATIVE / 'tools/simh_run.py'), *commands],
                                    env=env, capture_output=True, timeout=300)
            print(result.stdout.decode('latin-1'), end='')
            if result.returncode:
                raise AssertionError(result.stderr.decode('latin-1'))
            fs = FileSystem((V1 / 'images/rk0.dsk').read_bytes())

            def read(path):
                try:
                    return fs.read(f'tmp/{guest_dir}/{path}')
                except ValueError as error:
                    if 'missing or duplicate' not in str(error):
                        raise
                    return None

            assert b'b: unresolved assembler relocation' in result.stdout, result.stdout
            assert b'b: missing assembler tail' in result.stdout, result.stdout
            assert read('tail/a.out') == old, 'an absent assembler tail replaced the previous executable'
            assert fs.read('lib/bguard.s') == (NATIVE / 'runtime/bguard.s').read_bytes()
            assert read('bad/a.out') == old, 'an unresolved relocation replaced the previous executable'
            assert read('reserved/a.out') == old, 'a reserved path failure replaced the previous executable'
            assert read('reserved/.b.aout') == SCRATCH, 'the driver changed a caller-owned file'
            assert read('backup/a.out') == old, 'an occupied backup replaced the previous executable'
            assert read('backup/.b.prev') == SCRATCH, 'the driver changed a caller-owned backup'
            assert result.stdout.count(b'b: output scratch path exists') == 2, result.stdout
            assert b'b: a.out is a directory' in result.stdout, result.stdout
            assert read('dir/a.out/keep') == SCRATCH, 'the driver changed a caller-owned directory'
            assert result.stdout.replace(b'\r\n', b'\n').endswith(b'# ./a.out\nOK\n# '), result.stdout
            for name in cases:
                if name != 'backup':
                    assert read(f'{name}/.b.prev') is None
                assert read(f'{name}/input.b') == (BAD if name == 'bad' else GOOD).encode('ascii')
            assert read('bad/.b.aout') is None
            assert read('tail/.b.aout') is None
            assert read('good/.b.aout') is None
        finally:
            shutil.rmtree(stage)
    print('PASS: Unix V1 driver preserved previous output and caller files, then installed a runnable replacement')


if __name__ == '__main__':
    main()
