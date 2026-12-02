# PDP-11 assembler and native image writer

This B-written tool reads the assembly emitted by the native B backend and
writes a fixed-origin Unix V1 executable. It writes the six-word `0405`
header itself; constructing the output does not call an external assembler,
linker, or image converter. The tool is experimental and does not replace
the installed compiler's assembler step.

Build a host comparison executable from the repository root:

```sh
python3 pdp-11/bcc-pdp/bootstrap/tools/build_passes.py image /tmp/bimage \
  --host-bcc ./bcc --word 16
/tmp/bimage program bmain.s brt.s program.s
```

The input files must already contain the selected startup code, primitive
runtime, any required B library assembly, and generated program assembly.
Runtime selection and compiler-driver replacement are separate work. The
host comparison build still uses the host C toolchain. Omitting `--host-bcc`
builds a paged instruction image using the native C seed and Python encoder.

## Accepted input

The writer supports the PDP-11 instructions and addressing modes used by
BCC, labels and forward references, repeated single-digit local labels,
absolute and text-relative expressions, `.text`, `.globl`, `.byte`, `.even`,
angle-quoted byte strings, and forward location-counter padding. Names use
seven significant characters and ignore case. Expressions follow the early
assembler's left-to-right evaluation, with square brackets for grouping.
The assembler masks logical shift counts to six bits. Bit 5 reverses the
direction. Shifting a zero-extended word by 16 or more places yields zero
in the low word. The native runtime's `ac` and `mq` names refer to the KE11 hardware registers.

The fixed executable origin is octal `40014`. Signed division uses the B
execution model. Its behavior on every historical assembler arithmetic edge
case remains unverified.

## Relocatable objects

Pass `-r` before the output path to write a text-only `0407` object.

```sh
/tmp/bimage -r main.o main.s
/tmp/bimage -r print.o print.s
```

The object uses the restored assembler's octal `40000` origin. It carries
one relocation word per text word and a table of symbols in source order.
Use `.globl` to export a definition or retain a reference for the linker.
Branches must target the current text section. The object is created without
execute permission. Separate data and BSS sections, common declarations
and the November 1971 manual's packed `0405` relocation format remain
open. Conditional assembly and arbitrary syscall name tables are outside
the accepted assembly dialect.

`test_image.py --vm` compares the full object with the restored assembler
under both execution models. `test_image_v1.py --object` checks the exact
bytes, completion marker and file mode on a restored Unix V1 disk image.

## Limits and failure behavior

The complete output file, including its header and any relocation and symbol
tables, cannot exceed 16 KB.
There are 1,024 symbol slots, including predefined names and local-label
instances. Expression nesting is bounded to 16 active atoms. The writer
rejects undeclared references, out-of-range branches, odd-addressed words,
unsupported syntax, output-size overflow, and failed I/O.

The output is opened only after the layout pass. A failure during the output
pass can leave an incomplete file; callers must discard it when the writer
returns failure. Use a new temporary output path and publish it only after a
successful run. Exact input/output filename matches are rejected, but path
aliases and hard links are not detected. The caller owns file isolation.

Fixed executable creation sets execute permission. Host execution models
map permissions differently. The Unix V1 kernel test checks the native
file mode and executes the resulting program.

`test_image.py --engine-vm` also reconstructs the full native execution engine
under both VM builds. This is a slow comparison test with a 30-minute limit
per engine run. The ordinary `--vm` check uses smaller selected programs.

The host comparison includes a dense input that generates a pass-one token
file beyond the restored assembler's 16-bit file limit. The B writer reads
the assembly directly. To run the same stress case under the restored kernel,
use `python3 pdp-11/bcc-pdp/bootstrap/test_image_v1.py --token-limit` after
building the native compiler and Unix V1 tools. It compares the image bytes,
checks the executable permission and runs the generated program.
