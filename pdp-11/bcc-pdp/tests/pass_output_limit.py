#!/usr/bin/env python3
"""Check the Unix V1 file limit before a compiler pass marks its output complete."""

import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile

NATIVE = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(NATIVE / part) for part in ('tools', 'bootstrap/tools')]
from build_passes import snapshot, source_text

LIMIT = 65535
DIAGNOSTIC = b'output exceeds Unix V1 file size'
INPUTS = {
    'b00': b'main(){' + b'0;' * 17000 + b'return(0);}\n',
    'b01': b'Adef main\n' + b'n 0\n' * 16377 + b'ps\nn 0\nrt\nAend\n',
    'b1': b'pr main 0 30000\n' + b'n 0\n' * 8192 + b'rt\nep 0\n',
}


def close_diagnostics():
    os.close(2)


def cases(command, stage, work, env, bounded_length):
    path = work / 'output'
    marker = work / 'done'
    source = work / 'input'
    inputs = ['input'] if stage == 'b00' else ['-i', 'input']

    def emit(data, *flags):
        path.unlink(missing_ok=True)
        marker.unlink(missing_ok=True)
        source.write_bytes(data)
        return subprocess.run([*command, *flags, '-o', 'output', '-s', 'done', *inputs],
                              cwd=work, env=env, capture_output=True, timeout=60)

    data = INPUTS[stage]
    wide = emit(data, '-w')
    assert wide.returncode == 0 and marker.read_bytes() == b'ok', (stage, wide)
    expected = path.read_bytes()
    assert len(expected) > LIMIT, (stage, len(expected))
    bounded = emit(data)
    assert bounded.returncode != 0 and not marker.exists(), (stage, bounded)
    assert DIAGNOSTIC in bounded.stdout + bounded.stderr, (stage, bounded)
    assert path.read_bytes() == expected[:bounded_length], stage

    marker.unlink(missing_ok=True)
    streamed = subprocess.run([*command, '-s', 'done', *inputs], cwd=work, env=env,
                              capture_output=True, preexec_fn=close_diagnostics, timeout=60)
    assert streamed.returncode != 0 and not marker.exists(), (stage, streamed)
    assert streamed.stdout == expected[:bounded_length], (stage, len(streamed.stdout))

    if stage == 'b01':
        at_limit = emit(data.replace(b'ps\nn 0\nrt\n', b'ps\nrt\n'))
        assert at_limit.returncode == 0 and marker.read_bytes() == b'ok', at_limit
        assert len(path.read_bytes()) == LIMIT, stage
    return 4 if stage == 'b01' else 3


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bcc', type=Path, help='also build and test the B-written passes')
    args = parser.parse_args()
    checks = 0
    with tempfile.TemporaryDirectory(prefix='bcc-pass-output-limit-') as directory:
        work = Path(directory)
        snapshot(work)
        env = dict(os.environ, APOUT_ROOT=str(work))
        for name in INPUTS:
            checks += cases([str(work / 'apout'), str(work / name)], name, work, env, LIMIT)
        if args.bcc:
            for kind, name in [('frontend', 'b00'), ('resolver', 'b01'), ('codegen', 'b1')]:
                file = work / (kind + '.b')
                file.write_text(source_text(kind))
                for width in ('16', '32', 'host'):
                    binary = work / 'host'
                    subprocess.run([str(args.bcc.resolve()), '--strict', '--pedantic',
                                    '--word=' + width, str(file), '-o', str(binary)],
                                   cwd=work, check=True, timeout=180)
                    checks += cases([str(binary)], name, work, env, LIMIT - LIMIT % 256)
    print(f'Results: {checks} passed, 0 failed')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
