/* main.c - main driver and file I/O */

#define _DEFAULT_SOURCE 1
#include "bcc.h"
#include <libgen.h>  /* For dirname() */
#include <limits.h>
#include <sys/stat.h>  /* For stat() */

/* A buffered write failure may surface during close. */
static void close_output(FILE *stream, const char *path) {
    int failed = ferror(stream);
    if (fclose(stream) == EOF) failed = 1;
    if (failed) dief("cannot write '%s'", path);
}

/* Object names come from source names, not temporary C filenames. */
static char *object_name(const char *source) {
    const char *base = strrchr(source, '/');
    base = base ? base + 1 : source;
    const char *dot = strrchr(base, '.');
    size_t length = dot && dot != base ? (size_t)(dot - base) : strlen(base);
    char *result = xmalloc(length + 3);
    memcpy(result, base, length);
    memcpy(result + length, ".o", 3);
    return result;
}

static void protect_input(const char *output, Vec *inputs) {
    struct stat destination, source;
    if (stat(output, &destination) != 0) return;
    for (size_t i = 0; i < inputs->len; ++i) {
        if (stat(inputs->data[i], &source) == 0 &&
            source.st_dev == destination.st_dev && source.st_ino == destination.st_ino)
            dief("output '%s' would overwrite input '%s'", output, (char*)inputs->data[i]);
    }
}

static int stat_parent(const char *path, struct stat *parent) {
    const char *slash = strrchr(path, '/');
    if (!slash) return stat(".", parent);
    size_t length = slash == path ? 1 : (size_t)(slash - path);
    const char *directory = xstrdup_range(path, 0, length);
    return stat(directory, parent);
}

/* Follow the final link even if its destination has yet to be created. */
static const char *output_target(const char *path) {
    char target[PATH_MAX + 1];
    for (unsigned depth = 0; depth < 40; ++depth) {
        ssize_t length = readlink(path, target, sizeof(target));
        if (length < 0 || (size_t)length == sizeof(target)) break;
        target[length] = 0;
        const char *slash = strrchr(path, '/');
        if (target[0] == '/' || !slash) path = sdup(target);
        else path = fmt("%s%s", xstrdup_range(path, 0, (size_t)(slash - path) + 1), target);
    }
    return path;
}

static int same_output(const char *a, const char *b) {
    if (strcmp(a, b) == 0) return 1;

    struct stat left, right;
    int have_left = stat(a, &left) == 0;
    int have_right = stat(b, &right) == 0;
    if (have_left && have_right)
        return left.st_dev == right.st_dev && left.st_ino == right.st_ino;
    if (have_left || have_right) return 0;

    a = output_target(a);
    b = output_target(b);
    if (strcmp(a, b) == 0) return 1;
    const char *a_name = strrchr(a, '/'), *b_name = strrchr(b, '/');
    if (strcmp(a_name ? a_name + 1 : a, b_name ? b_name + 1 : b) != 0) return 0;
    return stat_parent(a, &left) == 0 && stat_parent(b, &right) == 0 &&
           left.st_dev == right.st_dev && left.st_ino == right.st_ino;
}

static void protect_output(const char *path, Vec *outputs) {
    for (size_t i = 0; i < outputs->len; ++i) {
        const char *other = outputs->data[i];
        if (same_output(path, other))
            dief("output '%s' conflicts with output '%s'", path, other);
    }
}

/* Path to libb installation - derived from executable location */
static char g_libb_dir[4096] = {0};

/* Get directory containing the bcc executable */
static void init_libb_path(const char *argv0) {
    /* Try /proc/self/exe first (Linux) */
    char exe_path[4096];
    ssize_t len = readlink("/proc/self/exe", exe_path, sizeof(exe_path) - 1);
    if (len > 0) {
        exe_path[len] = '\0';
        char *dir = dirname(exe_path);
        snprintf(g_libb_dir, sizeof(g_libb_dir), "%s/lib", dir);
        return;
    }

    /* Fall back to argv[0] */
    if (argv0 && argv0[0]) {
        char buf[4096];
        strncpy(buf, argv0, sizeof(buf) - 1);
        buf[sizeof(buf) - 1] = '\0';
        char *dir = dirname(buf);
        snprintf(g_libb_dir, sizeof(g_libb_dir), "%s/lib", dir);
        return;
    }

    /* Default to current directory */
    strcpy(g_libb_dir, "./lib");
}

