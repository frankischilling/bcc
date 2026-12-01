# Host compiler command line

```sh
bcc [options] input.b ... [-o output]
```

Run `bcc` without an input to print its option list. `bccasm` uses this same
interface. The B-written bootstrap and native PDP-11 driver have separate,
smaller interfaces documented in their own directories.

## Output modes

- With no output-mode flag, compile and link an executable.
- `-o PATH` selects the output path.
- `-c` compiles object files without linking. Without `-o`, each object is
  named after its source basename in the working directory, such as `file.o`.
  With `-o`, exactly one input is required. Duplicate default object names
  are rejected.
- `-S` prints generated C for one input.
- `-E` writes generated C for one input.
- `--asm` prints host assembly for one input, using the C backend.
- `--emit-c` names generated C files `input.b.c` and keeps them; normal
  compilation still continues.
- `--keep-c` retains generated C, including temporary-name output.

Output paths that refer to an input file are rejected before writing. Named
outputs must also refer to distinct files, including when two paths reach the
same file through symlinks or hard links. When GCC compiles temporary C files,
the compiler maps their paths to stable unit names so the random names do not
change the generated assembly or object files.

Choose one output mode at a time. Generated host assembly can be assembled
and linked with GCC and `-ldl -lm`. It is not PDP-11 assembly.

## Language and storage

- `--strict` selects the January 1972 PDP-11 syntax checks, including the
  eight-character name limit. Dots in names remain a host compatibility
  extension, not strict B syntax.
- `--pedantic`, used with `--strict`, diagnoses disabled extension syntax.
- `--word=host`, `--word=16`, or `--word=32` selects arithmetic/storage mode.
- `--byteptr` and `--wordptr` explicitly select pointer units.
- `--inline-runtime` embeds the runtime in generated C. Otherwise, generated
  units link to the shared runtime and address state.

Strict mode also selects B72 formatting and 004-only string termination in
the host runtime. Default mode retains the documented compatibility formats
and NUL termination. See [formatted I/O](../wiki/WIKI_IO_FUNCTIONS.md).

Strict mode places B identifiers in a private C namespace, so names such as
`select`, `FILE`, and `errno` do not collide with host declarations. Compile
all separately linked B units with matching dialect, word, and pointer modes;
rebuild older objects after a generated-symbol change. Unknown direct calls
in strict mode refer to B symbols, not arbitrary host C functions. Use the
host compatibility interfaces for C interoperability.

Strict syntax and word size are independent choices. Strict or 16-bit mode
selects word addressing unless a pointer mode was explicitly requested.
The 32-bit mode still has the native-pointer limitation described in the
conformance notes.

## Host toolchain

- `-g` requests debug information.
- `-Wall` / `-Wno-all` enable or disable the main warning group.
- `-Wextra` / `-Wno-extra` enable or disable extra warnings.
- `-Werror` treats warnings as errors.
- `-l LIB` adds a linker library; it can be repeated. Use `-l ncurses` for
  curses programs so the compiler also includes the required headers.
- `-X FLAG` passes one argument to GCC; repeat it for multiple arguments.

```sh
bcc program.b -X -O3 -X -I/path/to/headers -l example -o program
```

## Inspection and diagnostics

- `-v` prints compilation details.
- `--dump-tokens` shows lexical tokens.
- `--dump-ast` shows the parsed syntax tree.
- `--dump-c` shows generated C.
- `--no-line` omits generated `#line` directives.
- `--verbose-errors` selects descriptive errors instead of short codes.

When reporting a failure, include the source, complete command, word and
pointer modes, compiler revision, and whether the shared or inline runtime
was used. Keep generated C with `--keep-c` when the failure occurs in GCC.

### Packed bytes in 32-bit mode

The 32-bit mode wraps arithmetic at 32 bits but retains host-sized storage
cells. `char` and `lchar` use all bytes in those cells. A byte write preserves
its neighboring bytes, including bytes above bit 31; this also matters when
the runtime packs command-line arguments. This is not a fix for the separate
native-pointer arithmetic limitation of that mode.
