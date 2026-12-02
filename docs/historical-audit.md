# Historical audit

This audit started from the compiler layout merged in PR #2. The findings
below distinguish the January 1972 PDP-11 B grammar from host compatibility
extensions and from operating-system behavior.

## Findings

| Area | Evidence and correction |
| --- | --- |
| External definitions | Thompson §2 and §§7.1–7.2 describe constants and names as initializers and a constant as the optional vector extent. Strict host and B-bootstrap parsers enforce those forms. The PDP-11 seed and B frontend now reject a comma without a following initializer. Negative literal initializers remain supported because existing historical-style sources use them. |
| Statements and expressions | Thompson §2 and §5.4 specify a switch rvalue followed by a statement. The host and bootstrap parsers now accept a selector such as `(1)+1`. Strict mode rejects standalone comma expressions and top-level `extrn` declarations. The bootstrap also distinguishes a conditional argument from the following argument separator. |
| Malformed source | Compatibility hexadecimal constants require a digit after the prefix. Host and bootstrap parsers diagnose excessive recursion and expression nesting. The 512-depth guards are implementation limits; they are not specified by the historical manual. |
| Runtime | Host argument indexing checks the full word before indexing. Host and native Linux file operations reject invalid descriptors and counts before narrowing or accessing buffers. Zero-count I/O remains valid with a null buffer. The host redirection extension preserves full pathnames and closes retired nonstandard descriptors. |
| Assembly snapshots | A manifest with missing assembly entries could pass the old check. The verifier now requires all expected files, matching source hashes and generation flags. It can also reproduce the recorded assembly with the matching compiler. |
| Build support | Removed an obsolete parser extraction script (Python stored as a C file, with a missing input) and an unused emitter backup. The native arithmetic fixture now spells the minimum signed word as a single constant, preserving the full range of values checked under strict B. |
| Constant folding | Thompson §4.5 specifies logical shifts, including a count equal to the word width. The host and B-written C-output compilers now fold shifts in compatibility-mode case expressions using the same word operations as their runtime. Conditional constants retain selected-branch evaluation (§4.10). Strict B72 case labels remain literals; masked larger and negative counts are BCC extensions. |
| Bootstrap expressions | Thompson §§3–4 distinguish lvalues and rvalues. The B-written C-output frontend now diagnoses assignments, address expressions and increments that require an lvalue but have an rvalue operand, before emitting C. Compatibility backslash escapes follow the host lexer; strict B star escapes are unchanged. |
| Host buffer translation | The 16-bit address map is not contiguous host storage. File I/O, status, time, terminal operations and counted `execv` vectors check the mapped word range before accessing it. Status, time, terminal and argument-vector accesses use translated B indices. Host redirection checks the descriptor limit before creating or truncating a file. These are host adapter checks, not a claim about the V1 kernel's invalid-address behavior. |
| PDP-11 executable conversion | The November 1971 [as(I)](../historical-docs/unix-v1-docs/unix-commands-p1.md) and [a.out(V)](../historical-docs/unix-v1-docs/unix-file-formats.md) require resolved external references for an executable. The pinned restoration's later assembler can emit I/II with external relocation bit 010 still set. Both V2-to-V1 converters now require the relocation records and reject unresolved externals before installing a stripped executable. |
| Intermediate records | The C seed and both B readers reject embedded NUL bytes rather than parsing a truncated ASCII record. The native Linux control-flow pass rejects a return record without a value; the frontend emits a zero value for a bare source return. These are internal record-format checks. |