char *read_file_all(const char *path, size_t *out_len) {
    FILE *f = fopen(path, "rb");
    if (!f) dief("cannot open '%s': %s", path, strerror(errno));
    size_t length = 0, capacity = 8192;
    char *buf = malloc(capacity);
    if (!buf) dief("out of memory");
    for (;;) {
        size_t room = capacity - length - 1;
        size_t count = fread(buf + length, 1, room, f);
        length += count;
        if (count < room) {
            if (!ferror(f)) break;
            if (errno != EINTR) dief("cannot read '%s': %s", path, strerror(errno));
            clearerr(f);
            continue;
        }
        if (capacity > SIZE_MAX / 2) dief("input too large: '%s'", path);
        capacity *= 2;
        char *larger = realloc(buf, capacity);
        if (!larger) dief("out of memory");
        buf = larger;
    }
    if (fclose(f) != 0) dief("cannot close '%s': %s", path, strerror(errno));
    buf[length] = 0;
    if (out_len) *out_len = length;
    return buf;
}

static int vec_contains_string(Vec *v, const char *s) {
    for (size_t i = 0; i < v->len; i++) {
        if (strcmp((const char*)v->data[i], s) == 0) return 1;
    }
    return 0;
}

static Program *parse_input(const char *path, int word_bits, int dump_tokens, int verbose) {
    if (verbose) fprintf(stderr, "Reading %s...\n", path);
    size_t length;
    char *src = read_file_all(path, &length);
    Parser parser = {0};
    parser.word_bits = word_bits;
    parser.L = (Lexer){.src = src, .len = length, .line = 1, .col = 1, .filename = path};
    parser.source = src;
    parser.cur = mk_tok(TK_EOF, 1, 1, path);
    next(&parser);
    Program *program = NULL;
    if (dump_tokens) dump_token_stream(&parser);
    else program = parse_program_ast(&parser);
    tok_free(&parser.cur);
    free(src);
    return program;
}

static void collect_known_symbols(Program *prog) {
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = (Top*)prog->tops.data[i];
        if (t->kind == TOP_FUNC) {
            const char *name = t->as.fn->name;
            if (vec_contains_string(&g_known_variables, name))
                dief("conflicting external definition '%s'", name);
            if (vec_contains_string(&g_known_functions, name))
                dief("duplicate external function '%s'", name);
            vec_push(&g_known_functions, sdup(name));
        } else if (t->kind == TOP_EXTERN_DEF) {
            const char *name = t->as.ext_def->name;
            if (vec_contains_string(&g_known_functions, name))
                dief("conflicting external definition '%s'", name);
            if (vec_contains_string(&g_known_variables, name))
                dief("duplicate external variable '%s'", name);
            vec_push(&g_known_variables, sdup(name));
        }
    }
}

