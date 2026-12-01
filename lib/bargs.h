/* Startup argument storage for the shared and embedded runtimes. */
#ifndef BCC_BARGS_H
#define BCC_BARGS_H

#ifdef BCC_INLINE_ARGS
#define B_ARGS_API static inline
#define B_ARGS_STATE __attribute__((common))
word b_argv_vector __attribute__((common));
#else
#define B_ARGS_API
#define B_ARGS_STATE static
word b_argv_vector;
#endif

B_ARGS_STATE int __b_argc;
B_ARGS_STATE char **__b_argv;
B_ARGS_STATE word *__b_argvb;
/* B programs may overwrite every public pointer, including argv itself. */
B_ARGS_STATE void **__b_arg_owners;
B_ARGS_STATE size_t __b_arg_owner_count;
B_ARGS_STATE int __b_arg_cleanup_registered;

static void __b_forget_argument(void *pointer) {
    for (size_t i = 0; i < __b_arg_owner_count; ++i) {
        if (__b_arg_owners[i] == pointer) {
            __b_arg_owners[i] = NULL;
            return;
        }
    }
}

static void __b_release_arguments(void) {
    for (size_t i = 0; i < __b_arg_owner_count; ++i) {
        if (__b_arg_owners[i]) {
            B_FORGET(__b_arg_owners[i]);
            free(__b_arg_owners[i]);
        }
    }
    free(__b_arg_owners);
    __b_arg_owners = NULL;
    __b_arg_owner_count = 0;
    __b_argvb = NULL;
    b_argv_vector = 0;
}

static void *__b_arg_calloc(size_t count, size_t size) {
    void *buffer = calloc(count, size);
    if (!buffer) {
        fprintf(stderr, "argv: out of memory\n");
        exit(1);
    }
    return buffer;
}

static word __b_pack_argument(const char *text, unsigned char end) {
    size_t length = strlen(text);
    size_t words = length / B_WORD_BYTES + 1;
    word *cells = __b_arg_calloc(words, sizeof(word));
    word base = B_PTR_N(cells, words * sizeof(word));
    for (size_t i = 0; i < length; ++i)
        __b_set_byte(base, (word)i, (unsigned char)text[i]);
    __b_set_byte(base, (word)length, end);
    return base;
}

B_ARGS_API word __b_pack_cstr(const char *text) {
    return __b_pack_argument(text, 004);
}

B_ARGS_API void __b_setargs(int argc, char **argv) {
    if (argc < 0 || (size_t)argc + 1 > SIZE_MAX / (2 * sizeof(void *))) {
        fprintf(stderr, "argv: too many arguments\n");
        exit(1);
    }
    if (!__b_arg_cleanup_registered) {
        if (atexit(__b_release_arguments) != 0) {
            fprintf(stderr, "argv: cannot register cleanup\n");
            exit(1);
        }
        __b_arg_cleanup_registered = 1;
    }
    __b_release_arguments();
    __b_argc = argc;
    __b_argv = argv;
    size_t count = (size_t)argc + 1;
    __b_arg_owners = __b_arg_calloc(2 * count, sizeof(void *));
    __b_argvb = __b_arg_calloc(count, sizeof(word));
    __b_arg_owners[__b_arg_owner_count++] = __b_argvb;
    word *vector = __b_arg_calloc(count, sizeof(word));
    __b_arg_owners[__b_arg_owner_count++] = vector;
    vector[0] = WVAL(argc);
    b_argv_vector = B_PTR_N(vector, count * sizeof(word));
    for (int i = 0; i < argc; ++i) {
        __b_argvb[i] = __b_pack_cstr(argv[i]);
        __b_arg_owners[__b_arg_owner_count++] = B_CPTR(__b_argvb[i]);
        vector[i + 1] = __b_pack_argument(argv[i], 0);
        __b_arg_owners[__b_arg_owner_count++] = B_CPTR(vector[i + 1]);
    }
}

B_ARGS_API word __b_argvalues(void) {
    return __b_argc ? B_PTR_N(__b_argvb, (size_t)__b_argc * sizeof(word)) : 0;
}

B_ARGS_API word b_argc(void) { return (word)__b_argc; }
B_ARGS_API word b_argv(word i) {
    return i >= 0 && i < __b_argc ? __b_argvb[i] : 0;
}

#undef B_ARGS_STATE
#undef B_ARGS_API
#endif