Primary references are in [the archive](../historical-docs/README.md). The
[Thompson transcription](https://cm-bell-labs.github.io/who/dmr/kbman.html)
provides section numbers alongside the scanned original. The Unix V1
system-call transcriptions are in [unix-v1-docs](../historical-docs/unix-v1-docs/).
The PDP-11 review also consulted the 1970 DEC handbook's addressing and
instruction tables and the KE11-A manual DEC-11-HKEA-D, §§1.1 and 2.1.
The native arithmetic peripheral is memory-mapped; it must not be replaced
with the later PDP-11 EIS instruction set.

### Apostrophes in packed characters

In Thompson §2, `*'` represents an apostrophe and `**` represents a star.
Section 4.1 permits two characters in one constant. Thus `'*'x'` packs
an apostrophe and the letter x into octal 023570. The strict host and
bootstrap scanners now consume the escaped apostrophe in either position.
Their compatibility dialect still accepts the single-star spelling `'*'`.

### Parenthesized lvalues

Thompson §4.1.6 gives parentheses the job of changing expression binding.
The [reconstructed parser](https://github.com/aap/b/blob/8779d9e8684d1daaa47c6fab1705194d732863bb/unix1_bdir/bc.B)
also consumes a closing parenthesis without emitting an operation. The PDP-11
seed and the B-written frontend used to load a word there, so they rejected
`((x))=7` and `&(x)`. Both parsers now carry the address through the group
until its consumer needs a value. Grouping an assignment, arithmetic result,
or conditional still produces a value.

### Computed addresses and sparse files

Thompson §§3 and 4.1.7 define the address of an indirection as its operand
and a subscript as an indirection through the sum of two words. Forming
either address requires no memory read. Both C-output frontends now keep
the B address intact. The shared host header scales indices in byte-pointer
mode. The address fixture uses a post-increment to check that the operand
is evaluated once, and forms an address outside allocated storage.

The November 1971 [filesystem(V)](../historical-docs/unix-v1-docs/unix-file-formats.md)
assigns each pointer slot a logical position. A zero slot represents a
hole. The RF image checker visits just the slots covered by the file size
and diagnoses a small file that would need more than eight direct blocks.
The check uses the inode count recorded by the pinned restoration's
`tools/mkfs.c`, which writes inodes 1 through `icount - 1`.

The 16-bit host byte-pointer extension aligns each word on an even B byte
address. Character operations resolve the containing cell after adding the
byte offset. A read or write can span two cells starting at an odd byte.
The historical PDP-11 B dialect continues to use word addresses.

The host runtime retains the original allocations for both argument
interfaces. A program may replace the public vector or free one of its
strings in another translation unit. Shutdown and repeated initialization
release the remaining storage. The historical vector contains NUL-terminated
Unix argument strings. The compatibility accessor returns a separate copy
with the B end marker.

### Assembler shift counts

The November 1971 `as(I)` entry defines logical right shift. Section 2.2.4 of
the KE11-A manual specifies a signed six-bit shift count. The pinned assembler
running inside Unix V1 honors both rules. For example, `3\<177777` gives one,
and `1\<40` gives zero (octal constants). The B image writer used to return
zero for every count outside 0–15. It now masks the count and handles both
directions. The application emulator retains the original word at a count of
octal 40. A separate test checks the B writer against the hardware rule.
The 280-expression comparison used the same assembler inputs under apout and
inside Unix V1. The two runs differed in 12 output words at that boundary.

### Assembler labels and symbol assignments

The pinned assembler accepts `alias=next` before the label `next:`. It also
lets a symbol take a different relocatable value between uses. BCC applied
the phase check for colon labels to both forms and rejected these sources.
The image writer now updates assignments on each pass and checks that a colon
label keeps its first-pass address. At origin `040014`, the instruction
`mov $alias,r0` followed by `next:0` produces octal words `012700 040020
000000` when the assignment precedes the instruction. The reference fixture
also checks relocation when the same symbol is assigned a second time.
[Unix V1 as(I)](../historical-docs/unix-v1-docs/unix-commands-p1.md#asi).

A separate comparison crossed 107 source operands with the same 107
destination operands for `mov`. All 11,449 instruction encodings, including
the extension words for indexed and PC-relative operands, matched the pinned
assembler in the 16-bit, 32-bit and host-word builds. The same comparison
covered all 256 encodable displacements for 19 branch mnemonics and aliases
(4,864 cases). These comparisons cover the fixed-origin writer.

The B assembler also writes text-only relocatable objects in the restored
assembler's `0407` format. Its byte comparison covers the symbol directory,
external references with addends, PC-relative operands, local labels and
padding across a write-buffer boundary. The encoding follows pass 2 of
the pinned restoration, particularly `outw` in
[`as22.s`](../pdp-11/unix-v1/src/cmd/as22.s) and symbol emission in
[`as21.s`](../pdp-11/unix-v1/src/cmd/as21.s). Separate data and BSS,
common declarations, and the packed `0405` relocation described in the
[November 1971 file-format manual](../historical-docs/unix-v1-docs/unix-file-formats.md#aout-v)
remain open for B-written assembly.

### Returning without a value

Thompson §5.6 reserves the value-returning form for `return(expression)`.
The [reconstructed compiler](https://github.com/aap/b/blob/8779d9e8684d1daaa47c6fab1705194d732863bb/unix1_bdir/bc.B)
emits the same return instruction at the end of a function as it does for
`return;`. Its [no-value return](https://github.com/aap/b/blob/8779d9e8684d1daaa47c6fab1705194d732863bb/unix1_bdir/bilib/n11.s)
restores the caller without pushing a result. The strict C-output and native
Linux compilers use zero for a fall-through return. The PDP-11 seed may
leave the last register value in place. The final statement still executes. The C host compatibility
dialect can return the final expression's value.

The unmodified §9.2 example ends with a call that prints two packed newlines.
Before this change the strict host executable exited 10. All three bootstrap
stages and the native Linux executable exited zero. Their 4,802 output bytes
matched decimal conversion of the finite factorial sum, including the spaces
and all three trailing newlines. The PDP-11 seed also compiled and ran the
full example inside Unix V1 and produced the same bytes. The manual specifies
the output and leaves
the return value unspecified.

### Generated expressions

The differential corpus uses the same B source for each compiler. An
independent Python evaluator applies the selected word width after each
operation. The programs report each result’s sign, zero status and low four
hexadecimal digits. Division and remainder use positive operands, and shift
counts stay within 0–15. These choices follow the defined cases in Thompson
§§4.3–4.5. The 90 results cover 15 expression trees on six input pairs.
Run the restored-kernel comparison with
`python3 tests/test_expression_differential.py --backend unix-v1`.

## Reproducing the checks

See [testing.md](testing.md) for the full build matrix. The new parser tests
include deterministic malformed-source mutations and deliberately excessive
nesting. The runtime tests check observable results, including unchanged
buffers, file offsets, and file contents after rejected operations.

The assembly snapshots in this change were generated with GCC 13.3.0 on
Ubuntu 24.04. This replaces the previous generation compiler and accounts
for substantial changes to the generated files. Use the exact compiler
version recorded in the manifest to run:

```sh
python3 bccasm/regenerate.py --check
python3 bccasm/regenerate.py --verify --cc gcc
```

The second command regenerates into a temporary directory and compares the
bytes; it does not overwrite the checked-in snapshots.

The native Linux rebuild was checked for byte-for-byte equality across
three stages, followed by a rebuild from the final native driver. The
PDP-11 review built the pinned restoration on a Linux filesystem, booted
Unix V1 under SIMH, rebuilt all four compiler binaries and the library
assembly, and checked the results against the disk image. Both new
initializer rejection cases also ran under Unix V1.

The executable conversion regression additionally booted the pinned restored
Unix V1 kernel under SIMH, rejected a source without `main` with an unresolved
relocation diagnostic and no `a.out`, and compiled and executed the hello-world
fixture. The four rebuilt compiler binaries fit their configured guest memory
reserves. The host shift regression compares the runtime expression against
the expected value and the folded switch label for 16-bit, 32-bit and host
word models, in both single- and multiple-file builds.

### Installing Unix V1 disk images

The restored build's `install` target copies both disk images to the emulator
directory. BCC used to call it before checking the RF disk for files in the
kernel or swap area. An invalid candidate could replace a working disk pair
even though the rebuild reported failure. The rebuild now reserves and checks
the candidate before installation. A regression also checks that staging
fails if the freshly generated `libb.s` is missing.

### Utility examples

The example tests build all sixteen PDP-11 programs and run them with
real arguments, including an empty string and a byte of value four.
The compatibility host build previously truncated the first operand to
`copy from to`. The strict seed rejected an undeclared reference to its
buffer. Copy and comparison now use the operands after the program name.
Inside Unix V1, copying 260 bytes over a longer destination preserved
the source, truncated the destination to the correct length, and produced
two identical files. The test reads both files back from the RK disk.
The comparator also checks read errors and byte differences across a block
boundary. The expected output files for Fibonacci and the other examples
are checked as bytes.

### When a call reads the function cell

Thompson §4.1.8 describes evaluating the arguments before evaluating the
function designator. A call in the surviving s2 tape's `bin/echo` reads the
function cell first. Its 1,054 bytes match `pdp-11/unix-v1/fs/root/bin/echo`
with SHA-256 `e004250ea2d2a4405a80eff05fd18c80049e796ac98b68f12e40eb444a361f28`.
The tape listing records January 17 at 17:56. The archivist favors a 1972
epoch and explains the dating uncertainty. [Tape inventory](https://www.tuhs.org/Archive/Distributions/Research/1972_stuff/Readme)
and [s2 archive](https://www.tuhs.org/Archive/Distributions/Research/1972_stuff/s2-bits.tar.gz).

At file offset `0x36` (guest address `040066`), `echo` dispatches to `041656`
with the address of cell `040446`. The instruction at `041660`,
`mov *(r3)+,(r5)+`, pushes that cell's value. The thread then marks the
call frame and constructs its arguments. At `041550` the call routine
restores the stack pointer and takes the saved value with `mov -(r5),r3`.
The nine instruction words of the call routine also occur in the original
`usr/lib/bilib.a` member `n123.o`. [Reconstructed assembly](https://github.com/aap/b/blob/8779d9e8684d1daaa47c6fab1705194d732863bb/unix1_bdir/bilib/n123.s)
and [the reconstruction author's account](https://www.tuhs.org/pipermail/tuhs/2023-July/028602.html).

BCC follows the observed call convention. The function-cell regression
reassigns the callee while evaluating an argument and checks which version
ran. It covers a named cell and a function returned by another call.
The tape evidence establishes the sequence in this executable. No original
compiler source in the s2 archive establishes how it compiled every possible
function designator.

### Unix V1 file offsets

The November 1971 manual limits `seek` to 16 address bits. In the restored
kernel, `sysseek` adds the displacement to the selected base with a PDP-11
word instruction. With a three-byte file, seeking one byte forward from
65,535 returned to the first byte. Seeking one byte back from zero and four
bytes back from the end both succeeded and left the next read at EOF. The
same program on Linux with `--word=16` and under the pinned apout used host
file offsets. It read EOF beyond 65,535 and rejected the two negative
positions. The host word-width option changes B arithmetic and storage.
The kernel fixture exercises the restored file-position arithmetic.
[Unix V1 seek(II)](../historical-docs/unix-v1-docs/unix-sys-calls-p2.md#sys-seek-ii).

### Dates in the surviving B library

The November 1971 `ctime(III)` page warns that the assembly routine can print
December 32 for January 1. The s2 tape's **B** routine handles the first
year change and February 29, 1972. It prints December 32 on January 1, 1973.
Its conversion also loses low tick bits. At 60 ticks it printed
`Jan  1 00:00:00`, and at 119 ticks it printed `Jan  1 00:00:01`.
The terminating byte in both records was zero.
[First-edition library manual](../historical-docs/unix-v1-docs/unix-library-routines.pdf)
and [s2 tape](https://www.tuhs.org/Archive/Distributions/Research/1972_stuff/s2-bits.tar.gz).

The restored Unix V1 assembler and linker built a test entry against
`/usr/lib/libb.a`. Its 868-byte `ctime.o` member has SHA-256
`4fe5cb974101f08886d3497ed7fa439ab5699fa64227a61af4a1a06cb181e0c9`.
The test follows both B entry cells, runs the linked 0407 executable under
the restoration's 0407 loader patch, and reads 19 date records from the RK
disk. It also compiles a BCC program for the same inputs. BCC retains whole
seconds and calendar dates across the unsigned 32-bit tick range. This
implements §8's time conversion and preserves the existing date interface.
[Thompson §8](https://cm-bell-labs.github.io/who/dmr/kbman.html).

### Compiler pass output limits

The restored Unix V1 kernel uses a 16-bit file offset. When the
frontend produces more than 65,535 bytes, write can still return
success as the file offset wraps and later bytes overwrite the
beginning of the stream. That happened on the linker source group.
The frontend reported completion and the resolver read an internal
label from the corrupted stream.

The C and B PDP-11 passes now count their output and diagnose a file
that would exceed the limit before writing past it. They close the
stream before reporting the error so a diagnostic cannot be appended
to compiler output if standard error is unavailable. Host seed runs
through the application emulator can select wider output with `-w`.
The linker build still needs to fit the limit or use separate streams.
[Guest build issue](https://github.com/frankischilling/bcc/issues/64).

### Native driver output on failure

The pinned C library wrappers for `link`, `unlink`, and `chmod` convert the
syscall carry bit into an integer result of one. The native B wrappers use
negative error results. The C driver now checks for nonzero results when
saving and installing `a.out`. It keeps the prior inode linked while the
assembler writes its fixed filename, and restores it after a failed build.
The guest check reads both outputs and reserved scratch files from the RK
disk after shutdown. It also runs the replacement executable.
[Unix V1 link(II)](../historical-docs/unix-v1-docs/unix-sys-calls.md#sys-link-ii).

### Terminal mode and echo

The Unix V1 kernel takes two DC-11 register words and one line-mode word.
A zero register argument to `stty` leaves that register alone. In a restored
guest on the simulated DC-11, setting octal 010 in raw mode made the kernel
echo an input character. Clearing 010 suppressed the echo. The program read
both characters and restored the original mode. This agrees with the output
queue branch in kernel page `e09-02`. The November 1971 manual describes
010 as disabling echo. The Linux wrappers expose three POSIX flag fields,
and pseudoterminals lack the physical DC-11 registers. The host mapping is
tracked in [issue 30](https://github.com/frankischilling/bcc/issues/30).
[Unix V1 stty(II)](../historical-docs/unix-v1-docs/unix-sys-calls-p2.md#sys-stty-ii).

### Unix V1 archive framing

The B reader checks the 177555 magic word and reads each 16-byte member
header and its payload. It handles the unsigned size on 16-bit targets and
reports truncation while reading or skipping a member. The reader exposes
the raw header so a linker can consume its metadata. A member name ends at
the first NUL or after eight bytes. [Unix V1 archive(V)](../historical-docs/unix-v1-docs/unix-file-formats.md#archive-v).

The pinned `ar` seeks one byte forward after writing an odd-sized member.
The pad exists when another header follows. A final 23-byte member produced
a 41-byte archive with no pad on the RK disk. A second archive ended its
short member name with the bytes `pre\0efgh` because the writer reused the
header from `abcdefgh`. The reader accepts both forms. The restored
`ar t` printed `pre`. [Pinned archive source](https://github.com/jserv/unix-v1/blob/7bce7b1e3f8cc08582ffcfd01d4e25273dc6646a/src/cmd/ar.s).

The archive reader supplies the members to the B selector. The
restored linker advances to the next input at the end of an archive, so a
member appearing before the member that references it can require listing
the archive a second time. The November 1971 `ld(I)` page describes repeated
searches. [Linker comparison](https://github.com/frankischilling/bcc/issues/41).

### PDP-11 object sections

The November 1971 `0405` header includes its own 12 bytes in the text size.
The on-disk symbol table precedes the packed relocation stream. The
restoration's `0407` assembler writes a 16-byte header, separate text and
data sections, a relocation word for each word of text and data, and the
symbol table last. A nonzero final header word suppresses relocation.
The B reader returns the original header and each section in file order.
The archive reader limits its input to one member, so a bad object length
cannot consume the next member.
[First Edition a.out(V)](../historical-docs/unix-v1-docs/unix-file-formats.md#aout-v).
[Pinned assembler pass 2](https://github.com/jserv/unix-v1/blob/7bce7b1e3f8cc08582ffcfd01d4e25273dc6646a/src/cmd/as21.s).

The surviving s2 tape has three `0405` commands with packed relocation.
Their streams fit the instruction and data words after the header. In
`chown`, 74 relocation bytes have room for 296 two-bit entries, while
the 596-byte text size counts 298 words including the header. A future
relocation decoder needs to account for the header in its word count.
The reader checks section lengths and boundaries.
[Original s2 tape](https://www.tuhs.org/Archive/Distributions/Research/1972_stuff/s2-bits.tar.gz).

The B decoder reads the packed `0405` stream from the high bit of each
little-endian word. It accepts the local and external tags in the manual
and checks that the final word is padded with zeros. The tape binaries
exercise local relocation. The external tags and addends are tested
with records constructed from the manual.

For `0407` the decoder keeps the low relocation tag and extracts the
12-bit index for an external reference. It checks that the index fits the
object's symbol table. The restored library archives exercise the
`0407` encoding. Symbols retain all eight name bytes and the original type and value.
The relocation helper checks `0405` symbol offsets for alignment to a
12-byte entry and verifies the index against the table size. It applies
relocations to individual words once the caller supplies placement and
resolved target addresses.

A restored assembler and linker fixture checks `0407` absolute and
PC-relative references with addends. The assembler includes the
original word position in an external PC-relative addend. The word
helper removes the assembler origin and the source section's movement
when applying that addend. The `0405` external cases use the positions
and addends specified in the November 1971 manual.
[Pinned linker](https://github.com/jserv/unix-v1/blob/7bce7b1e3f8cc08582ffcfd01d4e25273dc6646a/src/cmd/ld1.s).

### Global symbols and common storage

The restored `0407` linker accepts repeated identical absolute definitions
and diagnoses conflicting definitions. A strong definition supersedes a
common declaration. The installed linker uses the later size for two
common declarations of the same name. A later undefined declaration
with value zero can clear the size. The linker assembled from the pinned
`ld1.s`, `ld2.s` and `ldx.s` kept the larger sizes in both input orders.
In the same two orders its BSS was 18 bytes. The installed linker used
12 and 14 bytes respectively.

The B directory follows the installed linker for `0407`. It allocates
common storage at the start of BSS in directory order, rounding each
size to a word. The `0405` path follows the November 1971 manual and
treats the value of an undefined external as unspecified. It does not
treat that value as a common size.

A common declaration in a skipped `0407` archive member can still
change an existing unresolved symbol. The directory exposes that
update separately from deciding whether to load a member. A common
declaration alone does not select a member.
[Linker comparison](https://github.com/frankischilling/bcc/issues/41).

### Archive member selection

The selector makes one forward pass for restored `0407` archives. For
November 1971 `0405` archives it starts another pass after finding new
members, as described by the manual. It records member ordinals in load
order, so repeated archive names do not identify or suppress a member.
The restored linker rejects an archive containing only its magic word.
Skipped members can update existing unresolved names under the restored
`0407` rule. They cannot introduce new names into the directory.

The directory used during selection carries the member symbol values
before placement. A later linker pass must build the final symbol
directory with relocated values before comparing duplicate definitions or
writing the object. The existing assembler remains in the compile path.

The compact selector passed 14 execution cases under restored Unix V1
using a 15,726-byte image from the application-emulated seed. Assembly
inside the restored system still reports phase and branch errors on
this source group. [Assembler discrepancy](https://github.com/frankischilling/bcc/issues/55).

### Unix V1 assembler temporary-file limit

The restored assembler's pass-one token stream can outgrow a Unix V1
file even when its source fits. A 64,520-byte comment-heavy source
assembled correctly. Expression-heavy sources as small as 21,776 bytes
produced incomplete text with the usual I and II transcript. A separate
kernel probe wrote 129 blocks of 512 bytes. The resulting file was
65,024 bytes long and its first block held the data from the 129th
write. The kernel increments and stores the file offset in one word.

The C driver supplies two final marker words to the assembler and
checks them before installing the stripped V1 image. The marker is
removed from the executable. A symbol table at the expected file
offset can leave a hole where text was never written. The marker
checks that the end of text was emitted even when the file looks
complete by length. The historical assembler and kernel limits still
apply. [Assembler investigation](https://github.com/frankischilling/bcc/issues/55).

### Linked section placement

The layout pass follows the November 1971 manual for `0405`. It places
text after the 12-byte header, inserts zero-filled space between modules
where an input declares uninitialized storage, and records the final
module's uninitialized storage in the output header. The restored
`0407` linker combines initialized text and data into separate regions,
then places common storage ahead of ordinary BSS. The layout pass uses
those same coordinates. It rejects sums that exceed the 16-bit format
before returning sizes and offsets to the caller.

The restored B compiler built the placement test inside Unix V1 and its
output matched all 43 expected records.

### Stripped executables

The writer emits the six-word `0405` header with zero symbol and
relocation sizes. For `0407`, it emits the restored linker's eight-word
header with the relocation-suppression word set to one. It checks the
initialized byte count and the file size before writing. The caller
supplies the relocated image and owns the output file.

The restored B compiler built the writer inside Unix V1. It produced
a 32-byte `0407` program that printed `OK` and matched the installed
linker's `ld -s` output byte for byte.

### Relocating selected objects

The relocation pass reads initialized bytes and relocation records
from independent cursors over the same object. It reuses the symbol
reader to map object symbol ordinals to the final global directory.
It handles packed `0405` records and separate `0407` text and data
records, and rejects invalid references and unresolved symbols.

The multi-object harness links plain object inputs through layout,
symbol binding, relocation, and executable output. Its fixtures include
the restored linker's common storage and external references, and
packed records derived from the November 1971 manual. The combined
native test code exceeded the PDP-11/20's load space. The same B
source ran through the B bytecode engine inside restored Unix V1 and
produced both executable formats. A linked `0407` program printed
`OK` with its message resolved from a separate data object.

The linker driver keeps the common sizes it found during archive
selection. A second pass enters adjusted definitions and checks
duplicates after placement. The driver writes its stripped executable
to standard output. In restored Unix V1 it reproduced four archive
fixtures, including the documented `0405` rescan, the restored `0407`
forward search, and common declarations from skipped members. A
program linked with a data archive member printed `OK`.

The first driver source group exhausted the C frontend's stack in
the guest. The same group produced 68,723 bytes of raw records under
application emulation, beyond the restored filesystem's file limit.
Sharing the archive and object readers, symbol handling, and input
validation brings the raw stream to 65,376 bytes. The C frontend
and resolver on restored Unix V1 produced byte-for-byte matches for
the raw and resolved streams. The four link fixtures ran from a
staged bytecode image. Guest production of the bytecode still needs
verification. The native C code generator produces 176,825 bytes of
assembly on the host, so the single-file native path still exceeds
the guest file limit.
[Guest build issue](https://github.com/frankischilling/bcc/issues/64).

## Outstanding questions

Compatibility case expressions are not part of the B72 grammar. The C-output
bootstrap retains its existing acceptance of arbitrary expressions in an
unselected conditional branch; the host folder requires syntactically constant
operands even when not evaluated. The shared arithmetic and selected-branch
behavior is tested, but the compatibility-only acceptance rules still differ.

In the pinned apout V2 syscall observer, Linux child PIDs can truncate to
negative 16-bit values. A fresh Linux PID namespace and the restored V1
kernel both pass the fork fixture. The narrowed C-output runtimes expose
the wide Linux PID instead. A host-side translation must keep distinct
live children identifiable across fork, wait and exec. These behaviors
and the process-ID probes are tracked in [issue 19](https://github.com/frankischilling/bcc/issues/19).

The host adapter can validate the translated 16-bit map, but it cannot infer
allocation bounds for arbitrary raw native host addresses. Packed strings and
other runtime routines still need a separate invalid-address review.

Passing the tests establishes the cases exercised by the tests. It does
not establish that every source path has been audited, that arbitrary
malformed input is safe, or that the modern runtimes reproduce every Unix
V1 detail. Further work includes broader differential tests of arithmetic
and storage boundaries, full source-level review of the remaining code
generators and runtime functions, and independent examination of the
assembler, linker, loader and executable records. The full B-only goal
still requires verification of the remaining seed dependencies.
