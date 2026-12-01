#!/usr/bin/env python3
"""Exercise the real Make/shell lock entry points against shared scratch files."""
import os
from pathlib import Path
import signal
import sys
import subprocess
import tempfile
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from run_apout import emit_seed_image

MARKER='else\nexport _BCC_NATIVE_LOCKED\n'
BODY='''
.PHONY: all
all:
	@mkdir active
	@printf '%s\\n' "$(_BCC_NATIVE_LOCKED)" >> events
	@HERE="$(CURDIR)" sh -c '. ./native-lock.sh; $(MAKE) --no-print-directory -f nested.mk'
	@rmdir active
endif
'''


def main():
    source=(ROOT/'Makefile').read_text()
    if MARKER not in source: raise RuntimeError('native Make lock entry point is missing')
    wrapper=source.split(MARKER,1)[0]+MARKER+BODY
    env=dict(os.environ)
    for name in ('_BCC_NATIVE_LOCKED','MAKEFLAGS','MFLAGS','MAKELEVEL'):
        env.pop(name,None)
    passed=failed=0
    with tempfile.TemporaryDirectory(prefix='bcc-build-lock-') as directory:
        for direct in (False,True):
            work=Path(directory)/str(direct);work.mkdir()
            (work/'Makefile').write_text(wrapper)
            (work/'native-lock.sh').write_bytes((ROOT/'tools/native-lock.sh').read_bytes())
            (work/'nested.mk').write_text('all:\n\t@test "$(_BCC_NATIVE_LOCKED)" = 1\n\t@sleep 0.1\n')
            make=['make','--no-print-directory','all']
            first=['sh','-c','. ./native-lock.sh; make --no-print-directory all'] if direct else make
            children=[subprocess.Popen(command,cwd=work,env=dict(env,HERE=str(work)),stdout=subprocess.PIPE,stderr=subprocess.PIPE,start_new_session=True)
                      for command in (first,make)]
            results=[]
            try:
                for child in children:
                    out,err=child.communicate(timeout=10)
                    results.append((child.returncode,out,err))
                events=(work/'events').read_text().splitlines() if (work/'events').exists() else []
                ok=all(status==0 for status,out,err in results) and events==['1','1'] and not (work/'active').exists()
            except subprocess.TimeoutExpired:
                ok=False
            finally:
                for child in children:
                    if child.poll() is None:
                        os.killpg(child.pid,signal.SIGKILL)
                        child.communicate()
            print(f'{"PASS" if ok else "FAIL"}: build-lock/{"script-and-make" if direct else "two-makes"}')
            if not ok: print(results)
            passed+=ok;failed+=not ok
        work = Path(directory)/'corpus'
        cases = work/'tests/run'
        cases.mkdir(parents=True)
        tools = work/'tools'
        tools.mkdir()
        for name in ('run_apout.py', 'apout_image.py', 'runtime_selection.py'):
            (tools/name).symlink_to(ROOT/'tools'/name)
        (work/'tests/run_suite.py').write_bytes((ROOT/'tests/run_suite.py').read_bytes())
        (cases/'hello.b').write_text('main(){return(0);}')
        (cases/'hello.out').write_text('OK\n')
        driver = tools/'run-apout.sh'
        driver.write_text('''#!/bin/sh
set -eu
test "$_BCC_NATIVE_LOCKED" = 1
if flock -xn "$(dirname "$0")/../.native-build.lock" true; then exit 1; fi
echo OK
''')
        driver.chmod(0o755)
        result = subprocess.run([sys.executable, str(work/'tests/run_suite.py')], env=env,
                                capture_output=True, timeout=10)
        ok = result.returncode == 0 and b'PASS: hello' in result.stdout
        print(f'{"PASS" if ok else "FAIL"}: build-lock/corpus-snapshot')
        if not ok: print(result)
        passed += ok
        failed += not ok
        # The parent must own the shared lock when the timed compiler starts.
        seed = Path(directory) / 'seed'
        (seed / 'tools').mkdir(parents=True)
        (seed / 'tools/run_apout.py').write_text("""import fcntl, os, sys
from pathlib import Path
assert os.environ['_BCC_NATIVE_LOCKED'] == '1'
with (Path(__file__).resolve().parents[1] / '.native-build.lock').open('a') as lock:
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        pass
    else:
        raise AssertionError('seed build has no shared lock')
assert sys.argv[1:] == ['--emit-image', 'out', '--raw-v1', 'input.b']
""")
        # The project Makefile can set the marker for its own checkout. This
        # fixture owns a different lock and must acquire it independently.
        with patch.dict(os.environ, env, clear=True):
            emit_seed_image(seed, 'input.b', 'out', raw_v1=True)
        print('PASS: build-lock/timed-seed-image')
        passed += 1
    print(f'Results: {passed} passed, {failed} failed')
    return bool(failed)


if __name__=='__main__': raise SystemExit(main())
