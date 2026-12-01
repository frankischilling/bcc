#!/usr/bin/env python3
"""Check source reads and the lifetime of generated C files."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def driver_cases(compiler, work):
    def build(*arguments, **kwargs):
        return subprocess.run([str(compiler), *arguments], cwd=work, capture_output=True,
                              timeout=60, **kwargs)

    source = work / 'main.b'
    source.write_text('main(){return(0);}')
    sibling = source.with_suffix('.b.c')
    original = b'/* an unrelated C file */\n'
    sibling.write_bytes(original)
    executable = work / 'program'
    result = build(source, '-o', executable)
    yield ('preserve-sibling', result.returncode == 0 and sibling.exists()
           and sibling.read_bytes() == original, result.stderr)

    provider = work / 'provider.b'
    provider.write_text('answer(){return(42);}')
    result = build('--strict', '/dev/stdin', provider, '-o', executable,
                   input=b'main(){extrn answer;return(answer()!=42);}')
    if result.returncode == 0:
        result = subprocess.run([executable], capture_output=True, timeout=10)
    yield 'source-stream', result.returncode == 0, result.stderr

    parts = []
    for index in range(130):
        part = work / f'part{index}.b'
        part.write_text(f'part{index} {index};')
        parts.append(part)
    entry = work / 'many.b'
    entry.write_text('main(){extrn part0,part129;return(part0!=0 | part129!=129);}')
    result = build('--strict', entry, *parts, '-o', executable)
    if result.returncode == 0:
        result = subprocess.run([executable], capture_output=True, timeout=10)
    yield 'link-many-inputs', result.returncode == 0, result.stderr

    result = build('--keep-c', source, '-o', executable)
    kept = [Path(line.removeprefix('Generated C: ')) for line in result.stderr.decode().splitlines()
            if line.startswith('Generated C: ')]
    ok = (result.returncode == 0 and len(kept) == 1 and kept[0] != sibling
          and kept[0].is_file() and kept[0].stat().st_mode & 0o777 == 0o600
          and b'int main' in kept[0].read_bytes())
    yield 'keep-private-c', ok, result.stderr
    for path in kept:
        path.unlink()

    prefix = work / 'raw.b'
    prefix.write_text('main(){return(7);}')
    raw = work / 'raw.b\x04 path.b'
    raw.write_text('main(){return(42);}')
    raw_output = work / "out\x04 with 'quotes'"
    output_prefix = work / 'out'
    output_prefix.write_bytes(b'keep this file')
    result = build(raw, '-o', raw_output)
    if result.returncode == 0 and raw_output.is_file():
        result = subprocess.run([raw_output], capture_output=True, timeout=10)
    yield ('raw-input-and-output', result.returncode == 42
           and output_prefix.read_bytes() == b'keep this file', result.stderr)

    result = build('--emit-c', raw)
    generated = raw.with_suffix('.b.c')
    yield ('raw-generated-c', result.returncode == 0 and generated.is_file()
           and b'int main' in generated.read_bytes()
           and not prefix.with_suffix('.b.c').exists(), result.stderr)

    # A byte in a filename can follow a complete compiler option.
    (work / '-S\x04.b').write_text('main(){return(21);}')
    result = build('-S\x04.b', '-o', executable)
    if result.returncode == 0 and not result.stdout and executable.is_file():
        result = subprocess.run([executable], capture_output=True, timeout=10)
    yield 'raw-option-prefix', result.returncode == 21, result.stderr

    runtime = work / 'runtime\x04lib'
    runtime.symlink_to(ROOT / 'lib', target_is_directory=True)
    (work / 'header').write_text('#error unexpected path\n')
    header = work / "header\x04 with 'quotes'.h"
    header.write_text('#define EXACT_ARGUMENT 1\n')
    result = build('--libdir', runtime, source, '-o', executable, '-X', '-include', '-X', header)
    yield 'raw-library-and-extra-arguments', result.returncode == 0, result.stderr

    aliases = work / 'aliases'
    aliases.mkdir()
    protected = aliases / 'protected.b'
    protected_bytes = b'main(){return(42);}'
    protected.write_bytes(protected_bytes)
    hard = aliases / 'hard'
    os.link(protected, hard)
    symlink = aliases / 'symbolic'
    symlink.symlink_to(protected.name)
    for label, target in (('same-path', protected), ('hard-link', hard), ('symbolic-link', symlink)):
        result = build(protected, '-o', target)
        yield ('input-as-executable-' + label, result.returncode > 0
               and b'would overwrite an input' in result.stderr
               and protected.read_bytes() == protected_bytes, result.stderr)

    sidecar = protected.with_suffix('.b.c')
    os.link(protected, sidecar)
    result = build('--emit-c', protected)
    yield ('input-as-generated-c', result.returncode > 0
           and b'would overwrite an input' in result.stderr
           and protected.read_bytes() == protected_bytes, result.stderr)
    sidecar.unlink()

    earlier = aliases / 'earlier.b'
    later = aliases / 'later.b'
    earlier.write_text('one 1;')
    later.write_text('two 2;')
    earlier_c = earlier.with_suffix('.b.c')
    later_c = later.with_suffix('.b.c')
    later_c.symlink_to(earlier_c.name)
    result = build('--emit-c', earlier, later)
    yield ('generated-c-dangling-alias', result.returncode > 0
           and b'generated C paths share an output' in result.stderr
           and later_c.is_symlink() and not earlier_c.exists(), result.stderr)
    later_c.unlink()

    aliased_parent = aliases / 'same-directory'
    aliased_parent.symlink_to(aliases, target_is_directory=True)
    result = build('--emit-c', earlier, aliased_parent / earlier.name)
    yield ('generated-c-parent-alias', result.returncode > 0
           and b'generated C paths share an output' in result.stderr
           and not earlier_c.exists(), result.stderr)

    result = build('-S', protected, '-o', protected)
    yield ('stdout-only-ignores-output-path', result.returncode == 0
           and b'int main' in result.stdout
           and protected.read_bytes() == protected_bytes, result.stderr)

    tools = work / 'tools'
    tools.mkdir()
    gcc = tools / 'gcc'
    # Wait for both drivers to reach GCC before either may remove its input.
    gcc.write_text(f'#!{sys.executable}\n' + """