/* Run gcc with multiple C files for linking */
static int run_gcc_multi(Vec *cfiles, const char *out_exe, int compile_only, int debug,
                         int wall, int wextra, int werror, Vec *extra_args, int use_libb,
                         int byteptr, int word_bits, int verbose, int temporary_inputs,
                         size_t first_unit) {
    char *libb_o = NULL;
    char include_flag[sizeof(g_libb_dir) + 3];
    
    if (use_libb && !compile_only) {
        libb_o = compile_libb(g_libb_dir, verbose, byteptr, word_bits);
    }
    
    snprintf(include_flag, sizeof(include_flag), "-I%s", g_libb_dir);
    
    size_t extras = extra_args ? extra_args->len : 0;
    size_t per_file = temporary_inputs ? 2 : 1;
    size_t max_entries = SIZE_MAX / sizeof(char *);
    if (extras > max_entries - 40 ||
        cfiles->len > (max_entries - 40 - extras) / per_file)
        dief("too many GCC arguments");
    size_t max_args = 40 + per_file * cfiles->len + extras;
    const char **argv = malloc(max_args * sizeof(*argv));
    if (!argv) dief("out of memory");

    size_t n = 0;
    argv[n++] = "gcc";
    argv[n++] = "-std=c99";
    if (!compile_only) argv[n++] = "-O2";
    if (wall)   argv[n++] = "-Wall";
    if (wextra) argv[n++] = "-Wextra";
    if (werror) argv[n++] = "-Werror";
    if (debug)  argv[n++] = "-g";
    
    /* Add include path for libb.h */
    if (use_libb) {
        argv[n++] = include_flag;
    }

    if (compile_only) argv[n++] = "-c";
    argv[n++] = "-o";
    argv[n++] = out_exe;

    /* Add all C files */
    for (size_t i = 0; i < cfiles->len; i++) {
        const char *path = cfiles->data[i];
        argv[n++] = path;
        if (temporary_inputs)
            argv[n++] = fmt("-ffile-prefix-map=%s=bcc-unit-%zu.c", path, first_unit + i);
    }
    
    /* Add libb.o when linking */
    if (libb_o && !compile_only) {
        argv[n++] = libb_o;
    }

    /* Add extra arguments */
    if (extra_args) {
        for (size_t i = 0; i < extra_args->len; i++) {
            argv[n++] = (const char*)extra_args->data[i];
        }
    }

    if (!compile_only) { argv[n++] = "-ldl"; argv[n++] = "-lm"; }
    argv[n++] = NULL;
    
    if (verbose) {
        fprintf(stderr, "Running:");
        for (size_t i = 0; argv[i]; i++) fprintf(stderr, " %s", argv[i]);
        fprintf(stderr, "\n");
    }

    pid_t pid = fork();
    if (pid < 0) { free(argv); return 1; }
    if (pid == 0) { execvp("gcc", (char *const*)argv); _exit(127); }

    int st = 0;
    pid_t waited;
    do { waited = waitpid(pid, &st, 0); } while (waited < 0 && errno == EINTR);
    if (waited < 0) { free(argv); return 1; }
    free(argv);
    if (WIFEXITED(st)) return WEXITSTATUS(st);
    return 1;
}

/* Emit a parsed translation unit to a named or temporary C file. */
static char *emit_c_file(Program *prog, const char *in_path, int byteptr, int no_line,
                         int verbose, int dump_ast, int dump_c, const char *emit_c_path,
                         int word_bits, int use_libb) {
    if (dump_ast) dump_ast_program(prog);
    if (verbose) fprintf(stderr, "Semantic analysis...\n");
    sem_check_program(prog, in_path);

    if (verbose) fprintf(stderr, "Code generation...\n");

    /* Determine output C file path */
    char *cfile;
    FILE *out;

    if (emit_c_path) {
        /* Emit-C mode: use specified path (e.g., foo.b -> foo.b.c) */
        /* Use strdup not sdup - cfile will be free'd later */
        cfile = strdup(emit_c_path);
        if (!cfile) dief("out of memory");
        out = fopen(cfile, "w");
        if (!out) dief("cannot open '%s': %s", cfile, strerror(errno));
    } else {
        cfile = strdup("/tmp/bcc_XXXXXX.c");
        if (!cfile) dief("out of memory");
        int fd = mkstemps(cfile, 2);
        if (fd < 0) dief("cannot create temporary C file: %s", strerror(errno));
        out = fdopen(fd, "w");
        if (!out) {
            int error = errno;
            close(fd);
            unlink(cfile);
            dief("cannot open temporary C stream: %s", strerror(error));
        }
    }

    emit_program_c_ext(out, prog, in_path, byteptr, no_line, word_bits, use_libb);
    close_output(out, cfile);

    if (dump_c) {
        /* Also dump to stdout if requested */
        FILE *f = fopen(cfile, "r");
        if (!f) dief("cannot open '%s': %s", cfile, strerror(errno));
        int ch;
        while ((ch = fgetc(f)) != EOF) putchar(ch);
        if (ferror(f)) dief("cannot read '%s'", cfile);
        fclose(f);
    }

    return cfile;
}

