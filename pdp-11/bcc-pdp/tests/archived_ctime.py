#!/usr/bin/env python3
"""Compare the s2 B date routine and BCC using the restored assembler, linker and kernel."""
from datetime import datetime, timedelta
import os
import secrets
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

NATIVE = Path(__file__).resolve().parents[1]
V1 = NATIVE.parent / 'unix-v1'
sys.path.insert(0, str(NATIVE / 'tools'))
from run_apout import build_snapshot_lock
from v1_files import FileSystem

DAY = 86400 * 60
CASES = [
    (0, 'Jan  1 00:00:00'), (59, 'Jan  1 00:00:00'), (60, 'Jan  1 00:00:00'),
    (119, 'Jan  1 00:00:01'), (120, 'Jan  1 00:00:01'), (179, 'Jan  1 00:00:02'),
    (180, 'Jan  1 00:00:02'), (239, 'Jan  1 00:00:03'), (240, 'Jan  1 00:00:04'),
    (241, 'Jan  1 00:00:04'), (3599, 'Jan  1 00:00:59'), (3600, 'Jan  1 00:01:00'),
    (DAY - 1, 'Jan  1 23:59:59'), (DAY, 'Jan  2 00:00:00'),
    (365 * DAY, 'Jan  1 00:00:00'), (424 * DAY, 'Feb 29 00:00:00'),
    (730 * DAY, 'Dec 31 00:00:00'), (731 * DAY, 'Dec 32 00:00:00'),
    (0xffffffff, 'Dec <9 12:06:28'),
]

# Follow the archived B name and entry cells. The wrapper reads B word
# addresses from the frame in r4 and returns through n11.
START = """.globl .ctime,n11
mov $times,next
mov $date,r0
clc
ror r0
mov r0,args+6
loop: mov next,r0
cmp r0,$endtime
bhis done
add $4,next
clc
ror r0
mov r0,args+4
mov $args,r4
mov .ctime,r0
mov (r0),r0
jsr pc,(r0)
mov $1,r0
sys write;date;020
br loop
done: sys exit
n11: rts pc
args: 0;0;0;0
next: 0
date: .=.+020
times:
"""


def main():
    words = [(value >> 16, value & 65535) for value, _ in CASES]
    assembly = START + ''.join(f'{high:o};{low:o}\n' for high, low in words) + 'endtime:\n'
    values = ','.join(str(word) for pair in words for word in pair)
    guest_dir = secrets.token_hex(4)
    program = (f'ticks[] {values};\n'
               'main(){extrn ticks,ctime,creat,write,close,chdir;auto date 8,i,fd;'
               f'if(chdir("/usr/tmp/{guest_dir}")<0)return(1);'
               'fd=creat("newtime",017);if(fd<0)return(1);i=0;'
               f'while(i<{len(words)*2}){{ctime(ticks+i,date);'
               'if(write(fd,date,16)!=16)return(2);i=i+2;}return(close(fd));}\n')
    expected = bytearray()
    months = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split()
    for value, _ in CASES:
        date = datetime(1971, 1, 1) + timedelta(seconds=value // 60)
        month = months[date.month - 1]
        expected.extend(f'{month} {date.day:2} {date:%H:%M:%S}\0'.encode('ascii'))
    archived = b''.join(text.encode('ascii') + b'\0' for _, text in CASES)

    with tempfile.TemporaryDirectory(prefix='bcc-archived-ctime-') as directory, build_snapshot_lock(NATIVE, exclusive=True):
        fixture = Path(directory) / 'compare.b'
        fixture.write_text(program)
        fixture.with_suffix('.out').write_bytes(b'')
        stage = V1 / 'fs/usr/tmp' / guest_dir
        stage.mkdir(parents=True)
        staged = stage / 'ctest.s'
        env = dict(os.environ, _BCC_NATIVE_LOCKED='1')
        try:
            staged.write_text(assembly)
            subprocess.run(['bash', str(NATIVE / 'tools/v1-run.sh'), str(fixture), '--workdir', '/usr/tmp'],
                           env=env, check=True, timeout=600)
            subprocess.run([sys.executable, str(NATIVE / 'tools/simh_run.py'), f'chdir /usr/tmp/{guest_dir}',
                            'as ctest.s', 'cp a.out tstart.o', 'rm a.out',
                            'ld tstart.o /usr/lib/libb.a', './a.out >oldtime'],
                           env=env, check=True, timeout=300)
            fs = FileSystem((V1 / 'images/rk0.dsk').read_bytes())
            linked = fs.read(f'tmp/{guest_dir}/a.out')
            magic, text, _, _, _, _, _, stripped = struct.unpack_from('<8H', linked)
            assert magic == 0o407 and stripped and len(linked) >= 16 + text
            assert fs.read(f'tmp/{guest_dir}/oldtime') == archived, 's2 libb.a date records differ'
            assert fs.read(f'tmp/{guest_dir}/newtime') == expected, 'BCC calendar date records differ'
        finally:
            staged.unlink(missing_ok=True)
            stage.rmdir()
    print(f'PASS: {len(CASES)} s2 archive records and {len(CASES)} BCC records in Unix V1')


if __name__ == '__main__':
    main()
