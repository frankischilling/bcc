# B-written bootstrap compiler

`src/bbc.b` is a compiler written in B. The host `bcc` builds stage 1;
stage 1 builds stage 2; stage 2 builds stage 3.

```sh
make
make -C bcc-b test
```

The tests run expression and lexical conformance cases through all three
stages, execute accepted programs, reject selected invalid syntax, and
compare the C emitted by all three stages. The stage 2 and stage 3
executables must also match byte for byte under the same GCC toolchain.
The bootstrap compiler currently targets the host C runtime and does not
replace the separate native PDP-11 compiler. See the
[B-native bootstrap goals](../wiki/BOOTSTRAP.md) for the remaining dependencies
and the checks needed for a self-contained rebuild.

A separate [native tool test](../native-b/README.md#native-tool-fixed-point) builds
five B-maintained components, including a command driver, as Linux x86-64 executables and checks two further
byte-identical rebuilds without the seed C toolchain. It is not the C-output
`bbc` above, an installed compiler replacement, or a completed PDP-11 rebuild.

When invoked by its build-tree path, `bbc` finds the runtime relative to
that path. If you move the executable or launch it through `PATH`, supply
the runtime directory explicitly:

```sh
/path/to/bbc --libdir /path/to/bcc/lib program.b -o program
```

The driver keeps operating system paths and arguments as NUL-terminated
byte strings. Spaces, apostrophes, and byte 004 survive the transfer to GCC.
Each `-X` forwards one argument directly to GCC.

`-S` prints generated C. `--emit-c` writes `input.b.c` beside each `.b` input
without compiling. Inputs with other suffixes get a private temporary C file
whose path is printed on standard error. A normal build uses private temporary
C files for all inputs and removes them after GCC returns. `--keep-c` prints
their paths and leaves them in place. GCC records stable unit names in the
executable even though the temporary names change on each run.
The driver rejects a named output that refers to an input or overlaps
another generated C path before writing any output. Both compiler passes use
the same source bytes, so one input can come from a stream such as `/dev/stdin`.

Strict mode rejects names longer than eight characters. Compatibility mode
keeps long names. `--strict --pedantic` selects the
bootstrap compiler's stricter syntax checks. Token and AST dumps are not implemented here.

Strict definitions follow the January 1972 grammar: external initializers
are literals or names, vector extents are single numeric or character
constants, and `extrn` appears in statements. Negative literal initializers
remain supported. Braced initializers and comma expressions are compatibility
extensions. Argument and unbraced initializer lists reject trailing commas.
Hexadecimal literals in compatibility mode require at least one digit.

Strict external declarations are checked per function and must precede use.
Top-level definitions no longer bypass `extrn`, and declarations cannot turn
a parameter, automatic variable, or label into an external. The compiler
checks a limit of 2,048 external names per function. Bare calls retain the
existing implicit-external compatibility rule.

Strict declaration prefixes bind to the following statement. Automatic cells
are emitted at function entry, with vector pointer initialization left at each
declaration. This preserves function-wide storage through nested blocks and
allows declarations in unbraced bodies. Compatibility mode retains C-style
block declarations.

Decimal and octal literals wrap to the host word width. The minimum signed
word is emitted as a valid C expression rather than negating an unrepresentable
positive magnitude. Tests include that boundary in local expressions, global
initializers, and vectors through the B stages. This is the host storage model,
not a claim that historical machines used 64-bit words. Switch selectors and
case constants also retain the full B word width instead of narrowing to C `int`.
Strict switches emit comparisons and labels, so repeated case constants do not
inherit C's duplicate-case rejection. Comparisons follow source order; B72 does
not require that order. Case and label prefixes stay attached to their following
statement, including unbraced conditional and loop bodies. Compatibility mode
keeps C-style switch syntax and its case restrictions.

Character constants must contain at least one character. Strict mode allows
one or two; compatibility mode allows up to four. Unfinished constants fail
compilation rather than producing a partial value. Failed source reads are
reported separately from end of file; an unreadable input must not become an
empty or truncated translation unit. Generated-output writes and file closes
are checked too. Diagnostics go to standard error, even when standard output
or the generated C file cannot be written.

External vectors allocate the larger of the declared size and initializer
count. The tests compile size assertions as well as running programs, so
extra allocation and truncated initializer lists cannot pass unnoticed.
The C backends reserve a backing word for an empty vector, but it has no
usable elements.

The predefined `argv` vector and the `argv(i)` compatibility call use their
respective count-prefixed and zero-based layouts. External name initializers
refer to addresses, not the current contents of those variables. Tests cover
both scalar and vector initializers, including the predefined argument cell.

The compiler scans the project's definitions before lowering each input.
C-keyword names are kept distinct from ordinary B names. Its statement
parser handles function bodies during that scan too, including
unbraced and labeled bodies. External data is stored as cell arrays, so a
simple definition with several initializers is accessible through `&name`.

Checked limits are 1,024 functions and 2,048 external data names per project,
256 input files, and 256 extra compiler options. Exceeding them produces a
diagnostic before a table write. The tests exercise each limit's rejection.
Recursive parsing and individual expression operator chains also have a
512-level guard so deeply nested input fails with a diagnostic rather than
exhausting the stack or emitting excessively nested C expressions.

## Remaining differences

Computed branches use writable function-local label cells, including forward
references. Their contents persist across invocations. Source-defined functions, external data, parameters, and automatic names
use private C names to avoid collisions with host library declarations. Strict mode uses word-addressed pointers; compatibility mode keeps
byte-addressed pointers. Storage is still host-sized rather than the host
compiler's translated 16-bit model. Source-function cells are writable and
preserve saved callable values, including across input files. Runtime-owned
library functions use the same writable-cell interface. Compatibility
block-scope resolution still needs work.
These limits are separate from the generated-C fixed-point check.


## Host-native backend work

The [native B tools](../native-b/README.md) form a separate compiler pipeline
for Linux x86-64, with a B-written ELF image writer and code constructor.
They can rebuild a supported subset of B programs after seeding. The
compiler in this directory still emits C.
