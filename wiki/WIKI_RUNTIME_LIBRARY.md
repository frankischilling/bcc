# Runtime library

The host compiler uses `lib/libb.c` and its private headers, either linked
with generated C or embedded by `--inline-runtime`. It does not ship a
separate historical `libb.a`. Native PDP-11 programs use assembly syscall
wrappers and a B-written library under `pdp-11/bcc-pdp/runtime/`.

The experimental Linux x86-64 B-native tools have a separate, smaller
[library](../native-b/lib/README.md). Its B-source providers include
formatting, character/string I/O, counted `execv`, `chdir`, `link`, `getuid`, `stat`, `fstat`, `time`, and `ctime`.
They use the native syscall bridge rather than a linked C runtime. This is not
yet the full interface map below.

These implementations share tested interfaces, but are not interchangeable
Unix ABIs. Declare the library names you use with `extrn`. Host convenience
functions are not evidence that those functions existed in the selected
historical B environment.

## Interface map

- Characters and strings: `char`, `lchar`, `getchar`, `putchar`, `getstr`,
  `putstr`. See [strings](WIKI_STRING_OPERATIONS.md).
- Formatting: `printf` and `printn`. See [formatting rules](WIKI_IO_FUNCTIONS.md).
- Descriptors: `open`, `creat`, `close`, `read`, `write`, `seek`.
- Filesystem: `chdir`, `chmod`, `chown`, `link`, `unlink`, `stat`, `fstat`,
  `mkdir` (also available as `makdir`). See [file I/O](WIKI_FILE_IO.md).
- Processes and identity: `fork`, `wait`, `execl`, `execv`, `exit`, `getuid`,
  `setuid`. Host permission checks remain in force.
- Time: `time` and `ctime`, described below.
- Terminal and interrupts: `gtty`, `stty`, `intr`, with the limits below.

Host additions include `alloc`, `free`, `abort`, `system`, `usleep`, `argc`,
function-style `argv(i)`, `print`, `putnum`, `flush`,
`openr`, `openw`, `reread`, and `callf`. Do not assume the native compiler
implements every host helper. The host ABI declarations are in
[`libb.h`](../lib/libb.h), and source-name binding is in
[`bcc-c/emitter.c`](../bcc-c/emitter.c).

## Writable library bindings

A program can supply its own function or data cell for a library name.
Formatting follows those bindings when it calls `char`, `putchar`, and
`printn`; line input follows `getchar` and `lchar`. Changing a supplied cell
also changes later callbacks. See the [output-capture example](../examples/b72/library_capture.b).
Host calls and function values resolve supplied library definitions even
when the provider was compiled into a separate object. Ordinary separate
B-object linking still requires strict mode when a name is not a known
runtime entry; compatibility mode also exposes C calls.

The host and bootstrap also give runtime-owned functions writable cells.
You can save `putchar`, replace it through its name or `&putchar`, and restore
it without defining a replacement cell in the source. Saved function values
continue to call the original body. Cells and input/output state are shared
across inline-runtime modules. See the [save-and-restore example](../examples/b72/library_cells.b).

Built-in calls use the actual B argument count. Fixed-arity helpers ignore
extra arguments after evaluating them; missing required arguments produce a
runtime diagnostic. `printf` checks that a conversion has an argument, and
`execl` requires its terminating zero within the supplied list. These checks
are host safety behavior, not promises made by historical B. `callf` uses the
same cell interface, but remains a host interoperability extension limited to
ten arguments after the symbol name.

## Host command-line replay

`reread()` makes subsequent character input replay the program name and
arguments, joined with spaces and followed by a newline. After that input
ends, reading resumes from standard input. Empty arguments preserve their
space-separated positions; shell quoting is not reconstructed. With no
arguments after the program name, the helper leaves input unchanged.

Calling it again replaces any unread replay. It uses an anonymous seekable
file, so long argument lists do not depend on pipe capacity and repeated calls
do not accumulate open descriptors. This is a host helper, not a B72 library
entry.

## Library names vary by date

