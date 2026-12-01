#!/usr/bin/env python3
"""Run the prompt fixture through the standalone shell command runner."""
import os
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
fixture = root / 'tests/v1/console_prompt.b'
sys.path.insert(0, str(root / 'tools'))
from run_apout import build_snapshot_lock

with build_snapshot_lock(root, exclusive=True):
    env = dict(os.environ, _BCC_NATIVE_LOCKED='1')
    subprocess.run(['bash', str(root / 'tools/v1-run.sh'), str(fixture)],
                   env=env, check=True, timeout=600)
    result = subprocess.run([sys.executable, str(root / 'tools/simh_run.py'),
                             'echo first', './a.out', 'echo last'],
                            env=env, capture_output=True, timeout=180)
expected = (b'# echo first\nfirst \n# ./a.out\n' + fixture.with_suffix('.out').read_bytes()
            + b'# echo last\nlast \n# ')
assert result.returncode == 0 and result.stdout.replace(b'\r\n', b'\n').endswith(expected), result
print('PASS: the guest shell completed all three commands and retained the prompt-shaped output')
