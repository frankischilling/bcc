#!/usr/bin/env python3
"""Run the shipped copy and cmp commands and check the resulting Unix V1 disk."""
import fcntl
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


NATIVE = Path(__file__).resolve().parents[1]
V1 = NATIVE.parent/'unix-v1'
sys.path.insert(0, str(NATIVE/'tools'))
from v1_files import FileSystem


def main():
    payload = bytes(range(256)) + b'last'
    with tempfile.TemporaryDirectory(prefix='bcc-examples-v1-') as directory:
        work = Path(directory)
        with (NATIVE/'.native-build.lock').open('a') as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            staging = V1/'fs/usr/tmp'
            staging.mkdir(parents=True, exist_ok=True)
            src, dst = staging/'bcsrc', staging/'bcdst'
            saved = {p:(p.read_bytes(), p.stat().st_mode & 0o777) if p.exists() else None for p in (src,dst)}
            try:
                src.write_bytes(payload)
                dst.write_bytes(b'old destination' * 32)
                for name, expected in [('copy', b''), ('cmp', b'same\n')]:
                    program = work/(name + '.b')
                    shutil.copyfile(NATIVE/'examples'/program.name, program)
                    program.with_suffix('.out').write_bytes(expected)
                    subprocess.run(['bash', str(NATIVE/'tools/v1-run.sh'), str(program),
                                    '--workdir', '/usr/tmp', '--argument=bcsrc', '--argument=bcdst'],
                                   env=dict(os.environ, _BCC_NATIVE_LOCKED='1'), check=True, timeout=360)
                    disk = FileSystem((V1/'images/rk0.dsk').read_bytes())
                    assert disk.read('tmp/bcsrc') == payload, (name, 'source changed')
                    copied = disk.read('tmp/bcdst')
                    assert copied == payload, (name, 'wrong destination')
                    dst.write_bytes(copied)
                    print(f'PASS: Unix-V1 example/{name}', flush=True)
            finally:
                for path, original in saved.items():
                    if original is None:
                        path.unlink(missing_ok=True)
                    else:
                        path.write_bytes(original[0])
                        path.chmod(original[1])


if __name__ == '__main__':
    main()