The [November 1971 library list](https://www.nokia.com/bell-labs/about/dennis-m-ritchie/man71.pdf#page=15)
includes `getchr`, `putchr`, `makdir`, and `intr`. The January 1972 B reference
instead describes `getchar`, `putchar`, and `mkdir` in its library section.
Those older names are not modern inventions. BCC retains several of them,
but a shared name does not prove identical semantics: the host `putchr`
helper writes one low byte, while `putchar` supports packed character pairs.
The host signal wrapper is also not a reconstruction of the original
interpreter's interrupt-handler mechanism.

## Arguments and process replacement

The predefined vector `argv` contains a count at index zero and the program
name at index one. Its argument strings use Unix NUL termination. Host
`argc()` and `argv(i)` are separate compatibility calls: their indexing
starts at zero for the program name, and function-style `argv(i)` returns a
B-terminated copy. Do not confuse either interface with optional main
parameters, whose conventions differ between host and native builds.

`execv(path,vector,count)` passes exactly `count` strings, including the
new program's argument zero. `execl` takes the path followed by arguments
and a zero sentinel. Both replace the current process on success and return
on failure. The host wrappers convert packed strings before calling libc;
they are not direct calls with host `char **` pointers.

`fork()` returns zero in the child and a process ID in the parent, or a
negative result on failure. `wait()` returns a process ID; do not interpret
that value as an exit status. Host-sized process IDs need not fit in a
16-bit B word. The fast native test observer is not a substitute for tests
inside the restored Unix kernel.

## File status

The C-backed host runtime and Linux x86-64 B-native `stat` and `fstat` use the
[November 1971 status layout](https://www.tuhs.org/cgi-bin/utree.pl?file=V1/man/man2/stat.2),
not a host `struct stat`. Supply 20 B cells. A successful host call fills
17 cells and leaves the final three untouched; failure leaves the buffer
unchanged. Null buffers are rejected.

- Cell 0: low 16 bits of the inode number.
- Cell 1: allocation, directory, large-file, and permission flags.
- Cell 2: link count in the low byte, owner ID in the high byte.
- Cell 3: byte size modulo 65,536.
- Cells 4-11: zero; host disk block addresses are not V1 addresses.
- Cells 12-13 and 14-15: creation and modification times, high word first.
- Cell 16: zero, reserved.

The host's status-change time substitutes for unavailable creation time.
The large-file flag reflects a size above 4,096 bytes. V1's owner/other
permission fields cannot represent independent host group permissions.
Use 16-bit mode for byte access at PDP-11 offsets. These are explicit host
approximations, not a reconstructed disk inode. Native PDP-11 calls use the
restored filesystem and kernel's record.

## Time and date

`time(tv)` writes two words, high word first, containing a 32-bit count of
60 Hz ticks since January 1, 1971. The count wraps after about 2.27 years;
it cannot encode today's date without wrapping. `ctime(tv,date)` writes
15 printable characters and a NUL into a 16-byte destination, with no
newline. It is not a B-terminated string. The Linux B-native providers use
the same record and date-buffer conventions without a C runtime.

<!-- bcc-example {"stdout":"Jan  1 00:00:00\n","native":true,"bootstrap":true} -->
```b
main() {
    extrn ctime, char, putchar;
    auto tv 2, date 8, i;
    tv[0]=0; tv[1]=0;
    ctime(tv,date);
    i=0;
    while(i<15) { putchar(char(date,i)); i=+1; }
    putchar('*n');
    return(0);
}
```

See the [V1 time entry](https://www.tuhs.org/cgi-bin/utree.pl?file=V1/man/man2/time.2)
and the date-boundary tests for the representation, not the modern Unix
seconds-since-1970 interface.

## Terminal and signal limits

The host `gtty` and `stty` wrappers expose POSIX input, output and local
flags. Unix V1 uses DC-11 receiver and transmitter register words followed
by a line-mode word. A zero register argument leaves that register alone.
On the restored kernel, setting octal 010 enabled echo and clearing it
suppressed echo. Both settings delivered the input character to a program
reading in raw mode. The November 1971 manual gives the opposite meaning
for 010. The fast emulator stubs these calls.
[Terminal evidence](../docs/historical-audit.md#terminal-mode-and-echo)
and [host mapping question](https://github.com/frankischilling/bcc/issues/30).

Host `intr(0)` ignores SIGINT and `intr(1)` restores its default termination
behavior, matching the two special values in the historical syscall.
Historical location-based interrupt handlers are not implemented on the
host: other arguments return -1 without changing the current disposition.
Programs that alter terminal settings must save and restore them, including
on error paths.

## Allocation and interoperability

`alloc(n)` allocates host storage for `n` B cells; `free(p)` releases it.
Negative sizes and sizes whose byte count would overflow are rejected before
allocation. A zero-size request returns a freeable address backed by one host
cell; it does not promise any usable elements. Do not use a pointer after
freeing it. The translated 16-bit address pool is finite. Invalid sizes and
allocation failures terminate the program with a diagnostic rather than
raising a recoverable B exception.

`callf` is a host compatibility bridge, not an emulator for a Honeywell
Fortran or GMAP calling convention. It resolves selected shims and dynamic
symbols using the host ABI. `B_CALLF_LIB` selects an optional shared library;
any library loaded this way executes native code in the program's process.
See [`lib/libb.c`](../lib/libb.c) for dispatch, argument conversion, and
supported built-in shims before defining an external wrapper. No arbitrary
foreign ABI or floating-point argument convention is promised. Arguments are
converted from B addresses to host pointers, not passed as scalar numbers.
An external wrapper must match that pointer-based interface.

## Replacement and error handling

Source-defined and default library functions have writable cells. Replacement
changes later calls through the cell, not values saved before the assignment.
The callback rules above distinguish replaceable B-level calls from private
runtime helpers.

Return conventions are per function, not a universal zero/success rule.
In particular, printing and string helpers should not be used as reliable
I/O error reporting. See the [conformance notes](HISTORICAL_CONFORMANCE.md)
for remaining differences and the [testing guide](../docs/testing.md) for
checks that distinguish host behavior from real-kernel behavior.