import os
from pathlib import Path
import sys
import time

index = sys.argv.index('-o')
output = Path(sys.argv[index + 1])
path = Path(sys.argv[index + 2]).resolve()
output.with_suffix('.path').write_text(str(path))
if output.name == 'fail':
    sys.exit(1)
other = Path('two.path' if output.name == 'one' else 'one.path')
deadline = time.monotonic() + 15
while not other.is_file():
    if time.monotonic() >= deadline:
        sys.exit(2)
    time.sleep(0.02)
gcc = os.environ['BCC_TEST_GCC']
os.execv(gcc, [gcc, *sys.argv[1:]])
""")
    gcc.chmod(0o755)
    env = dict(os.environ, PATH=str(tools) + os.pathsep + os.environ['PATH'],
               BCC_TEST_GCC=shutil.which('gcc'))
    stream = work / 'input'
    stream.write_text('main(){return(0);}')
    processes = [subprocess.Popen([str(compiler), str(stream), '-o', name, '-X', '-g'],
                                  env=env, cwd=work, stdout=subprocess.PIPE,
                                  stderr=subprocess.PIPE) for name in ('one', 'two')]
    try:
        outputs = [process.communicate(timeout=45) for process in processes]
    finally:
        for process in processes:
            if process.poll() is None:
                process.kill()
                process.wait()
    records = [work / (name + '.path') for name in ('one', 'two')]
    paths = [Path(record.read_text()) for record in records if record.is_file()]
    ok = (all(process.returncode == 0 for process in processes) and len(paths) == 2
          and paths[0] != paths[1] and all(not path.exists() for path in paths))
    yield 'concurrent-private-c', ok, outputs
    images = [work / name for name in ('one', 'two')]
    same = all(image.is_file() for image in images) and images[0].read_bytes() == images[1].read_bytes()
    yield 'reproducible-with-debug', same, outputs


    result = build(stream, '-o', 'fail', env=env)
    record = work / 'fail.path'
    ok = result.returncode > 0 and record.is_file() and not Path(record.read_text()).exists()
    yield 'remove-c-after-gcc-failure', ok, result.stderr


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build', type=Path, default=ROOT / 'bcc-b/build')
    args = parser.parse_args()
    passed = failed = 0
    with tempfile.TemporaryDirectory(prefix='bbc-input-') as directory:
        work = Path(directory)
        unreadable = work / 'directory.b'
        unreadable.mkdir()
        empty = work / 'empty.b'
        empty.write_bytes(b'')
        valid = work / 'valid.b'
        valid.write_text('main(){return(0);}\n')
        cases = [
            ('read-error', unreadable, b'cannot read input'),
            ('open-error', work / 'missing.b', b'cannot open input'),
            ('empty', empty, None),
            ('valid', valid, None),
        ]
        for stage in (1, 2, 3):
            compiler = args.build.resolve() / f'stage{stage}/bbc'
            for strict in (False, True):
                flags = ['--strict', '--pedantic'] if strict else []
                for name, path, diagnostic in cases:
                    result = subprocess.run([str(compiler), *flags, '-S', str(path)],
                                            cwd=work, capture_output=True, timeout=30)
                    output = result.stdout + result.stderr
                    if diagnostic is None:
                        ok = result.returncode == 0 and bool(result.stdout) and not result.stderr
                    else:
                        ok = result.returncode > 0 and diagnostic in output
                    print(f'{"PASS" if ok else "FAIL"}: stage{stage}/input/{strict}/{name}', flush=True)
                    if not ok:
                        print(result.returncode, repr(output))
                    passed += ok
                    failed += not ok
            stage_work = work / f'stage{stage}'
            stage_work.mkdir()
            for name, ok, detail in driver_cases(compiler, stage_work):
                print(f'{"PASS" if ok else "FAIL"}: stage{stage}/driver/{name}', flush=True)
                if not ok:
                    print(repr(detail))
                passed += ok
                failed += not ok
    print(f'Results: {passed} passed, {failed} failed')
    return bool(failed)


if __name__ == '__main__':
    raise SystemExit(main())