static int run_main(int argc, char **argv) {
    int emit_c_only = 0;
    int emit_asm_only = 0; /* assembly output flag */
    int compile_only = 0;  /* -c flag */
    int emit_c_to_file = 0; /* -E flag */
    int keep_c = 0;        /* keep generated C flag */
    int emit_c = 0;        /* named C output flag (a.b -> a.b.c naming) */
    int debug = 0;         /* -g flag */
    int wall = 1;          /* -Wall (default on) */
    int wextra = 1;        /* -Wextra (default on) */
    int werror = 0;        /* -Werror */
    int byteptr = 1;       /* Compatibility mode uses byte addresses. */
    int pointer_mode_explicit = 0;
    int dump_tokens = 0;   /* token dump flag */
    int dump_ast = 0;      /* AST dump flag */
    int dump_c = 0;        /* C dump flag */
    int no_line = 1;       /* line directive suppression flag */
    int verbose_errors = 0; /* verbose error flag */
    int verbose = 0;       /* -v flag */
    int word_bits = 0;     /* word mode: 16, 32, or host (0 means host native) */
    int use_libb = 1;      /* use external libb (default on for multi-file) */
    Vec extra_gcc_args;    /* extra arguments to pass to gcc */
    Vec in_paths;          /* input .b files */
    const char *out_path = NULL;

    /* Initialize libb path based on executable location */
    init_libb_path(argv[0]);
    g_libb_path = g_libb_dir;

    /* Initialize compilation arena */
    g_compilation_arena = arena_new();

    /* Initialize vectors */
    memset(&extra_gcc_args, 0, sizeof(extra_gcc_args));
    memset(&in_paths, 0, sizeof(in_paths));
    memset(&g_known_functions, 0, sizeof(g_known_functions));
    memset(&g_known_variables, 0, sizeof(g_known_variables));

    /* Parse arguments */
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-S") == 0) {
            emit_c_only = 1;
        } else if (strcmp(argv[i], "--asm") == 0) {
            emit_asm_only = 1;
        } else if (strcmp(argv[i], "-c") == 0) {
            compile_only = 1;
        } else if (strcmp(argv[i], "-E") == 0) {
            emit_c_to_file = 1;
        } else if (strcmp(argv[i], "--keep-c") == 0) {
            keep_c = 1;
        } else if (strcmp(argv[i], "--emit-c") == 0) {
            emit_c = 1;
            keep_c = 1; /* named C output implies keeping the C files */
        } else if (strcmp(argv[i], "-g") == 0) {
            debug = 1;
        } else if (strcmp(argv[i], "-Wall") == 0) {
            wall = 1;
        } else if (strcmp(argv[i], "-Wno-all") == 0) {
            wall = 0;
        } else if (strcmp(argv[i], "-Wextra") == 0) {
            wextra = 1;
        } else if (strcmp(argv[i], "-Wno-extra") == 0) {
            wextra = 0;
        } else if (strcmp(argv[i], "-Werror") == 0) {
            werror = 1;
        } else if (strcmp(argv[i], "--byteptr") == 0) {
            byteptr = 1;
            pointer_mode_explicit = 1;
        } else if (strcmp(argv[i], "--wordptr") == 0) {
            byteptr = 0;
            pointer_mode_explicit = 1;
        } else if (strncmp(argv[i], "--word=", 7) == 0) {
            const char *val = argv[i] + 7;
            if (strcmp(val, "16") == 0) {
                word_bits = 16;
            } else if (strcmp(val, "32") == 0) {
                word_bits = 32;
            } else if (strcmp(val, "host") == 0) {
                word_bits = 0;
            } else {
                dief("--word must be 16, 32, or host");
            }
        } else if (strcmp(argv[i], "--strict") == 0) {
            g_strict = 1;
            g_extensions = EXT_NONE;  /* Disable all extensions */
        } else if (strcmp(argv[i], "--pedantic") == 0) {
            g_pedantic = 1;  /* Error on any extension use */
        } else if (strcmp(argv[i], "--dump-tokens") == 0) {
            dump_tokens = 1;
        } else if (strcmp(argv[i], "--dump-ast") == 0) {
            dump_ast = 1;
        } else if (strcmp(argv[i], "--dump-c") == 0) {
            dump_c = 1;
        } else if (strcmp(argv[i], "--no-line") == 0) {
            no_line = 1;
        } else if (strcmp(argv[i], "--verbose-errors") == 0) {
            verbose_errors = 1;
        } else if (strcmp(argv[i], "-v") == 0) {
            verbose = 1;
        } else if (strcmp(argv[i], "--inline-runtime") == 0) {
            use_libb = 0;
        } else if (strcmp(argv[i], "-o") == 0) {
            if (i + 1 >= argc) dief("missing value after -o");
            out_path = argv[++i];
        } else if (strcmp(argv[i], "-l") == 0) {
            if (i + 1 >= argc) dief("missing value after -l");
            const char *lib_name = argv[++i];
            if (strcmp(lib_name, "ncurses") == 0 || strcmp(lib_name, "ncursesw") == 0 ||
                strcmp(lib_name, "curses") == 0 || strcmp(lib_name, "panel") == 0 ||
                strcmp(lib_name, "panelw") == 0) g_use_curses = 1;
            size_t len = strlen(lib_name) + 3;
            char *lib_arg = (char*)malloc(len);
            if (!lib_arg) dief("out of memory");
            snprintf(lib_arg, len, "-l%s", lib_name);
            vec_push(&extra_gcc_args, lib_arg);
        } else if (strcmp(argv[i], "-X") == 0) {
            if (i + 1 >= argc) dief("missing value after -X");
            vec_push(&extra_gcc_args, sdup(argv[++i]));
        } else if (argv[i][0] == '-') {
            dief("unknown option: %s", argv[i]);
        } else {
            /* Input file */
            vec_push(&in_paths, argv[i]);
        }
    }

    if (!pointer_mode_explicit && (g_strict || word_bits == 16)) byteptr = 0;

    /* Set developer flags */
    g_no_line = no_line;
    g_verbose_errors = verbose_errors;

    if (in_paths.len == 0) {
        fprintf(stderr, "usage:\n");
        fprintf(stderr, "  %s [options] input.b ... [-o out]\n", argv[0]);
        fprintf(stderr, "\n");
        fprintf(stderr, "Multi-file compilation:\n");
        fprintf(stderr, "  %s a.b b.b c.b -o prog    compile and link multiple .b files\n", argv[0]);
        fprintf(stderr, "\n");
        fprintf(stderr, "options:\n");
        fprintf(stderr, "  -S          emit C code to stdout (single file only)\n");
        fprintf(stderr, "  --asm       emit assembly code to stdout (single file only)\n");
        fprintf(stderr, "  -c          compile to object file(s), don't link\n");
        fprintf(stderr, "  -E          emit C code to file (single file only)\n");
        fprintf(stderr, "  --keep-c    keep generated C files\n");
        fprintf(stderr, "  --emit-c    use a.b -> a.b.c naming for C files (implies --keep-c)\n");
        fprintf(stderr, "  -g          include debug information\n");
        fprintf(stderr, "  -l LIB      pass library to linker (can be repeated)\n");
        fprintf(stderr, "  -X FLAG     pass FLAG directly to gcc (can be repeated)\n");
        fprintf(stderr, "  -Wall       enable all warnings (default)\n");
        fprintf(stderr, "  -Wno-all    disable all warnings\n");
        fprintf(stderr, "  -Wextra     enable extra warnings (default)\n");
        fprintf(stderr, "  -Wno-extra  disable extra warnings\n");
        fprintf(stderr, "  -Werror     treat warnings as errors\n");
        fprintf(stderr, "  --byteptr   use byte-addressed pointers\n");
        fprintf(stderr, "  --wordptr   use word-addressed pointers (strict/16-bit default)\n");
        fprintf(stderr, "  --word=N    word size: 16, 32, or host (default: host)\n");
        fprintf(stderr, "              16-bit mode uses translated B addresses and packed words\n");
        fprintf(stderr, "  -v          verbose compilation output\n");
        fprintf(stderr, "  --inline-runtime  embed runtime in each C file (old behavior)\n");
        fprintf(stderr, "\n");
        fprintf(stderr, "Strictness:\n");
        fprintf(stderr, "  --strict        select the Thompson PDP-11 B72 dialect checks\n");
        fprintf(stderr, "  --pedantic      error on any non-standard syntax (use with --strict)\n");
        fprintf(stderr, "\n");
        fprintf(stderr, "Extensions disabled by --strict:\n");
        fprintf(stderr, "  - Hex literals (0x...)       use octal instead\n");
        fprintf(stderr, "  - Line comments (//)         use /* */ instead\n");
        fprintf(stderr, "  - Backslash escapes (\\n)     use *n instead\n");
        fprintf(stderr, "  - C-style compound (+=)      use =+ instead\n");
        fprintf(stderr, "  - Bracketed auto vectors      use auto v 3; instead\n");
        fprintf(stderr, "  - break/continue/default      ordinary identifiers in B72\n");
        fprintf(stderr, "  - Logical OR (||)            use | or ?: instead\n");
        fprintf(stderr, "  - Long char constants        use one or two chars\n");
        fprintf(stderr, "\n");
        fprintf(stderr, "  --dump-tokens  show tokenized input\n");
        fprintf(stderr, "  --dump-ast     show parsed AST\n");
        fprintf(stderr, "  --dump-c       emit generated C even when compiling\n");
        fprintf(stderr, "  --no-line      disable #line directives\n");
        fprintf(stderr, "  --verbose-errors use verbose error messages instead of 2-letter codes\n");

        arena_free(g_compilation_arena);
        g_compilation_arena = NULL;
        return 2;
    }

    int stdout_only = emit_asm_only || emit_c_only;
    if (!stdout_only && !emit_c_to_file && (dump_tokens || (dump_ast && !dump_c))) {
        ArenaMark inputs = arena_mark(g_compilation_arena);
        for (size_t i = 0; i < in_paths.len; i++) {
            Program *prog = parse_input(in_paths.data[i], word_bits, dump_tokens, verbose);
            if (prog) dump_ast_program(prog);
            arena_rewind(g_compilation_arena, inputs);
        }
        arena_free(g_compilation_arena);
        g_compilation_arena = NULL;
        return 0;
    }

    int named_output = out_path != NULL;
    Vec object_paths = {0};
    if (compile_only && !stdout_only && !emit_c_to_file) {
        if (named_output && in_paths.len != 1)
            dief("-c with -o requires exactly one input");
        for (size_t i = 0; i < in_paths.len; ++i) {
            char *path = named_output ? sdup(out_path) : object_name(in_paths.data[i]);
            for (size_t j = 0; j < object_paths.len; ++j)
                if (!strcmp(path, object_paths.data[j]))
                    dief("inputs produce the same object path '%s'; compile them separately with -o", path);
            protect_input(path, &in_paths);
            protect_output(path, &object_paths);
            vec_push(&object_paths, path);
        }
    }
    /* Default output path */
    if (!out_path) {
        out_path = "a.out";
    }
    if (!stdout_only && (emit_c_to_file || !compile_only)) protect_input(out_path, &in_paths);

    if ((stdout_only || emit_c_to_file) && in_paths.len > 1)
        dief("-S, --asm and -E only work with a single input file");
    Vec generated_paths = {0};
    if (emit_c && !stdout_only && !emit_c_to_file) {
        Vec outputs = object_paths;
        if (!compile_only) vec_push(&outputs, (void *)out_path);
        for (size_t i = 0; i < in_paths.len; ++i) {
            char *path = fmt("%s.c", (const char *)in_paths.data[i]);
            protect_input(path, &in_paths);
            protect_output(path, &outputs);
            protect_output(path, &generated_paths);
            vec_push(&generated_paths, path);
        }
    }

    Vec programs = {0};
    for (size_t i = 0; i < in_paths.len; i++) {
        Program *prog = parse_input(in_paths.data[i], word_bits, 0, verbose);
        if (in_paths.len > 1) collect_known_symbols(prog);
        vec_push(&programs, prog);
    }

    if (emit_asm_only) {
        char *cfile = emit_c_file(programs.data[0], in_paths.data[0], byteptr, no_line,
                                 verbose, 0, 0, NULL, word_bits, 0);
        Vec files = {0};
        vec_push(&files, cfile);
        vec_push(&extra_gcc_args, sdup("-S"));
        int status = run_gcc_multi(&files, "-", 0, debug, wall, wextra, werror,
                                   &extra_gcc_args, 0, byteptr, word_bits, verbose, 1, 0);
        if (keep_c || status) fprintf(stderr, "Generated C: %s\n", cfile);
        else unlink(cfile);
        free(cfile);
        arena_free(g_compilation_arena);
        g_compilation_arena = NULL;
        return status;
    }

    if (emit_c_only || emit_c_to_file) {
        const char *in_path = in_paths.data[0];
        Program *prog = programs.data[0];
        sem_check_program(prog, in_path);
        FILE *out = emit_c_only ? stdout : fopen(out_path, "w");
        if (!out) dief("cannot open '%s': %s", out_path, strerror(errno));
        emit_program_c(out, prog, in_path, byteptr, no_line, word_bits);
        if (!emit_c_only) close_output(out, out_path);
        arena_free(g_compilation_arena);
        g_compilation_arena = NULL;
        return 0;
    }

    /* Multi-file compilation */
    Vec cfiles;
    memset(&cfiles, 0, sizeof(cfiles));

    for (size_t i = 0; i < in_paths.len; i++) {
        const char *in_path = (const char*)in_paths.data[i];

        const char *emit_c_path = emit_c ? generated_paths.data[i] : NULL;
        char *cfile = emit_c_file(programs.data[i], in_path, byteptr, no_line, verbose,
                                 dump_ast, dump_c, emit_c_path, word_bits, use_libb);

        vec_push(&cfiles, cfile);
        if (verbose) fprintf(stderr, "Compiled %s -> %s\n", in_path, cfile);
    }

    /* Link all C files with gcc */
    if (verbose) fprintf(stderr, "Linking %zu file(s)...\n", cfiles.len);

    int rc = 0;
    if (compile_only) {
        for (size_t i = 0; i < cfiles.len; ++i) {
            Vec unit = {0};
            unit.data = &cfiles.data[i]; unit.len = unit.cap = 1;
            rc = run_gcc_multi(&unit, object_paths.data[i], 1, debug, wall, wextra,
                               werror, &extra_gcc_args, use_libb, byteptr, word_bits, verbose,
                               !emit_c, i);
            if (rc) break;
        }
    } else rc = run_gcc_multi(&cfiles, out_path, 0, debug, wall, wextra, werror,
                              &extra_gcc_args, use_libb, byteptr, word_bits, verbose, !emit_c, 0);

    if (rc != 0) {
        fprintf(stderr, "gcc failed (exit %d)\n", rc);
        if (!keep_c) {
            fprintf(stderr, "Generated C files:\n");
            for (size_t i = 0; i < cfiles.len; i++) {
                fprintf(stderr, "  %s\n", (char*)cfiles.data[i]);
            }
        }
        /* Don't clean up C files on failure so user can inspect */
        arena_free(g_compilation_arena);
        g_compilation_arena = NULL;
        return 1;
    }

    /* Clean up temp C files unless requested otherwise */
    for (size_t i = 0; i < cfiles.len; i++) {
        char *cfile = (char*)cfiles.data[i];
        if (!keep_c) {
            unlink(cfile);
        } else if (verbose) {
            fprintf(stderr, "Kept: %s\n", cfile);
        }
        free(cfile);
    }

    arena_free(g_compilation_arena);
    g_compilation_arena = NULL;
    return 0;
}

int main(int argc, char **argv) {
    int status = run_main(argc, argv);
    int failed = ferror(stdout);
    if (fflush(stdout) == EOF) failed = 1;
    if (failed) dief("cannot write standard output");
    return status;
}
