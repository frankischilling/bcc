#!/usr/bin/env python3
"""Check stable object outputs, separate strict linking, and input preservation."""
import argparse
from pathlib import Path
import subprocess
import tempfile


def output_planning(compiler, work):
    def run(*args):
        return subprocess.run([compiler, '--strict', *args], cwd=work,
                              capture_output=True, timeout=30)

    source = work / 'main.b'
    part = work / 'part.b'
    source.write_text('main(){extrn part;return(part()!=42);}')
    part.write_text('part(){return(42);}')
    generated = work / 'main.b.c'
    sentinel = b'previous output\n'

    generated.write_bytes(sentinel)
    result = run('--emit-c', source, part, '-o', generated)
    yield ('executable-and-c-same-path', result.returncode > 0
           and b'conflicts with output' in result.stderr and generated.read_bytes() == sentinel
           and not (work / 'part.b.c').exists(), result.stderr)

    other_c = work / 'part.b.c'
    other_c.unlink(missing_ok=True)
    generated.write_bytes(sentinel)
    other_c.hardlink_to(generated)
    result = run('--emit-c', source, part, '-o', 'program')
    yield ('generated-c-hardlinks', result.returncode > 0 and b'conflicts with output' in result.stderr
           and generated.read_bytes() == other_c.read_bytes() == sentinel
           and not (work / 'program').exists(), result.stderr)
    other_c.unlink()
    generated.unlink()

    (work / 'alias').symlink_to('.', target_is_directory=True)
    result = run('-c', '--emit-c', source, '-o', 'alias/main.b.c')
    yield ('object-and-c-same-directory-entry', result.returncode > 0
           and b'conflicts with output' in result.stderr and not generated.exists(), result.stderr)

    generated.unlink(missing_ok=True)
    generated.symlink_to('missing')
    result = run('--emit-c', source, part, '-o', 'missing')
    yield ('dangling-generated-c-alias', result.returncode > 0 and b'conflicts with output' in result.stderr
           and generated.is_symlink() and not (work / 'missing').exists(), result.stderr)
    generated.unlink()

    first_obj = work / 'main.o'
    second_obj = work / 'part.o'
    first_obj.write_bytes(sentinel)
    second_obj.hardlink_to(first_obj)
    result = run('-c', source, part)
    yield ('object-hardlinks', result.returncode > 0 and b'conflicts with output' in result.stderr
           and first_obj.read_bytes() == second_obj.read_bytes() == sentinel, result.stderr)

    result = run('--emit-c', source, part, '-o', 'program')
    yield ('distinct-explicit-outputs', result.returncode == 0 and b'int main' in generated.read_bytes()
           and b'int main' not in other_c.read_bytes(), result.stderr)

    for flags, inputs, label in (([], [source, part], 'executable'),
                                 (['-g'], [source, part], 'executable-with-debug'),
                                 (['-c', '-g'], [part], 'object-with-debug')):
        first = run(*flags, *inputs, '-o', 'one')
        second = run(*flags, *inputs, '-o', 'two')
        ok = (first.returncode == second.returncode == 0
              and (work / 'one').read_bytes() == (work / 'two').read_bytes())
        yield 'reproducible-' + label, ok, (first.stderr, second.stderr)

    first = run('--asm', part)
    second = run('--asm', part)
    yield ('reproducible-assembly', first.returncode == second.returncode == 0
           and bool(first.stdout) and first.stdout == second.stdout, (first.stderr, second.stderr))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', type=Path, required=True)
    args = parser.parse_args()
    compiler = str(args.compiler.resolve())
    passed = failed = 0
    with tempfile.TemporaryDirectory(prefix='bcc-object-output-') as directory:
        root = Path(directory)
        first = root/'a.out'
        first.write_text('first(){return("a*0b**c");}\n')
        second = root/'second.b'
        second.write_text('second(){return(7); }\n')
        for flag, expected in [('--dump-ast', b'FUNC second'), ('--dump-tokens', b"'second'")]:
            command = [compiler, flag, first.name, second.name]
            result = subprocess.run(command, cwd=root, capture_output=True, timeout=10)
            bad = root/'bad.b'
            bad.write_text('bad(){return("unclosed);}')
            failure = subprocess.run([*command[:3], bad.name], cwd=root, capture_output=True, timeout=10)
            ok = (result.returncode == 0 and expected in result.stdout and b'a*0b**c' in result.stdout
                  and failure.returncode > 0 and b'bad.b' in failure.stderr)
            print(f'{"PASS" if ok else "FAIL"}: {flag}/multiple-inputs')
            if not ok: print(result, failure)
            passed += ok
            failed += not ok
        for flag in ('-S', '--asm'):
            result = subprocess.run([compiler, flag, first.name], cwd=root, capture_output=True, timeout=30)
            ok = result.returncode == 0 and bool(result.stdout) and first.read_text().startswith('first()')
            print(f'{"PASS" if ok else "FAIL"}: {flag}/stdout-source')
            if not ok: print(result.stderr)
            passed += ok
            failed += not ok
        (root/'callee.b').write_text('callee(){return(42);}')
        for size in (8191, 8192, 16384):
            body = b'main(){extrn callee;return(callee()!=42);}'
            text = body.rjust(size)
            binary = root/f'pipe-{size}'
            result = subprocess.run([compiler, '--strict', '/dev/stdin', 'callee.b', '-o', binary],
                                    cwd=root, input=text, capture_output=True, timeout=30)
            if result.returncode == 0:
                result = subprocess.run([binary], cwd=root, capture_output=True, timeout=10)
            ok = result.returncode == 0
            print(f'{"PASS" if ok else "FAIL"}: stream/{size}/separate-definition')
            if not ok: print(result.stderr)
            passed += ok
            failed += not ok
        folder = root/'directory.b'
        folder.mkdir()
        result = subprocess.run([compiler, '-S', folder.name], cwd=root, capture_output=True, timeout=10)
        ok = result.returncode > 0 and b"cannot read 'directory.b'" in result.stderr and not result.stdout
        print(f'{"PASS" if ok else "FAIL"}: stream/directory')
        if not ok: print(result)
        passed += ok
        failed += not ok
        for bits in ('host', '16'):
            for inline in (False, True):
                work = root/f'{bits}-{inline}'; work.mkdir()
                flags = ['--strict', '--pedantic', f'--word={bits}']
                if inline: flags.append('--inline-runtime')
                def run(*arguments):
                    return subprocess.run([compiler, *flags, *arguments], cwd=work, capture_output=True, timeout=30)
                def check(ok, label, detail=''):
                    nonlocal passed, failed
                    passed += bool(ok); failed += not ok
                    print(f'{"PASS" if ok else "FAIL"}: object/{bits}/{inline}/{label}', flush=True)
                    if not ok: print(detail)
                source = work/'part name.b'
                source.write_text('item 41; select(n){return(n+1);} malloc(n){return(n+2);} strlen(n){return(n+1);}\n')
                result = run('-c', str(source), '-o', 'part name.o')
                obj = work/'part name.o'
                ok = result.returncode == 0 and obj.is_file() and obj.read_bytes().startswith(b'\x7fELF')
                check(ok, 'named', result.stderr)
                caller = work/'caller.b'
                caller.write_text('main(){extrn select,item,malloc,strlen;auto saved;saved=select;select=malloc;if(select(item)!=43 | saved(item)!=42)return(1);select=saved;return(select(item)!=42 | malloc(item)!=43 | strlen(item)!=42);}\n')
                if ok:
                    result = run(str(caller), '-X', str(obj), '-o', 'linked')
                    if result.returncode == 0:
                        result = subprocess.run([str(work/'linked')], capture_output=True, timeout=10)
                    check(result.returncode == 0 and not result.stdout, 'separate-link', result.stderr)
                else: check(False, 'separate-link', 'object compilation failed')
                (work/'first.b').write_text('first(){return(1);}\n')
                (work/'second.b').write_text('second 2;\n')
                result = run('-c', 'first.b', 'second.b')
                check(result.returncode == 0 and (work/'first.o').is_file() and (work/'second.o').is_file()
                      and not list(work.glob('bcc_*.o')), 'default-names', result.stderr)
                result = run('-c', 'first.b', 'second.b', '-o', 'ambiguous.o')
                check(result.returncode != 0 and b'exactly one input' in result.stderr
                      and not (work/'ambiguous.o').exists(), 'ambiguous-output', result.stderr)
                for name in ('a','b'):
                    (work/name).mkdir(); (work/name/'same.b').write_text(name+'(){return(0);}\n')
                result = run('-c', 'a/same.b', 'b/same.b')
                check(result.returncode != 0 and b'same object path' in result.stderr
                      and not (work/'same.o').exists(), 'duplicate-basename', result.stderr)
                original = source.read_bytes()
                for alias, make_alias in [('hard.b', lambda p: p.hardlink_to(source)),
                                           ('soft.b', lambda p: p.symlink_to(source))]:
                    path = work/alias; make_alias(path)
                    result = run('-c', str(source), '-o', alias)
                    check(result.returncode != 0 and b'overwrite input' in result.stderr
                          and source.read_bytes() == original, alias+'-protected', result.stderr)
                generated = Path(str(source)+'.c')
                generated.symlink_to(source)
                result = run('--emit-c', str(source), '-o', 'kept')
                check(result.returncode != 0 and b'overwrite input' in result.stderr
                      and source.read_bytes() == original, 'generated-c-protected', result.stderr)
                result = run(str(source), '-o', str(source))
                check(result.returncode != 0 and b'overwrite input' in result.stderr
                      and source.read_bytes() == original, 'executable-protected', result.stderr)
        planning = root / 'planned'
        planning.mkdir()
        for name, ok, detail in output_planning(compiler, planning):
            print(f'{"PASS" if ok else "FAIL"}: object/planning/{name}', flush=True)
            if not ok:
                print(detail)
            passed += ok
            failed += not ok
    print(f'Results: {passed} passed, {failed} failed')
    return bool(failed)


if __name__ == '__main__':
    raise SystemExit(main())
