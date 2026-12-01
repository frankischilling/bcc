// emitter.c - C code emitter

#include "bcc.h"
#include <limits.h>

/* Packed B strings, terminated by octal 004. */

typedef struct {
    const char *source;
    const char *str;
    size_t length;
    int id;
} StringEntry;

static int current_word_bits;
static Vec string_pool;  // Vec<StringEntry>
static Vec external_calls; /* Strict calls whose definitions are in another object. */

static int get_string_id(const char *s, size_t length) {
    for (size_t i = 0; i < string_pool.len; i++) {
        StringEntry *e = (StringEntry*)string_pool.data[i];
        /* A literal is writable. Equal bytes in another occurrence must not alias. */
        if (e->source == s) return e->id;
    }

    StringEntry *e = xmalloc(sizeof(StringEntry));
    char *copy = xmalloc(length + 1);
    memcpy(copy, s, length + 1);
    e->source = s;
    e->str = copy;
    e->length = length;
    e->id = (int)string_pool.len;
    vec_push(&string_pool, e);
    return e->id;
}

static void emit_string_pool(FILE *out) {
    for (size_t i = 0; i < string_pool.len; i++) {
        StringEntry *e = (StringEntry*)string_pool.data[i];
        const unsigned char *s = (const unsigned char*)e->str;

        size_t n = e->length;

        size_t total_bytes = n + 1;       // +1 for 004 terminator
        size_t W = current_word_bits == 16 ? 2 : sizeof(intptr_t);
        size_t words_needed = (total_bytes + W - 1) / W;

        fprintf(out, "static word __b_str%zu[] = {", i);

        for (size_t wi = 0; wi < words_needed; wi++) {
            uintptr_t w = 0;
            for (size_t bi = 0; bi < W; bi++) {
                size_t byte_idx = wi * W + bi;
                unsigned char b;

                if (byte_idx < n)       b = s[byte_idx];
                else if (byte_idx == n) b = 004;
                else                    b = 0;

                w |= (uintptr_t)b << (8 * bi);
            }

            if (wi) fputc(',', out);
            fprintf(out, "0x%0*" PRIxPTR, (int)(W * 2), w);
        }

        fprintf(out, "};\n");
    }
}

// Name Mangling for C-safe Identifiers

typedef struct {
    const char *original;
    char *mangled;
} NameEntry;

static Vec name_map;  // Vec<NameEntry*>

// C keywords to avoid
static const char *c_keywords[] = {
    "auto", "break", "case", "char", "const", "continue", "default", "do",
    "double", "else", "enum", "extern", "float", "for", "goto", "if",
    "inline", "int", "long", "register", "restrict", "return", "short",
    "signed", "sizeof", "static", "struct", "switch", "typedef", "union",
    "unsigned", "void", "volatile", "while", "_Bool", "_Complex", "_Imaginary",
    // C11 keywords
    "_Alignas", "_Alignof", "_Atomic", "_Generic", "_Noreturn", "_Static_assert", "_Thread_local",
    // Common macros/reserved
    "NULL", "true", "false", "bool",
    // B runtime functions we use
    "word", "B_PTR", "B_ADDR", "B_DEREF",
    NULL
};

static int is_c_keyword(const char *name) {
    for (int i = 0; c_keywords[i]; i++) {
        if (strcmp(name, c_keywords[i]) == 0) return 1;
    }
    return 0;
}

// Check if a character is valid in a C identifier (not first position)
static int is_c_ident_char(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
           (c >= '0' && c <= '9') || c == '_';
}

// Check if a character is valid as first character of C identifier
static int is_c_ident_first(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
}

// Mangle a name to be C-safe
static char *mangle_name_raw(const char *original) {
    if (!original || !original[0]) return sdup("__empty");

    size_t len = strlen(original);
    /* B72 admits backspace in names. Encode the complete byte sequence, and
       escape this private prefix too, so separate files cannot pick aliases. */
    if (strchr(original, 8) || !strncmp(original, "__bcc_bs_", 9)) {
        if (len > (SIZE_MAX - 10) / 2) dief("identifier is too long");
        char *encoded = xmalloc(2 * len + 10);
        memcpy(encoded, "__bcc_bs_", 9);
        for (size_t i = 0; i < len; ++i)
            sprintf(encoded + 9 + 2 * i, "%02x", (unsigned char)original[i]);
        return encoded;
    }

    // Calculate needed size (worst case: each char becomes _XX + prefix + suffix)
    size_t max_len = len * 4 + 16;
    char *result = xmalloc(max_len);
    char *p = result;

    // Handle first character
    if (!is_c_ident_first(original[0])) {
        *p++ = '_';
        if (original[0] == '.') {
            *p++ = '_';
        } else {
            p += sprintf(p, "%02X", (unsigned char)original[0]);
        }
    } else {
        *p++ = original[0];
    }

    // Handle rest of characters
    for (size_t i = 1; i < len; i++) {
        char c = original[i];
        if (is_c_ident_char(c)) {
            *p++ = c;
        } else if (c == '.') {
            *p++ = '_';
        } else {
            // Encode as hex
            p += sprintf(p, "_%02X", (unsigned char)c);
        }
    }
    *p = '\0';

    return result;
}

// Check if mangled name already exists in map
static int mangled_exists(const char *mangled) {
    for (size_t i = 0; i < name_map.len; i++) {
        NameEntry *e = (NameEntry*)name_map.data[i];
        if (strcmp(e->mangled, mangled) == 0) return 1;
    }
    return 0;
}

static int runtime_function(const char *name);
static Program *current_program;

static int source_function(const char *name) {
    if (current_program) {
        for (size_t i = 0; i < current_program->tops.len; i++) {
            Top *t = current_program->tops.data[i];
            if (t->kind == TOP_FUNC && strcmp(t->as.fn->name, name) == 0)
                return 1;
        }
    }
    for (size_t i = 0; i < g_known_functions.len; i++)
        if (strcmp(g_known_functions.data[i], name) == 0) return 1;
    return 0;
}

static int predefined_argv(const char *name) {
    if (strcmp(name, "argv") != 0 || source_function(name)) return 0;
    for (size_t i = 0; i < g_known_variables.len; i++)
        if (strcmp(g_known_variables.data[i], name) == 0) return 0;
    for (size_t i = 0; current_program && i < current_program->tops.len; i++) {
        Top *t = current_program->tops.data[i];
        if (t->kind == TOP_EXTERN_DEF && strcmp(t->as.ext_def->name, name) == 0)
            return 0;
        if (t->kind == TOP_GAUTO) {
            for (size_t j = 0; j < t->as.gauto->as.autodecl.decls.len; j++) {
                DeclItem *item = t->as.gauto->as.autodecl.decls.data[j];
                if (strcmp(item->name, name) == 0) return 0;
            }
        }
    }
    return 1;
}

static int global_data_kind(const char *name) {
    int known = 0;
    for (size_t i = 0; i < g_known_variables.len; i++)
        if (strcmp(g_known_variables.data[i], name) == 0) known = 1;
    for (size_t i = 0; current_program && i < current_program->tops.len; i++) {
        Top *t = current_program->tops.data[i];
        if (t->kind == TOP_EXTERN_DEF && strcmp(t->as.ext_def->name, name) == 0) return 1;
    }
    if (source_function(name) || (runtime_function(name) && !known)) return 0;
    for (size_t i = 0; current_program && i < current_program->tops.len; i++) {
        Top *t = current_program->tops.data[i];
        if (t->kind == TOP_EXTERN_DECL && strcmp(t->as.ext_decl->name, name) == 0)
            return t->as.ext_decl->is_macro_external ? 2 : 1;
    }
    return known;
}

// Get or create mangled name for an identifier
static const char *get_mangled_name(const char *original) {
    if (!original) return NULL;

    // Check if we already have this name
    for (size_t i = 0; i < name_map.len; i++) {
        NameEntry *e = (NameEntry*)name_map.data[i];
        if (strcmp(e->original, original) == 0) return e->mangled;
    }

    // Create new mangled name
    char *mangled = mangle_name_raw(original);
    /* Strict B names do not share the host headers' namespace. Compatibility
       mode still isolates library replacements and escapes private prefixes. */
    if (g_strict || source_function(original) || runtime_function(original) || strncmp(original, "__bcc_", 6) == 0) {
        char *private_name = xmalloc(strlen(mangled) + 14);
        sprintf(private_name, "__bcc_user_%c_%s",
                g_strict ? 'b' : source_function(original) ? 'f' : runtime_function(original) ? 'r' : 'x', mangled);
        if (!g_compilation_arena) free(mangled);
        mangled = private_name;
    }

    // Check if it's a C keyword
    if (is_c_keyword(mangled)) {
        char *prefixed = xmalloc(strlen(mangled) + 15);
        sprintf(prefixed, "__bcc_keyword_%s", mangled);
        if (!g_compilation_arena) free(mangled);
        mangled = prefixed;
    }

    // Handle collisions by adding suffix
    if (mangled_exists(mangled)) {
        int suffix = 2;
        char *unique = xmalloc(strlen(mangled) + 16);
        do {
            sprintf(unique, "%s_%d", mangled, suffix++);
        } while (mangled_exists(unique));
        if (!g_compilation_arena) free(mangled);
        mangled = unique;
    }

    // Add to map
    NameEntry *e = xmalloc(sizeof(NameEntry));
    e->original = sdup(original);
    e->mangled = mangled;
    vec_push(&name_map, e);

    return mangled;
}

// Emit a B identifier as a C-safe name
static void emit_name(FILE *out, const char *name) {
    if (!name) return;
    fputs(get_mangled_name(name), out);
}

static int runtime_function(const char *name) { return b_library_function(name); }

static void emit_function_body_name(FILE *out, const char *name) {
    if (!strcmp(name, "main")) fputs("__b_user_main", out);
    else { fputs("__bcc_body_", out); emit_name(out, name); }
}

static void emit_function_cell(FILE *out, const char *name) {
    emit_name(out, name);
    fputs("[0]", out);
}

static void emit_function_name(FILE *out, const char *name) {
    if (strcmp(name, "main") == 0) fputs("__b_user_main", out);
    else if (runtime_function(name) && !source_function(name)) fprintf(out, "b_%s", name);
    else emit_name(out, name);
}

static int program_defines_function(Program *prog, const char *name) {
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = (Top*)prog->tops.data[i];
        if (t->kind == TOP_FUNC && strcmp(t->as.fn->name, name) == 0) {
            return 1;
        }
    }
    return 0;
}

static void emit_known_external_function_prototypes(FILE *out, Program *prog) {
    int emitted = 0;
    for (size_t i = 0; i < g_known_functions.len; i++) {
        const char *name = (const char*)g_known_functions.data[i];
        if (program_defines_function(prog, name)) continue;

        fputs("extern word ", out);
        emit_name(out, name);
        fputs("[];\n", out);
        emitted = 1;
    }
    if (emitted) fputc('\n', out);
}

// Clear the name map (call at start of each compilation unit)
// Note: entries are arena-allocated, so we just reset the length
static void clear_name_map(void) {
    name_map.len = 0;
}

// String collection prepass
static void collect_strings_expr(Expr *e);
static void collect_strings_init(Init *in);
static void collect_strings_stmt(Stmt *s);

static void collect_strings_expr(Expr *e) {
    if (!e) return;
    switch (e->kind) {
        case EX_STR:
            (void)get_string_id(e->as.str, e->string_len);
            return;
        case EX_CALL:
            if (g_strict && !e->indirect_call && e->as.call.callee->kind == EX_VAR) {
                const char *name = e->as.call.callee->as.var;
                if (!runtime_function(name) && !source_function(name)) {
                    int found = 0;
                    for (size_t i = 0; i < external_calls.len; ++i)
                        if (!strcmp(external_calls.data[i], name)) found = 1;
                    if (!found) vec_push(&external_calls, sdup(name));
                }
            }
            collect_strings_expr(e->as.call.callee);
            for (size_t i = 0; i < e->as.call.args.len; i++)
                collect_strings_expr((Expr*)e->as.call.args.data[i]);
            return;
        case EX_INDEX:
            collect_strings_expr(e->as.index.base);
            collect_strings_expr(e->as.index.idx);
            return;
        case EX_UNARY:
            collect_strings_expr(e->as.unary.rhs);
            return;
        case EX_POST:
            collect_strings_expr(e->as.post.lhs);
            return;
        case EX_BINARY:
            collect_strings_expr(e->as.bin.lhs);
            collect_strings_expr(e->as.bin.rhs);
            return;
        case EX_ASSIGN:
            collect_strings_expr(e->as.assign.lhs);
            collect_strings_expr(e->as.assign.rhs);
            return;
        case EX_TERNARY:
            collect_strings_expr(e->as.ternary.cond);
            collect_strings_expr(e->as.ternary.true_expr);
            collect_strings_expr(e->as.ternary.false_expr);
            return;
        case EX_COMMA:
            collect_strings_expr(e->as.comma.lhs);
            collect_strings_expr(e->as.comma.rhs);
            return;
        default:
            return;
    }
}

static void collect_strings_init(Init *in) {
    if (!in) return;
    if (in->kind == INIT_EXPR) {
        collect_strings_expr(in->as.expr);
    } else if (in->kind == INIT_LIST) {
        for (size_t i = 0; i < in->as.list.len; i++)
            collect_strings_init((Init*)in->as.list.data[i]);
    }
}

static void collect_strings_stmt(Stmt *s) {
    if (!s) return;
    switch (s->kind) {
        case ST_BLOCK:
            for (size_t i = 0; i < s->as.block.items.len; i++)
                collect_strings_stmt((Stmt*)s->as.block.items.data[i]);
            return;
        case ST_IF:
            collect_strings_expr(s->as.ifs.cond);
            collect_strings_stmt(s->as.ifs.then_s);
            collect_strings_stmt(s->as.ifs.else_s);
            return;
        case ST_WHILE:
            collect_strings_expr(s->as.whiles.cond);
            collect_strings_stmt(s->as.whiles.body);
            return;
        case ST_RETURN:
            collect_strings_expr(s->as.ret.val);
            return;
        case ST_GOTO:
            collect_strings_expr(s->as.goto_.target);
            return;
        case ST_EXPR:
            collect_strings_expr(s->as.expr.e);
            return;
        case ST_SWITCH:
            collect_strings_expr(s->as.switch_.expr);
            collect_strings_stmt(s->as.switch_.body);
            return;
        case ST_LABEL:
            collect_strings_stmt(s->as.label_.stmt);
            return;
        case ST_CASE:
            collect_strings_stmt(s->as.case_.stmt);
            return;
        default:
            return;
    }
}

static void collect_strings_program(Program *prog) {
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = (Top*)prog->tops.data[i];
        if (t->kind == TOP_FUNC) {
            collect_strings_stmt(t->as.fn->body);
        } else if (t->kind == TOP_EXTERN_DEF) {
            ExternItem *it = t->as.ext_def;
            collect_strings_init(it->as.var.init);
            // also collect from bounds if those can contain expressions
            if (it->as.var.bound) collect_strings_expr(it->as.var.bound);
        } else if (t->kind == TOP_GAUTO) {
            collect_strings_stmt(t->as.gauto);
        }
    }
}

// C Emitter (walk AST)

// Convert B-style assignment operators to C-style for code generation
static const char *assignment_op_to_c(TokenKind op) {
    switch (op) {
        case TK_ASSIGN: return "=";
        case TK_PLUSEQ: return "+=";
        case TK_MINUSEQ: return "-=";
        case TK_STAREQ: return "*=";
        case TK_SLASHEQ: return "/=";
        case TK_PERCENTEQ: return "%=";
        case TK_LSHIFTEQ: return "<<=";
        case TK_RSHIFTEQ: return ">>=";
        case TK_ANDEQ: return "&=";
        case TK_OREQ: return "|=";
        default: return tk_name(op);
    }
}

void emit_indent(FILE *out, int n) {
    for (int i = 0; i < n; i++) fputs("  ", out);
}

void emit_line_directive(FILE *out, int line, const char *filename) {
    if (!g_no_line && filename) {
        fprintf(out, "#line %d \"%s\"\n", line, filename);
    }
}

void emit_c_string(FILE *out, const char *s) {
    fputc('"', out);
    for (const unsigned char *p = (const unsigned char*)s; *p; p++) {
        unsigned char c = *p;
        if (c == '\\' || c == '"') { fputc('\\', out); fputc(c, out); }
        else if (c == '\n') fputs("\\n", out);
        else if (c == '\t') fputs("\\t", out);
        else if (c < 32) fprintf(out, "\\%03o", c);
        else fputc(c, out);
    }
    fputc('"', out);
}

static int current_byteptr;
static Vec function_labels;
static unsigned expression_id;

static int label_id(const char *name) {
    for (size_t i = 0; i < function_labels.len; i++)
        if (strcmp(name, (char*)function_labels.data[i]) == 0) return (int)i + 1;
    return 0;
}

static void collect_function_labels(Stmt *s) {
    if (!s) return;
    switch (s->kind) {
    case ST_LABEL:
        vec_push(&function_labels, s->as.label_.name);
        collect_function_labels(s->as.label_.stmt);
        break;
    case ST_BLOCK:
        for (size_t i = 0; i < s->as.block.items.len; i++)
            collect_function_labels(s->as.block.items.data[i]);
        break;
    case ST_IF:
        collect_function_labels(s->as.ifs.then_s);
        collect_function_labels(s->as.ifs.else_s);
        break;
    case ST_CASE: collect_function_labels(s->as.case_.stmt); break;
    case ST_WHILE: collect_function_labels(s->as.whiles.body); break;
    case ST_SWITCH: collect_function_labels(s->as.switch_.body); break;
    default: break;
    }
}
void emit_expr(FILE *out, Expr *e, const char *filename);

typedef enum { CTRL_LOOP, CTRL_SWITCH } CtrlKind;

typedef struct CtrlFrame {
    CtrlKind kind;
    const char *target;       // loop condition or switch exit
    struct CtrlFrame *prev;
} CtrlFrame;

static CtrlFrame *g_ctrl = NULL;


typedef struct {
    Stmt *node;
    char *label;
} CaseMap;

static int g_switch_id = 0;
static unsigned g_loop_id;

static const char *lookup_case_label(Vec *maps, Stmt *node) {
    for (size_t i = 0; i < maps->len; i++) {
        CaseMap *m = maps->data[i];
        if (m->node == node) return m->label;
    }
    return NULL;
}

static void collect_cases(Stmt *s, Vec *cases) {
    if (!s) return;

    switch (s->kind) {
        case ST_SWITCH:
            // do not descend into nested switches
            return;

        case ST_CASE:
            vec_push(cases, s);
            collect_cases(s->as.case_.stmt, cases);
            return;

        case ST_LABEL:
            collect_cases(s->as.label_.stmt, cases);
            return;

        case ST_BLOCK:
            for (size_t i = 0; i < s->as.block.items.len; i++)
                collect_cases(s->as.block.items.data[i], cases);
            return;

        case ST_IF:
            collect_cases(s->as.ifs.then_s, cases);
            collect_cases(s->as.ifs.else_s, cases);
            return;

        case ST_WHILE:
            collect_cases(s->as.whiles.body, cases);
            return;

        default:
            return;
    }
}

// Switch-body emitter (so case/default emit internal labels)
static void emit_stmt_switchctx(FILE *out, Stmt *s, int indent, Vec *maps, const char *filename);
static void emit_while(FILE *out, Stmt *s, int indent, Vec *maps, const char *filename);

static void emit_stmt_switchctx(FILE *out, Stmt *s, int indent, Vec *maps, const char *filename) {
    if (!s) return;

    switch (s->kind) {
        case ST_CASE: {
            const char *lab = lookup_case_label(maps, s);
            emit_indent(out, indent);
            fprintf(out, "%s:\n", lab);
            emit_indent(out, indent + 1);
            fputs(";\n", out);
            emit_stmt_switchctx(out, s->as.case_.stmt, indent, maps, filename);
            return;
        }

        case ST_LABEL:
            emit_indent(out, indent);
            fprintf(out, "__b_label_%d:\n", label_id(s->as.label_.name));
            emit_indent(out, indent + 1);
            fputs(";\n", out);
            emit_stmt_switchctx(out, s->as.label_.stmt, indent + 1, maps, filename);
            return;

        case ST_BLOCK:
            emit_indent(out, indent);
            fputs("{\n", out);
            for (size_t i = 0; i < s->as.block.items.len; i++)
                emit_stmt_switchctx(out, s->as.block.items.data[i], indent + 1, maps, filename);
            emit_indent(out, indent);
            fputs("}\n", out);
            return;

        case ST_IF:
            emit_indent(out, indent);
            fputs("if (", out);
            emit_expr(out, s->as.ifs.cond, filename);
            fputs(") {\n", out);
            emit_stmt_switchctx(out, s->as.ifs.then_s, indent + 1, maps, filename);
            emit_indent(out, indent);
            fputs("}", out);
            if (s->as.ifs.else_s) {
                fputs(" else {\n", out);
                emit_stmt_switchctx(out, s->as.ifs.else_s, indent + 1, maps, filename);
                emit_indent(out, indent);
                fputs("}", out);
            }
            fputs("\n", out);
            return;

        case ST_WHILE:
            emit_while(out, s, indent, maps, filename);
            return;

        case ST_SWITCH:
            // nested switches: let normal emitter handle them
            emit_stmt(out, s, indent, 0, filename);
            return;

        default:
            emit_stmt(out, s, indent, 0, filename);
            return;
    }
}

static int loop_has_continue(const Stmt *s) {
    if (!s) return 0;
    switch (s->kind) {
    case ST_CONTINUE: return 1;
    case ST_BLOCK:
        for (size_t i = 0; i < s->as.block.items.len; ++i)
            if (loop_has_continue(s->as.block.items.data[i])) return 1;
        return 0;
    case ST_IF: return loop_has_continue(s->as.ifs.then_s) || loop_has_continue(s->as.ifs.else_s);
    case ST_SWITCH: return loop_has_continue(s->as.switch_.body);
    case ST_LABEL: return loop_has_continue(s->as.label_.stmt);
    case ST_CASE: return loop_has_continue(s->as.case_.stmt);
    default: return 0; /* A nested while owns its own continues. */
    }
}

/* A source continue skips synthetic switch loops and rechecks its own loop. */
static void emit_while(FILE *out, Stmt *s, int indent, Vec *maps, const char *filename) {
    char target[64];
    snprintf(target, sizeof(target), "__bloop%u_condition", ++g_loop_id);
    if (loop_has_continue(s->as.whiles.body)) {
        emit_indent(out, indent); fprintf(out, "%s:;\n", target);
    }
    emit_indent(out, indent); fputs("while (", out);
    emit_expr(out, s->as.whiles.cond, filename); fputs(") {\n", out);
    CtrlFrame frame = { CTRL_LOOP, target, g_ctrl };
    g_ctrl = &frame;
    if (maps) emit_stmt_switchctx(out, s->as.whiles.body, indent + 1, maps, filename);
    else emit_stmt(out, s->as.whiles.body, indent + 1, 0, filename);
    g_ctrl = frame.prev;
    emit_indent(out, indent); fputs("}\n", out);
}

static void emit_switch(FILE *out, Stmt *s, int indent, const char *filename) {
    int sid = ++g_switch_id;
    // fprintf(stderr, "DEBUG: emit_switch sid=%d\n", sid);

    Vec *cases = vec_new();
    Vec *maps  = vec_new();

    collect_cases(s->as.switch_.body, cases);

    // assign labels
    for (size_t i = 0; i < cases->len; i++) {
        CaseMap *m = xmalloc(sizeof(*m));
        m->node = cases->data[i];
        char buf[128];
        snprintf(buf, sizeof(buf), "__bsw%d_case%zu", sid, i);
        size_t label_len = strlen(buf);
        m->label = arena_xstrdup_range(g_compilation_arena, buf, 0, label_len);
        //fprintf(stderr, "DEBUG: created label '%s' for case %zu, sid=%d\n", m->label, i, sid);
        vec_push(maps, m);
    }

    emit_indent(out, indent);
    fputs("for(;;) {\n", out);

    emit_indent(out, indent + 1);
    fputs("word __sw = ", out);
    emit_expr(out, s->as.switch_.expr, filename);
    fputs(";\n", out);

        char end_label_buf[64];
        snprintf(end_label_buf, sizeof(end_label_buf), "__bsw%d_end", sid);
        char *end_label = end_label_buf;

    emit_indent(out, indent + 1);
    fprintf(out, "goto __bsw%d_dispatch;\n", sid);

    // body (contains labels)
    CtrlFrame frame = { CTRL_SWITCH, end_label, g_ctrl };
    g_ctrl = &frame;
    emit_stmt_switchctx(out, s->as.switch_.body, indent + 1, maps, filename);
    g_ctrl = frame.prev;

    emit_indent(out, indent + 1);
    fprintf(out, "goto __bsw%d_end;\n", sid);

    emit_indent(out, indent + 1);
    fprintf(out, "__bsw%d_dispatch:\n", sid);

    const char *fallback = NULL;
    // Dispatch in source order; compatibility default is only the fallback.
    for (size_t i = 0; i < cases->len; i++) {
        Stmt *cs = cases->data[i];
        const char *lab = lookup_case_label(maps, cs);
        if (cs->as.case_.relop == TK_DEFAULT) {
            if (fallback) dief("duplicate default in switch");
            fallback = lab;
            continue;
        }

        emit_indent(out, indent + 2);
        fputs("if (", out);

        if (cs->as.case_.relop != TK_EOF) {
            // bound case: < <= > >=
            const char *op = NULL;
            switch (cs->as.case_.relop) {
            case TK_LT: op = "<"; break;
            case TK_LE: op = "<="; break;
            case TK_GT: op = ">"; break;
            case TK_GE: op = ">="; break;
            default: op = "??"; break;
            }
            fprintf(out, "__sw %s (word)%" PRId64 "", op, (int64_t)cs->as.case_.lo);
        } else if (cs->as.case_.has_range) {
            fprintf(out,
                "(__sw >= (word)%" PRId64 " && __sw <= (word)%" PRId64 ")",
                (int64_t)cs->as.case_.lo, (int64_t)cs->as.case_.hi);
        } else {
            fprintf(out, "__sw == (word)%" PRId64 "", (int64_t)cs->as.case_.lo);
        }

        fputs(") goto ", out);
        fputs(lab, out);
        fputs(";\n", out);
    }

    emit_indent(out, indent + 2);
    if (fallback) fprintf(out, "goto %s;\n", fallback);
    else fprintf(out, "goto __bsw%d_end;\n", sid);

    emit_indent(out, indent + 1);
    fprintf(out, "__bsw%d_end:\n", sid);

    emit_indent(out, indent + 2);
    fputs("break;\n", out);

    emit_indent(out, indent);
    fputs("}\n", out);
}



static void emit_b_call(FILE *out, Expr *e, const char *filename,
                        const char *direct, unsigned binding) {
    unsigned id = ++expression_id;
    size_t count = e->as.call.args.len;
    fprintf(out, "({ word __bcc_callee_%u = ", id);
    if (binding) fprintf(out, "*__bcc_binding_%u", binding);
    else if (direct) emit_function_cell(out, direct);
    else emit_expr(out, e->as.call.callee, filename);
    fprintf(out, "; word __bcc_args_%u[%zu] = {", id, count ? count : 1);
    if (!count) fputc('0', out);
    for (size_t i = 0; i < count; ++i) {
        if (i) fputs(", ", out);
        emit_expr(out, e->as.call.args.data[i], filename);
    }
    fprintf(out, "}; word __bcc_builtin_result_%u; "
            "__bcc_try_builtin(__bcc_callee_%u, %zu, __bcc_args_%u, &__bcc_builtin_result_%u) ? "
            "__bcc_builtin_result_%u : __bcc_is_source_function(__bcc_callee_%u) ? "
            "__bcc_invoke_source(__bcc_callee_%u, %zu, __bcc_args_%u) : "
            "((word (*)())B_FUNCTION_CPTR(__bcc_callee_%u))(",
            id, id, count, id, id, id, id, id, count, id, id);
    for (size_t i = 0; i < count; ++i) {
        if (i) fputs(", ", out);
        fprintf(out, "__bcc_args_%u[%zu]", id, i);
    }
    fputs("); })", out);
}

void emit_expr(FILE *out, Expr *e, const char *filename) {
    // Don't emit line directives in the middle of expressions
    // They should only be at statement boundaries
    switch (e->kind) {
        case EX_NUM:
            fprintf(out, "WVAL((word)%ld)", e->as.num);
            return;
        case EX_STR: {
            int id = get_string_id(e->as.str, e->string_len);
            fprintf(out, "B_PTR_N(__b_str%d, sizeof(__b_str%d))", id, id);
            return;
        }
        case EX_VAR: {
            int id = label_id(e->as.var);
            if (id) fprintf(out, "__b_label_value_%d", id);
            else if (e->parameter_index) fprintf(out, "__bcc_parameters[%zu]", e->parameter_index - 1);
            else if (e->builtin_argv) fputs("b_argv_vector", out);
            else if (e->function_value && source_function(e->as.var)) {
                emit_function_cell(out, e->as.var);
            } else if (e->function_value) {
                if (runtime_function(e->as.var)) {
                    fputs("(*__bcc_binding_cell(", out); emit_c_string(out, e->as.var); fputs("))", out);
                } else {
                    fputs("B_FUNCTION(", out); emit_function_name(out, e->as.var); fputc(')', out);
                }
            } else if (e->global_value == 2) {
                fprintf(out, "__b_external_%s", get_mangled_name(e->as.var));
            } else {
                emit_name(out, e->as.var);
                if (e->global_value == 1) fputs("[0]", out);
            }
            return;
        }

        case EX_CALL: {
            const char *direct = e->as.call.callee->kind == EX_VAR ? e->as.call.callee->as.var : NULL;
            int cell_call = direct && !e->indirect_call &&
                (source_function(direct) || (g_strict && !runtime_function(direct)));
            if (e->indirect_call || cell_call) {
                emit_b_call(out, e, filename, cell_call ? direct : NULL, 0);
                return;
            }
            int used_builtin_prefix = 0;
            int printf_like = 0;
            size_t fmt_index = 0;
            int *printf_wrap_s = NULL;

            // Check if callee is a builtin function that needs b_ prefix
            if (e->as.call.callee->kind == EX_VAR) {
                const char *name = e->as.call.callee->as.var;
                used_builtin_prefix = runtime_function(name) && !source_function(name);
            }
            if (used_builtin_prefix) {
                unsigned binding = ++expression_id;
                fprintf(out, "({ word *__bcc_binding_%u = __bcc_binding_cell(", binding);
                emit_c_string(out, direct); fputs("); ", out);
                emit_b_call(out, e, filename, NULL, binding);
                fputs("; })", out);
                return;
            }
            const char *cname = NULL;
            int wrap_ret_ptr = 0;
            if (e->as.call.callee->kind == EX_VAR) {
                cname = e->as.call.callee->as.var;
                if (!g_strict && !source_function(cname) && (strcmp(cname, "malloc") == 0 || strcmp(cname, "calloc") == 0 || strcmp(cname, "realloc") == 0)) {
                    wrap_ret_ptr = 1; // return a C pointer: convert to B pointer
                }
                if (strcmp(cname, "printf") == 0 && !used_builtin_prefix && !source_function(cname)) { printf_like = 1; fmt_index = 0; }
                else if (!g_strict && !source_function(cname) && (strcmp(cname, "fprintf") == 0 || strcmp(cname, "dprintf") == 0)) { printf_like = 1; fmt_index = 1; }
                else if (!g_strict && !source_function(cname) && strcmp(cname, "sprintf") == 0) { printf_like = 1; fmt_index = 1; }
                else if (!g_strict && !source_function(cname) && strcmp(cname, "snprintf") == 0) { printf_like = 1; fmt_index = 2; }
            }

            if (wrap_ret_ptr) fputs("B_PTR(", out);
            /* For builtin functions, emit b_<name> directly to avoid double-mangling */
            if (used_builtin_prefix && e->as.call.callee->kind == EX_VAR) {
                fprintf(out, "b_%s", e->as.call.callee->as.var);
            } else {
                emit_function_name(out, e->as.call.callee->as.var);
            }
            fputc('(', out);
            size_t nargs = e->as.call.args.len;

            if (printf_like && fmt_index < nargs) {
                Expr *fmt_expr = (Expr*)e->as.call.args.data[fmt_index];
                if (fmt_expr && fmt_expr->kind == EX_STR) {
                    const char *fmt = fmt_expr->as.str;
                    printf_wrap_s = (int*)calloc(nargs, sizeof(int));
                    if (printf_wrap_s) {
                        size_t arg_pos = fmt_index + 1; /* first vararg position */
                        for (size_t fi = 0; fmt[fi]; fi++) {
                            if (fmt[fi] != '%') continue;
                            fi++;
                            if (fmt[fi] == '%') continue;
                            while (fmt[fi] && strchr("-+ #0", fmt[fi])) fi++;
                            if (fmt[fi] == '*') { if (arg_pos < nargs) arg_pos++; fi++; }
                            else while (fmt[fi] && isdigit((unsigned char)fmt[fi])) fi++;
                            if (fmt[fi] == '.') {
                                fi++;
                                if (fmt[fi] == '*') { if (arg_pos < nargs) arg_pos++; fi++; }
                                else while (fmt[fi] && isdigit((unsigned char)fmt[fi])) fi++;
                            }
                            if (fmt[fi] == 'h' && fmt[fi+1] == 'h') fi++;
                            else if (fmt[fi] == 'l' && fmt[fi+1] == 'l') fi++;
                            else if (fmt[fi] == 'h' || fmt[fi] == 'l' || fmt[fi] == 'z' || fmt[fi] == 'j' || fmt[fi] == 't' || fmt[fi] == 'L') {
                                /* single-char length modifier */ ;
                            }
                            if (!fmt[fi]) break;
                            if (fmt[fi] == 's' && arg_pos < nargs) printf_wrap_s[arg_pos] = 1;
                            arg_pos++;
                        }
                    }
                }
            }

            int add_exit_zero = (used_builtin_prefix && cname && strcmp(cname, "exit") == 0 && nargs == 0);
            if (add_exit_zero) {
                fputs("0", out);
            }
            for (size_t i = 0; i < nargs; i++) {
                if (i || add_exit_zero) fputs(", ", out);

                // Apply B_CPTR to pointer arguments for common C library functions we call from B
                int wrap_arg_ptr = 0;
                int wrap_arg_cstr = 0;
                int scale_word_size = 0;
                if (cname && !g_strict && !source_function(cname)) {
                    if (printf_like && i == fmt_index) wrap_arg_cstr = 1; /* format string */
                    else if (printf_wrap_s && printf_wrap_s[i]) wrap_arg_cstr = 1;
                    else if (strcmp(cname, "strlen") == 0 && i == 0) wrap_arg_cstr = 1;
                    else if (strcmp(cname, "atoi") == 0 && i == 0) wrap_arg_cstr = 1;
                    else if (strcmp(cname, "memmove") == 0 && (i == 0 || i == 1)) wrap_arg_ptr = 1;
                    else if (strcmp(cname, "tcgetattr") == 0 && i == 1) wrap_arg_ptr = 1;
                    else if (strcmp(cname, "tcsetattr") == 0 && i == 2) wrap_arg_ptr = 1;
                    else if (strcmp(cname, "ioctl") == 0 && i == 2) wrap_arg_ptr = 1;

                    if (!wrap_arg_cstr) {
                        if (strcmp(cname, "memset") == 0 && i == 0) wrap_arg_ptr = 1;
                        else if (strcmp(cname, "memcpy") == 0 && (i == 0 || i == 1)) wrap_arg_ptr = 1;
                        else if (strcmp(cname, "realloc") == 0 && i == 0) wrap_arg_ptr = 1;
                        else if (strcmp(cname, "calloc") == 0 && i == 0) wrap_arg_ptr = 0; // first arg is count
                    }

                    // For malloc/calloc/realloc size arguments in word-addressing mode,
                    // scale by sizeof(word) to avoid under-allocation.
                    if (!current_byteptr) {
                        if ((strcmp(cname, "malloc") == 0 && i == 0) ||
                            (strcmp(cname, "realloc") == 0 && i == 1) ||
                            (strcmp(cname, "calloc") == 0 && i == 1)) {
                            scale_word_size = 1;
                        }
                    }
                }

                if (wrap_arg_cstr) fputs("__b_cstr(", out);
                else if (wrap_arg_ptr) fputs("B_CPTR(", out);
                if (scale_word_size) {
                    fputs("(size_t)(sizeof(word) * (uword)(", out);
                }

                emit_expr(out, (Expr*)e->as.call.args.data[i], filename);

                if (scale_word_size) fputs("))", out);
                if (wrap_arg_cstr || wrap_arg_ptr) fputc(')', out);
            }
            fputc(')', out);
            if (wrap_ret_ptr) fputc(')', out);
            if (printf_wrap_s) free(printf_wrap_s);
            return;
        }

        case EX_INDEX: {
            fputs("B_INDEX(", out);
            emit_expr(out, e->as.index.base, filename);
            fputs(", ", out);
            emit_expr(out, e->as.index.idx, filename);
            fputc(')', out);
            return;
        }

        case EX_UNARY: {
            TokenKind op = e->as.unary.op;

            if (op == TK_STAR) {
                /* Default: word dereference */
                fputs("B_DEREF(", out);
                emit_expr(out, e->as.unary.rhs, filename);
                fputc(')', out);
                return;
            }
            if (op == TK_AMP) {
                Expr *operand = e->as.unary.rhs;
                if (operand->kind == EX_UNARY && operand->as.unary.op == TK_STAR) {
                    emit_expr(out, operand->as.unary.rhs, filename);
                } else if (operand->kind == EX_INDEX) {
                    fputs("B_INDEX_ADDR(", out);
                    emit_expr(out, operand->as.index.base, filename);
                    fputs(", ", out);
                    emit_expr(out, operand->as.index.idx, filename);
                    fputc(')', out);
                } else {
                    fputs("B_ADDR(", out);
                    emit_expr(out, operand, filename);
                    fputc(')', out);
                }
                return;
            }

            if (op == TK_PLUSPLUS || op == TK_MINUSMINUS) {
                fputs(op == TK_PLUSPLUS ? "b_preinc(&(" : "b_predec(&(", out);
                emit_expr(out, e->as.unary.rhs, filename);
                fputs("))", out);
                return;
            }

            /* Use safe WNEG macro for unary negation to avoid signed overflow UB */
            if (op == TK_MINUS) {
                fputs("WNEG(", out);
                emit_expr(out, e->as.unary.rhs, filename);
                fputc(')', out);
            } else {
                fputc('(', out);
                fputs(tk_name(op), out);
                fputc('(', out);
                emit_expr(out, e->as.unary.rhs, filename);
                fputs("))", out);
            }
            return;
        }

        case EX_POST: {
            // postfix ops
            TokenKind op = e->as.post.op;
            Expr *lhs = e->as.post.lhs;
            fputs(op == TK_PLUSPLUS ? "b_postinc(&(" : "b_postdec(&(", out);
            emit_expr(out, lhs, filename);
            fputs("))", out);
            return;
        }

        case EX_BINARY: {
            TokenKind op = e->as.bin.op;
            if (op == TK_AMP || op == TK_BAR) {
                /* kbman 4.8-4.9 require sequenced left-to-right evaluation. */
                unsigned id = ++expression_id;
                fprintf(out, "({ word __b_left_%u = ", id);
                emit_expr(out, e->as.bin.lhs, filename);
                fprintf(out, "; word __b_right_%u = ", id);
                emit_expr(out, e->as.bin.rhs, filename);
                fprintf(out, "; (word)%s(__b_left_%u, __b_right_%u); })",
                        op == TK_AMP ? "WAND" : "WOR", id, id);
                return;
            }
            /* Use safe W* macros to avoid host-C undefined behavior */
            const char *wmacro = NULL;
            {
                switch (op) {
                case TK_PLUS:   wmacro = "WADD"; break;
                case TK_MINUS:  wmacro = "WSUB"; break;
                case TK_STAR:   wmacro = "WMUL"; break;
                case TK_SLASH:  wmacro = "WDIV"; break;
                case TK_PERCENT: wmacro = "WMOD"; break;
                case TK_LSHIFT: wmacro = "WSHL"; break;
                case TK_RSHIFT: wmacro = "WSHR"; break;
                case TK_AMP:    wmacro = "WAND"; break;
                case TK_BAR:    wmacro = "WOR"; break;
                default: break;
                }
            }
            if (wmacro) {
                fprintf(out, "%s(", wmacro);
                emit_expr(out, e->as.bin.lhs, filename);
                fputs(", ", out);
                emit_expr(out, e->as.bin.rhs, filename);
                fputc(')', out);
            } else {
                fputc('(', out);
                emit_expr(out, e->as.bin.lhs, filename);
                fprintf(out, " %s ", tk_name(op));
                emit_expr(out, e->as.bin.rhs, filename);
                fputc(')', out);
            }
            return;
        }

        case EX_ASSIGN: {
            TokenKind op = e->as.assign.op;
            Expr *lhs = e->as.assign.lhs;
            Expr *rhs = e->as.assign.rhs;

            // Handle relational assignments: x =< y becomes x = (x < y), etc.
            TokenKind rel_op = TK_EOF;  // invalid default
            switch (op) {
            case TK_LTEQ: rel_op = TK_LT; break;
            case TK_LEEQ: rel_op = TK_LE; break;
            case TK_GTEQ: rel_op = TK_GT; break;
            case TK_GEEQ: rel_op = TK_GE; break;
            case TK_EQEQ: rel_op = TK_EQ; break;
            case TK_NEEQ: rel_op = TK_NE; break;
            default: break;
            }
            if (rel_op != TK_EOF) {
                unsigned id = ++expression_id;
                fprintf(out, "({ word *__b_dest_%u = &(", id);
                emit_expr(out, lhs, filename);
                fprintf(out, "); word __b_rhs_%u = (", id);
                emit_expr(out, rhs, filename);
                fprintf(out, "); *__b_dest_%u = (*__b_dest_%u %s __b_rhs_%u); })",
                        id, id, tk_name(rel_op), id);
                return;
            }

            /* Capture the destination before the RHS, as the native records do. */
            unsigned id = ++expression_id;
            fprintf(out, "({ word *__b_dest_%u = &(", id);
            emit_expr(out, lhs, filename);
            fprintf(out, "); word __b_rhs_%u = (", id);
            emit_expr(out, rhs, filename);
            fputs("); ", out);
            const char *helper_name = NULL;
            switch (op) {
            case TK_PLUSEQ: helper_name = "add_assign"; break;
            case TK_MINUSEQ: helper_name = "sub_assign"; break;
            case TK_STAREQ: helper_name = "mul_assign"; break;
            case TK_SLASHEQ: helper_name = "div_assign"; break;
            case TK_PERCENTEQ: helper_name = "mod_assign"; break;
            case TK_LSHIFTEQ: helper_name = "lsh_assign"; break;
            case TK_RSHIFTEQ: helper_name = "rsh_assign"; break;
            case TK_ANDEQ: helper_name = "and_assign"; break;
            case TK_OREQ: helper_name = "or_assign"; break;
            default: break;
            }
            if (helper_name) {
                fprintf(out, "b_%s(__b_dest_%u, __b_rhs_%u); })", helper_name, id, id);
            } else {
                fprintf(out, "*__b_dest_%u %s __b_rhs_%u; })", id,
                        assignment_op_to_c(op), id);
            }
            return;
        }

        case EX_TERNARY:
            fputc('(', out);
            emit_expr(out, e->as.ternary.cond, filename);
            fputs(" ? ", out);
            emit_expr(out, e->as.ternary.true_expr, filename);
            fputs(" : ", out);
            emit_expr(out, e->as.ternary.false_expr, filename);
            fputc(')', out);
            return;

        case EX_COMMA:
            fputc('(', out);
            emit_expr(out, e->as.comma.lhs, filename);
            fputs(", ", out);
            emit_expr(out, e->as.comma.rhs, filename);
            fputc(')', out);
            return;
    }
}

void emit_ival_expr(FILE *out, Expr *e, const char *filename){
    if (e->kind == EX_VAR) {
        if (runtime_function(e->as.var) && !predefined_argv(e->as.var)) {
            fputs("B_ADDR(*__bcc_binding_cell(", out); emit_c_string(out, e->as.var); fputs("))", out);
            return;
        }
        fputs("B_ADDR(", out);
        if (predefined_argv(e->as.var)) fputs("b_argv_vector", out);
        else if (global_data_kind(e->as.var) == 2)
            fprintf(out, "__b_external_%s", get_mangled_name(e->as.var));
        else {
            emit_name(out, e->as.var);
            if (source_function(e->as.var) || global_data_kind(e->as.var) == 1) fputs("[0]", out);
        }
        fputc(')', out);
        return;
    }
    /* Other initializers use the ordinary expression emitter. */
    emit_expr(out, e, filename);
}

size_t init_list_length(Init *in) {
    if (!in || in->kind != INIT_LIST) return 0;
    return in->as.list.len;
}

// constant folding (small but useful)
int try_eval_const_expr(Expr *e, long *out) {
    if (!e) return 0;
    switch (e->kind) {
        case EX_NUM:
            *out = e->as.num;
            return 1;
        case EX_UNARY: {
            long v = 0;
            if (!try_eval_const_expr(e->as.unary.rhs, &v)) return 0;
            switch (e->as.unary.op) {
                case TK_MINUS: *out = (long)(-(unsigned long)v); return 1;
                case TK_BANG:  *out = (!v); return 1;
                default: return 0; // deref, address, increment, and decrement are not foldable here
            }
        }
        case EX_BINARY: {
            long a = 0, b = 0;
            if (!try_eval_const_expr(e->as.bin.lhs, &a)) return 0;
            if (!try_eval_const_expr(e->as.bin.rhs, &b)) return 0;
            switch (e->as.bin.op) {
                case TK_PLUS:    *out = (long)((unsigned long)a + (unsigned long)b); return 1;
                case TK_MINUS:   *out = (long)((unsigned long)a - (unsigned long)b); return 1;
                case TK_STAR:    *out = (long)((unsigned long)a * (unsigned long)b); return 1;
                case TK_SLASH:
                    if (b == 0) return 0;
                    *out = a == LONG_MIN && b == -1 ? LONG_MIN : a / b;
                    return 1;
                case TK_PERCENT:
                    if (b == 0) return 0;
                    *out = a == LONG_MIN && b == -1 ? 0 : a % b;
                    return 1;
                case TK_LT:      *out = (a <  b); return 1;
                case TK_LE:      *out = (a <= b); return 1;
                case TK_GT:      *out = (a >  b); return 1;
                case TK_GE:      *out = (a >= b); return 1;
                case TK_EQ:      *out = (a == b); return 1;
                case TK_NE:      *out = (a != b); return 1;
                case TK_AMP:     *out = a & b; return 1;
                case TK_BAR:     *out = a | b; return 1;
                case TK_BARBAR: *out = (a != 0) || (b != 0) ? 1 : 0; return 1;
                default: return 0;
            }
        }
        case EX_COMMA: {
            // fold comma by folding RHS (after folding LHS for validity)
            long tmp = 0;
            if (!try_eval_const_expr(e->as.comma.lhs, &tmp)) return 0;
            return try_eval_const_expr(e->as.comma.rhs, out);
        }
        default:
            return 0;
    }
}

// edge vectors (nested { ... } inside initializers)
size_t nested_base_len(Init *list) {
    // Nested edge vectors need a real address even if empty: reserve 1 word.
    if (!list || list->kind != INIT_LIST) return 0;
    return list->as.list.len ? list->as.list.len : 1;
}

size_t edge_words_total(Init *list) {
    // Total words needed to represent this list as a subvector, including all nested subvectors.
    if (!list || list->kind != INIT_LIST) return 0;
    size_t total = nested_base_len(list);
    for (size_t i = 0; i < list->as.list.len; i++) {
        Init *e = (Init*)list->as.list.data[i];
        if (e && e->kind == INIT_LIST) total += edge_words_total(e);
    }
    return total;
}

size_t edge_tail_words_top(Init *root) {
    // Tail words needed beyond the root list slots: sum of nested subvector allocations.
    if (!root || root->kind != INIT_LIST) return 0;
    size_t tail = 0;
    for (size_t i = 0; i < root->as.list.len; i++) {
        Init *e = (Init*)root->as.list.data[i];
        if (e && e->kind == INIT_LIST) tail += edge_words_total(e);
    }
    return tail;
}

size_t emit_edge_list_init(FILE *out, const char *arr,
                                  size_t base, Init *list,
                                  size_t cursor, int indent, const char *filename) {
    if (!list || list->kind != INIT_LIST) return cursor;
    for (size_t j = 0; j < list->as.list.len; j++) {
        Init *elem = (Init*)list->as.list.data[j];
        if (!elem) continue;

        if (elem->kind == INIT_EXPR) {
            emit_indent(out, indent);
            fprintf(out, "%s[%zu] = ", arr, base + j);
            emit_ival_expr(out, elem->as.expr, filename);
            fputs(";\n", out);
        } else if (elem->kind == INIT_LIST) {
            size_t sub_base = cursor;
            size_t sub_bl   = nested_base_len(elem);

            // parent slot gets pointer to the subvector start
            emit_indent(out, indent);
            fprintf(out, "%s[%zu] = B_ADDR(%s[%zu]);\n", arr, base + j, arr, sub_base);

            // recursively init the subvector in-place; its own tail starts after its base len
            size_t sub_cursor = sub_base + sub_bl;
            cursor = emit_edge_list_init(out, arr, sub_base, elem, sub_cursor, indent, filename);

            // ensure we advance by the full reserved size (esp. empty lists)
            size_t need_end = sub_base + edge_words_total(elem);
            if (cursor < need_end) cursor = need_end;
        }
    }
    return cursor;
}

/* B72 automatic storage belongs to the invocation, not a C block. */
static void collect_function_autos(Stmt *s, Vec *items) {
    if (!s) return;
    switch (s->kind) {
    case ST_AUTO:
        for (size_t i = 0; i < s->as.autodecl.decls.len; ++i)
            vec_push(items, s->as.autodecl.decls.data[i]);
        break;
    case ST_BLOCK:
        for (size_t i = 0; i < s->as.block.items.len; ++i)
            collect_function_autos(s->as.block.items.data[i], items);
        break;
    case ST_IF:
        collect_function_autos(s->as.ifs.then_s, items);
        collect_function_autos(s->as.ifs.else_s, items);
        break;
    case ST_WHILE: collect_function_autos(s->as.whiles.body, items); break;
    case ST_SWITCH: collect_function_autos(s->as.switch_.body, items); break;
    case ST_CASE: collect_function_autos(s->as.case_.stmt, items); break;
    case ST_LABEL: collect_function_autos(s->as.label_.stmt, items); break;
    default: break;
    }
}

static void emit_auto_storage(FILE *out, DeclItem *item, int indent, const char *filename) {
    const char *name = get_mangled_name(item->name);
    if (item->size) {
        emit_indent(out, indent);
        fprintf(out, "word __%s_store[(", name);
        emit_expr(out, item->size, filename);
        fputs(")];\n", out);
    }
    emit_indent(out, indent);
    fprintf(out, "word %s = 0;\n", name);
    if (current_word_bits == 16) {
        emit_indent(out, indent);
        fprintf(out, "(void)B_LOCAL_PTR_N(&%s, sizeof(%s));\n", name, name);
    }
}

void emit_stmt(FILE *out, Stmt *s, int indent, int is_function_body, const char *filename);

void emit_stmt(FILE *out, Stmt *s, int indent, int is_function_body, const char *filename) {
    emit_line_directive(out, s->line, filename);
    switch (s->kind) {
        case ST_EMPTY:
            emit_indent(out, indent); fputs(";\n", out); return;

        case ST_BLOCK: {
            emit_indent(out, indent); fputs("{\n", out);
            for (size_t i = 0; i < s->as.block.items.len; i++) {
                int is_last_in_function = is_function_body && (i == s->as.block.items.len - 1);
                Stmt *stmt = (Stmt*)s->as.block.items.data[i];
                if (is_last_in_function && stmt->kind == ST_EXPR) {
                    // Implicit return: last expression in function body
                    emit_line_directive(out, stmt->line, filename);
                    emit_indent(out, indent + 1);
                    fputs("return ", out);
                    emit_expr(out, stmt->as.expr.e, filename);
                    fputs(";\n", out);
                } else {
                    // Pass is_function_body to the last statement so implicit returns work in nested constructs
                    int stmt_is_function_body = is_last_in_function ? is_function_body : 0;
                    emit_stmt(out, stmt, indent + 1, stmt_is_function_body, filename);
                }
            }
            emit_indent(out, indent); fputs("}\n", out);
            return;
        }

        case ST_AUTO: {
            for (size_t i = 0; i < s->as.autodecl.decls.len; i++) {
                DeclItem *item = s->as.autodecl.decls.data[i];
                const char *name = get_mangled_name(item->name);
                if (!g_strict) emit_auto_storage(out, item, indent, filename);
                if (item->size) {
                    emit_indent(out, indent);
                    fprintf(out, "%s = B_LOCAL_PTR_N(__%s_store, sizeof(__%s_store));\n", name, name, name);
                } else if (g_strict) {
                    emit_indent(out, indent); fputs(";\n", out);
                }
            }
            return;
        }

        case ST_IF: {
            emit_indent(out, indent); fputs("if (", out);
            emit_expr(out, s->as.ifs.cond, filename);
            fputs(") {\n", out);
            int then_is_function_body = is_function_body && !s->as.ifs.else_s;
            emit_stmt(out, s->as.ifs.then_s, indent + 1, then_is_function_body, filename);
            emit_indent(out, indent); fputs("}", out);
            if (s->as.ifs.else_s) {
                fputs(" else {\n", out);
                emit_stmt(out, s->as.ifs.else_s, indent + 1, 0, filename);
                emit_indent(out, indent); fputs("}", out);
            }
            fputs("\n", out);
            return;
        }

        case ST_WHILE:
            emit_while(out, s, indent, NULL, filename);
            return;

        case ST_RETURN:
            emit_indent(out, indent); fputs("return", out);
            if (s->as.ret.val) { fputc(' ', out); emit_expr(out, s->as.ret.val, filename); }
            else fputs(" 0", out);
            fputs(";\n", out);
            return;

        case ST_EXPR:
            emit_indent(out, indent);
            if (is_function_body) {
                // Implicit return: expression in function body position
                fputs("return ", out);
            }
            emit_expr(out, s->as.expr.e, filename);
            fputs(";\n", out);
            return;

        case ST_EXTRN:
            // extrn declarations are hints for the compiler; nothing to emit
            return;
        case ST_BREAK:
            emit_indent(out, indent);
            fputs("break;\n", out);
            return;
        case ST_CONTINUE: {
            CtrlFrame *loop = g_ctrl;
            while (loop && loop->kind != CTRL_LOOP) loop = loop->prev;
            if (!loop) dief("continue outside loop");
            emit_indent(out, indent);
            fprintf(out, "goto %s;\n", loop->target);
            return;
        }

        case ST_GOTO:
            emit_indent(out, indent);
            fputs("{ word __bcc_target = ", out);
            emit_expr(out, s->as.goto_.target, filename);
            fputs(";\n", out);
            for (size_t i = 0; i < function_labels.len; i++) {
                emit_indent(out, indent + 1);
                fprintf(out, "if (__bcc_target == __bcc_label_target_%zu) goto __b_label_%zu;\n", i + 1, i + 1);
            }
            emit_indent(out, indent + 1);
            fputs("fputs(\"bcc: invalid label value\\n\", stderr); abort();\n", out);
            emit_indent(out, indent);
            fputs("}\n", out);
            return;

        case ST_SWITCH:
            emit_switch(out, s, indent, filename);
            return;

        case ST_LABEL:
            emit_indent(out, indent);
            fprintf(out, "__b_label_%d:\n", label_id(s->as.label_.name));
            emit_indent(out, indent + 1);
            fputs(";\n", out);
            emit_stmt(out, s->as.label_.stmt, indent + 1, 0, filename);
            return;

        case ST_CASE:
            // Case statements should normally be handled by switch context, but in complex
            // nesting like Duff's device, they might reach here. For now, just skip them.
            // The labels will be emitted by the switch context emitter.
            return;
    }
}

static void emit_function_body(FILE *out, Func *f, const char *filename) {
    function_labels.len = 0;
    collect_function_labels(f->body);
    fputs("{\n    B_FRAME;\n", out);
    if (f->params.len) {
        fputs("    size_t __bcc_count = __bcc_current_call ? __bcc_current_call->count : 0;\n", out);
        fprintf(out, "    if (__bcc_count < %zu) __bcc_count = %zu;\n", f->params.len, f->params.len);
        fputs("    word __bcc_parameters[__bcc_count];\n"
              "    for (size_t __bcc_i = 0; __bcc_i < __bcc_count; ++__bcc_i)\n"
              "        __bcc_parameters[__bcc_i] = __bcc_current_call && __bcc_i < __bcc_current_call->count\n"
              "            ? __bcc_current_call->arguments[__bcc_i] : 0;\n", out);
        if (current_word_bits == 16)
            fputs("    (void)B_LOCAL_PTR_N(__bcc_parameters, sizeof(__bcc_parameters));\n", out);
    }
    if (g_strict) {
        Vec locals = {0};
        collect_function_autos(f->body, &locals);
        for (size_t i = 0; i < locals.len; ++i)
            emit_auto_storage(out, locals.data[i], 1, filename);
        if (!g_compilation_arena) free(locals.data);
    }
    if (function_labels.len) {
        fputs("    static int __bcc_labels_ready;\n", out);
        for (size_t i = 0; i < function_labels.len; i++) {
            fprintf(out, "    static word __bcc_label_target_%zu;\n", i + 1);
            fprintf(out, "    static word __b_label_value_%zu;\n", i + 1);
        }
        fputs("    if (!__bcc_labels_ready) {\n", out);
        for (size_t i = 0; i < function_labels.len; i++) {
            fprintf(out, "        __bcc_label_target_%zu = __bcc_new_label();\n", i + 1);
            fprintf(out, "        __b_label_value_%zu = __bcc_label_target_%zu;\n", i + 1, i + 1);
        }
        fputs("        __bcc_labels_ready = 1;\n    }\n", out);
    }
    emit_stmt(out, f->body, 1, 1, filename);
    fputs("    return 0;\n}\n", out);
    function_labels.len = 0;
}

/* Register backing storage before an initializer can take an interior address. */
/* All B external data is an array. The name denotes its first cell;
   unlike a vector, a multiword simple definition has no pointer cell. */
static size_t vector_extent(ExternItem *item) {
    size_t count = item->as.var.init && item->as.var.init->kind == INIT_LIST
        ? init_list_length(item->as.var.init) : 0;
    long bound = item->as.var.bound_const;
    if (item->as.var.bound && bound > 0 && (size_t)bound > count)
        count = (size_t)bound;
    return count;
}

static size_t global_words(ExternItem *item) {
    if (item->as.var.vkind != EXTVAR_BLOB) return 1;
    size_t base = item->as.var.init && item->as.var.init->kind == INIT_LIST
        ? init_list_length(item->as.var.init) : 1;
    size_t tail = edge_tail_words_top(item->as.var.init);
    return base + tail ? base + tail : 1;
}

static void emit_function_prototypes(FILE *out, Program *prog) {
    for (size_t i = 0; i < external_calls.len; ++i) {
        fputs("extern word ", out);
        emit_name(out, external_calls.data[i]);
        fputs("[];\n", out);
    }
    emit_known_external_function_prototypes(out, prog);
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = prog->tops.data[i];
        if (t->kind != TOP_FUNC) continue;
        Func *f = t->as.fn;
        fputs("word ", out); emit_name(out, f->name); fputs("[1];\n", out);
        fputs("static word ", out); emit_function_body_name(out, f->name); fputc('(', out);
        fputs("void", out);
        fputs(");\n", out);
    }
}

static void emit_global_declarations(FILE *out, Program *prog, const char *filename) {
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = prog->tops.data[i];
        if (t->kind == TOP_GAUTO) {
            emit_stmt(out, t->as.gauto, 0, 0, filename);
            continue;
        }
        if (t->kind != TOP_EXTERN_DEF && t->kind != TOP_EXTERN_DECL) continue;
        ExternItem *item = t->as.ext_def;
        const char *name = get_mangled_name(item->name);
        if (t->kind == TOP_EXTERN_DECL) {
            int kind = global_data_kind(item->name);
            if (!kind) continue;
            if (item->is_macro_external) {
                fprintf(out, "#ifndef %s\nextern word %s[];\n#define __b_external_%s (%s[0])\n#else\n#define __b_external_%s (%s)\n#endif\n",
                        item->name, name, name, name, name, item->name);
            } else fprintf(out, "extern word %s[];\n", name);
            continue;
        }
        fprintf(out, "%sword %s[%zu];\n", item->is_implicit_static ? "static " : "", name, global_words(item));
        if (item->as.var.vkind == EXTVAR_VECTOR) {
            size_t total = vector_extent(item) + edge_tail_words_top(item->as.var.init);
            fprintf(out, "static word __%s_store[%zu];\n", name, total ? total : 1);
        }
    }
}

static void emit_global_initializers(FILE *out, Program *prog, const char *filename) {
    /* Register every module's complete objects before any address initializer
       runs. Otherwise a forward reference could register only the first word. */
    if (current_word_bits == 16) {
        fputs("static void __attribute__((constructor(101))) __b_register_globals(void) {\n", out);
        for (size_t i = 0; i < prog->tops.len; i++) {
            Top *t = prog->tops.data[i];
            if (t->kind == TOP_FUNC) {
                const char *name = get_mangled_name(t->as.fn->name);
                fprintf(out, "    (void)B_PTR_N(%s, sizeof(%s));\n", name, name);
                continue;
            }
            if (t->kind != TOP_EXTERN_DEF) continue;
            ExternItem *item = t->as.ext_def;
            const char *name = get_mangled_name(item->name);
            fprintf(out, "    (void)B_PTR_N(%s, sizeof(%s));\n", name, name);
            if (item->as.var.vkind == EXTVAR_VECTOR)
                fprintf(out, "    (void)B_PTR_N(__%s_store, sizeof(__%s_store));\n", name, name);
        }
        fputs("}\n", out);
    }
    fputs("static void __attribute__((constructor(102))) __bcc_bind_functions(void) {\n", out);
    for (size_t i = 0; i < prog->tops.len; ++i) {
        Top *t = prog->tops.data[i];
        if (t->kind != TOP_FUNC) continue;
        fputs("    ", out); emit_function_cell(out, t->as.fn->name);
        fputs(" = B_FUNCTION(", out); emit_function_body_name(out, t->as.fn->name);
        fputs(");\n", out);
        fprintf(out, "    static struct __bcc_source_function __bcc_function_%zu = {(void*)", i);
        emit_function_body_name(out, t->as.fn->name);
        fprintf(out, ", 0, 0};\n    __bcc_register_function(&__bcc_function_%zu);\n", i);
        fprintf(out, "    static struct __bcc_library_binding __bcc_binding_%zu = {", i);
        emit_c_string(out, t->as.fn->name);
        fputs(", ", out); emit_name(out, t->as.fn->name);
        fprintf(out, ", 0, 0};\n    __bcc_register_binding(&__bcc_binding_%zu);\n", i);
    }
    for (size_t i = 0; i < prog->tops.len; ++i) {
        Top *t = prog->tops.data[i];
        if (t->kind != TOP_EXTERN_DEF || t->as.ext_def->is_implicit_static) continue;
        const char *name = t->as.ext_def->name;
        fprintf(out, "    static struct __bcc_library_binding __bcc_data_%zu = {", i);
        emit_c_string(out, name); fputs(", ", out); emit_name(out, name);
        fprintf(out, ", 0, 0};\n    __bcc_register_binding(&__bcc_data_%zu);\n", i);
    }
    fputs("}\n", out);
    fputs("static void __b_initialize_globals(void) {\n", out);
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = prog->tops.data[i];
        if (t->kind != TOP_EXTERN_DEF) continue;
        ExternItem *item = t->as.ext_def;
        const char *name = get_mangled_name(item->name);
        Init *in = item->as.var.init;
        if (item->as.var.vkind == EXTVAR_VECTOR) {
            fprintf(out, "    %s[0] = B_PTR_N(__%s_store, sizeof(__%s_store));\n", name, name, name);
            if (in && in->kind == INIT_LIST) {
                char *store = fmt("__%s_store", name);
                emit_edge_list_init(out, store, 0, in, vector_extent(item), 1, filename);
            }
        } else if (in && in->kind == INIT_LIST) {
            emit_edge_list_init(out, name, 0, in, init_list_length(in), 1, filename);
        } else if (in && in->kind == INIT_EXPR) {
            fprintf(out, "    %s[0] = ", name);
            emit_ival_expr(out, in->as.expr, filename);
            fputs(";\n", out);
        }
    }
    fputs("}\n"
          "static struct __bcc_initializer __bcc_module = {__b_initialize_globals, 0, 0};\n"
          "static void __attribute__((constructor(102))) __bcc_register_module(void) {\n"
          "    __bcc_register_initializer(&__bcc_module);\n"
          "}\n\n", out);
}

// Forward declaration for assembly emitter

void emit_program_c(FILE *out, Program *prog, const char *filename, int byteptr, int no_line, int word_bits) {
    current_program = prog;
    current_byteptr = byteptr;
    current_word_bits = word_bits;
    external_calls = (Vec){0};
    string_pool.data = NULL;
    string_pool.len = 0;
    string_pool.cap = 0;

    // Clear name mangling map for fresh compilation
    clear_name_map();

    collect_strings_program(prog);
    if (g_use_curses) fputs("#define BCC_USE_CURSES 1\n", out);
    fputs(
        "#define _DEFAULT_SOURCE 1\n"
        "#define _XOPEN_SOURCE 700\n"
        "#define _POSIX_C_SOURCE 200809L\n"
        "#include <stdio.h>\n"
        "#include <stdlib.h>\n"
        "#include <stdint.h>\n"
        "#include <inttypes.h>\n"
        "#include <stdarg.h>\n"
        "#include <string.h>\n"
        "#include <time.h>\n"
        "#include <unistd.h>\n"
        "#include <sys/stat.h>\n"
        "#include <sys/types.h>\n"
        "#include <fcntl.h>\n"
        "#include <unistd.h>\n"
        "#include <sys/wait.h>\n"
        "#include <signal.h>\n"
        "#include <termios.h>\n"
        "#include <sys/ioctl.h>\n"
        "#include <ctype.h>\n"
        "#include <errno.h>\n"
        "#include <dlfcn.h>\n"
        "#include <math.h>\n"
        "#include <stddef.h>\n"
        "#ifdef BCC_USE_CURSES\n"
        "#include <ncurses.h>\n"
        "#include <panel.h>\n"
        "#endif\n"
        "\n"
        "/* Undefine common macros that might conflict with B variable names */\n"
        "#undef TRUE\n"
        "#undef FALSE\n"
        "#undef TCSAFLUSH\n"
        "#undef FIONREAD\n"
        "#undef TIOCGWINSZ\n"
        "\n"
        "typedef intptr_t  word;\n"
        "typedef uintptr_t uword;\n"
        "\n"
        "/* Endianness check: char()/lchar() in B_BYTEPTR=0 mode pack bytes with\n"
        " * byte 0 at the LSB (PDP-11/little-endian convention). The shift-based\n"
        " * implementation works on word VALUES so it's consistent across architectures,\n"
        " * but string literals compiled on one endianness may look wrong on another.\n"
        " * Warn if running on big-endian to alert users to potential issues.\n"
        " */\n"
        "#if !defined(__BYTE_ORDER__) || __BYTE_ORDER__ != __ORDER_LITTLE_ENDIAN__\n"
        "  #if !B_BYTEPTR\n"
        "    #warning \"B_BYTEPTR=0 mode uses little-endian byte packing; results may differ on big-endian hosts\"\n"
        "  #endif\n"
        "#endif\n"
        "\n"
        "/*\n"
        "  Pointer model:\n"
        "    B_BYTEPTR=1  -> pointers are byte addresses; subscripts still index words\n"
        "    B_BYTEPTR=0  -> pointers are word addresses: E1[E2]==*(E1+E2)\n"
        "*/\n",
        out
    );
    fprintf(out, "#define __bcc_strict_runtime %d\n", g_strict ? 1 : 0);
    fprintf(out, "#define B_BYTEPTR %d\n", byteptr ? 1 : 0);
    fprintf(out, "#define WORD_BITS %d\n", word_bits);
    fputs(
        "/*\n"
        "  Word size emulation:\n"
        "    WORD_BITS=0   -> wrap at the host pointer width\n"
        "    WORD_BITS=16  -> wrap arithmetic like PDP-11 16-bit words\n"
        "    WORD_BITS=32  -> wrap arithmetic at 32 bits\n"
        "  WVAL(x) sign-extends to word width after masking.\n"
        "*/\n"
        "#if WORD_BITS == 16\n"
        "  #define WORD_MASK 0xFFFFU\n"
        "  #define WVAL(x) ((word)(int16_t)((x) & WORD_MASK))\n"
        "  #define SHIFT_MASK 15\n"
        "#elif WORD_BITS == 32\n"
        "  #define WORD_MASK 0xFFFFFFFFU\n"
        "  #define WVAL(x) ((word)(int32_t)((x) & WORD_MASK))\n"
        "  #define SHIFT_MASK 31\n"
        "#else\n"
        "  #define WORD_MASK (~(uword)0)\n"
        "  #define WVAL(x) ((word)(x))\n"
        "  #define SHIFT_MASK ((int)(sizeof(word)*8 - 1))\n"
        "#endif\n"
        "\n"
        "/*\n"
        " * Safe arithmetic macros - avoid host-C undefined behavior:\n"
        " *   - All arithmetic done in unsigned to prevent signed overflow UB\n"
        " *   - Shift counts masked to valid range to prevent shift >= width UB\n"
        " *   - Results wrapped with WVAL() for proper word semantics\n"
        " */\n"
        "#define WADD(a,b) WVAL((uword)(a) + (uword)(b))\n"
        "#define WSUB(a,b) WVAL((uword)(a) - (uword)(b))\n"
        "#define WMUL(a,b) WVAL((uword)(a) * (uword)(b))\n"
        "#define WDIV(a,b) __b_word_div((a),(b))\n"
        "#define WMOD(a,b) __b_word_mod((a),(b))\n"
        "#define WSHL(a,n) __b_word_shl((a),(n))\n"
        "#define WSHR(a,n) __b_word_shr((a),(n))\n"
        "#define WAND(a,b) WVAL((uword)(a) & (uword)(b))\n"
        "#define WOR(a,b)  WVAL((uword)(a) | (uword)(b))\n"
        "#define WXOR(a,b) WVAL((uword)(a) ^ (uword)(b))\n"
        "#define WNEG(a)   WVAL(-(uword)(a))\n"
        "\n",
        out
    );
    /* Embed the same address translator used by the shared runtime. */
    {
        char *path = fmt("%s/btarget.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        /* Inline runtimes in different translation units share one address map. */
        fputs("#define B_TARGET_DEFINE\n#define B_TARGET_STORAGE __attribute__((common))\n", out);
        fwrite(header, 1, length, out);
        fputs("\n", out);
        free(header);
    }
    {
        char *path = fmt("%s/binit.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        fputs("#define B_INIT_DEFINE\n#define B_INIT_STORAGE __attribute__((common))\n", out);
        fwrite(header, 1, length, out);
        fputc('\n', out);
        free(header);
    }
    {
        char *path = fmt("%s/bcall.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        fputs("#define B_CALL_DEFINE\n#define B_CALL_STORAGE __attribute__((common))\n", out);
        fwrite(header, 1, length, out);
        fputc('\n', out);
        free(header);
        if (!g_compilation_arena) free(path);
    }

    {
        char *path = fmt("%s/bunix.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        fwrite(header, 1, length, out);
        fputc('\n', out);
        free(header);
    }
    fputs(
"static void __b_init(void) {\n"
"    if (!__bcc_runtime_initialized) {\n"
"        setvbuf(stdout, NULL, _IONBF, 0);\n"
"        __bcc_runtime_initialized = 1;\n"
"    }\n"
"    __bcc_run_initializers();\n"
"}\n"
"int b_rd_fd __attribute__((weak)) = 0;\n#define rd_fd b_rd_fd\n"
"int b_wr_fd __attribute__((weak)) = 1;\n#define wr_fd b_wr_fd\n"
"word b_rd_unit __attribute__((weak)) = 0;\n#define rd_unit b_rd_unit\n"
"word b_wr_unit __attribute__((weak)) = (word)-1;\n#define wr_unit b_wr_unit\n"
"static void __b_sync_rd(void){\n"
"    if (rd_unit < 0) {\n"
"        if (rd_fd != 0 && rd_fd > 2) close(rd_fd);\n"
"        rd_fd = 0;\n"
"    } else {\n"
"        rd_fd = __bcc_unix_fd_valid(rd_unit) ? (int)rd_unit : -1;\n"
"    }\n"
"}\n"
"static void __b_sync_wr(void){\n"
"    if (wr_unit < 0) {\n"
"        if (wr_fd != 1 && wr_fd > 2) close(wr_fd);\n"
"        wr_fd = 1;\n"
"    } else {\n"
"        wr_fd = __bcc_unix_fd_valid(wr_unit) ? (int)wr_unit : -1;\n"
"    }\n"
"}\n"
"static word b_print(word x){\n"
"    __b_sync_wr();\n"
"    char buf[64];\n"
"    int n = snprintf(buf, sizeof(buf), \"%\" PRIdPTR \"\\n\", (intptr_t)x);\n"
"    if (n > 0) (void)write(wr_fd, buf, (size_t)n);\n"
"    return x;\n"
"}\n"
        "\n"
"static word b_putchar(word x){\n"
"    __b_sync_wr();\n"
"    unsigned char bytes[2] = {(unsigned char)((uword)x >> 8), (unsigned char)x};\n"
"    size_t start = bytes[0] ? 0 : 1;\n"
"    (void)write(wr_fd, bytes + start, 2 - start);\n"
"    return x;\n"
"}\n"
"static word b_getchar(void){ __b_sync_rd(); unsigned char c; ssize_t n = read(rd_fd, &c, 1); if (n == 1) return (word)c; if (rd_fd != 0) { close(rd_fd); rd_fd = 0; rd_unit = -1; return b_getchar(); } return (word)004; }\n"
"static word b_exit(word code){ exit((int)code); return 0; }\n"
"static word b_abort(void){ abort(); return 0; }\n"
"static word b_free(word p){ void *host = B_CPTR(p); B_FORGET(host); free(host); return 0; }\n"
        "\n"
        "/* Sign-extend 16-bit value to full word size. Used by 16-bit B programs on 64-bit hosts. */\n"
        "static word sx64(word x){\n"
        "    return (word)(int16_t)(x & 0xFFFF);\n"
        "}\n"
        "\n"
        "/* Command line argument support */\n"
        "int __b_argc __attribute__((common));\n"
        "char **__b_argv __attribute__((common));\n"
        "\n"
        "/* argv strings converted to B strings (packed words, 004 terminator) */\n"
        "word *__b_argvb __attribute__((common));\n"
        "word b_argv_vector __attribute__((common));\n"
        "\n"
        "static void __b_setargs(int argc, char **argv);\n"
        "static word b_argc(void);\n"
"static word b_argv(word i);\n"
"\n"
"/* Command line reread buffer */\n"
"static word b_reread(void);\n"
        "\n"
        "/* Helper functions for complex lvalue operations (avoid GNU C extensions) */\n"
        "/* All use safe W* macros to avoid host-C undefined behavior */\n"
        "static word b_preinc(word *p) { return (*p = WADD(*p, 1)); }\n"
        "static word b_predec(word *p) { return (*p = WSUB(*p, 1)); }\n"
        "static word b_postinc(word *p) { word old = WVAL(*p); *p = WADD(*p, 1); return old; }\n"
        "static word b_postdec(word *p) { word old = WVAL(*p); *p = WSUB(*p, 1); return old; }\n"
        "static word b_add_assign(word *p, word v) { return (*p = WADD(*p, v)); }\n"
        "static word b_sub_assign(word *p, word v) { return (*p = WSUB(*p, v)); }\n"
        "static word b_mul_assign(word *p, word v) { return (*p = WMUL(*p, v)); }\n"
        "static word b_div_assign(word *p, word v) { return (*p = WDIV(*p, v)); }\n"
        "static word b_mod_assign(word *p, word v) { return (*p = WMOD(*p, v)); }\n"
        "static word b_lsh_assign(word *p, word v) { return (*p = WSHL(*p, v)); }\n"
        "static word b_rsh_assign(word *p, word v) { return (*p = WSHR(*p, v)); }\n"
        "static word b_and_assign(word *p, word v) { return (*p = WAND(*p, v)); }\n"
        "static word b_or_assign(word *p, word v) { return (*p = WOR(*p, v)); }\n"
        "static word b_xor_assign(word *p, word v) { return (*p = WXOR(*p, v)); }\n"
        "\n"
        "static word b_alloc(word nwords){\n"
        "    nwords = WVAL(nwords);\n"
        "    if (nwords < 0 || (uword)nwords > SIZE_MAX / sizeof(word)) {\n"
        "        fprintf(stderr, \"alloc: invalid size\\n\"); exit(1);\n"
        "    }\n"
        "    size_t bytes = nwords ? (size_t)nwords * sizeof(word) : sizeof(word);\n"
        "    void *p = malloc(bytes);\n"
        "    if (!p) { fprintf(stderr, \"alloc: out of memory\\n\"); exit(1); }\n"
        "    return B_PTR_N(p, bytes);\n"
        "}\n"
        "\n"
        "/* Host B runtime functions and compatibility helpers */\n"
        "/* String manipulation functions */\n"
        "static inline word b_load(word addr){ return B_DEREF(addr); }\n"
        "static inline void b_store(word addr, word v){ B_DEREF(addr) = WVAL(v);\n"
        "}\n"
        "\n"
        "/* B string access - byte packing within words.\n"
        " *\n"
        " * In B_BYTEPTR=0 mode, bytes are packed into words with byte 0 at the LSB.\n"
        " * This matches PDP-11 (little-endian) conventions. The shift-based approach\n"
        " * operates on word VALUES (not memory layout), making it consistent across\n"
        " * architectures: char(s,0) always returns the least-significant byte of the\n"
        " * word at address s, regardless of host endianness.\n"
        " *\n"
        " * Note: This only works correctly when ALL byte access goes through char()/lchar().\n"
        " * Mixing direct memory access (like C's *(char*)ptr) with B word operations will\n"
        " * give different results on big-endian hosts.\n"
        " */\n"
        "static word b_char(word s, word i){\n"
        "#if B_BYTEPTR && WORD_BITS != 16\n"
        "    const unsigned char *p = (const unsigned char*)B_CPTR(s);\n"
        "    return (word)p[(size_t)i];\n"
        "#else\n"
        "    const uword W = (uword)B_WORD_BYTES;\n"
        "    uword wi = (uword)i / W;\n"
        "    uword bi = (uword)i % W;\n"
        "    uword w  = (uword)B_INDEX(s, wi);\n"
        "    return (word)((w >> (bi * 8)) & 0xFF);\n"
        "#endif\n"
        "}\n"
        "\n"
        "static word b_lchar(word s, word i, word c){\n"
        "#if B_BYTEPTR && WORD_BITS != 16\n"
        "    unsigned char *p = (unsigned char*)B_CPTR(s);\n"
        "    p[(size_t)i] = (unsigned char)(c & 0xFF);\n"
        "    return c;\n"
        "#else\n"
        "    const uword W = (uword)B_WORD_BYTES;\n"
        "    uword wi = (uword)i / W;\n"
        "    uword bi = (uword)i % W;\n"
        "\n"
        "    word addr = B_ADDR(B_INDEX(s, wi));\n"
        "    uword w   = (uword)b_load(addr);\n"
        "\n"
        "    uword mask = (uword)0xFF << (bi * 8);\n"
        "    w = (w & ~mask) | (((uword)c & 0xFF) << (bi * 8));\n"
        "\n"
        "#if WORD_BITS == 32\n"
        "    B_DEREF(addr) = (word)w;\n"
        "#else\n"
        "    b_store(addr, (word)w);\n"
        "#endif\n"
        "    return c;\n"
        "#endif\n"
        "}\n"
        "\n"
        "/* Command line argument support implementation */\n"
"static word __b_pack_cstr(const char *s){\n"
"    size_t n = strlen(s);                 /* bytes, excluding NUL */\n"
"    size_t W = B_WORD_BYTES;              /* bytes per word */\n"
"    size_t total = n + 1;                 /* +1 for 004 terminator */\n"
"    size_t words = (total + W - 1) / W;\n"
        "\n"
        "    word bp = b_alloc((word)words);       /* B pointer to word storage */\n"
        "\n"
        "    /* write bytes into the B string using lchar (handles packing for B_BYTEPTR=0) */\n"
        "    for (size_t i = 0; i < n; i++){\n"
        "        b_lchar(bp, (word)i, (word)(unsigned char)s[i]);\n"
        "    }\n"
"    b_lchar(bp, (word)n, (word)004);\n"
"    return bp;\n"
"}\n"
"\n"
"static void __b_bstr_to_cstr(word s, char *buf, size_t max){\n"
"    size_t i = 0;\n"
"    while (i + 1 < max) {\n"
"        word ch = b_char(s, (word)i);\n"
"        if (ch == 004 || ch == 0) break;\n"
"        buf[i++] = (char)(ch & 0xFF);\n"
"    }\n"
"    buf[i] = 0;\n"
"}\n"
"\n"
"/* Convert a B string (004-terminated) into a temporary NUL-terminated C string */\n"
"static const char *__b_cstr(word s){\n"
"    static char *slots[4];\n"
"    static size_t caps[4];\n"
"    static int next = 0;\n"
"\n"
"    if (s == 0) return \"\";\n"
"\n"
"    size_t len = 0;\n"
"    for (;; len++) {\n"
"        word ch = b_char(s, (word)len);\n"
"        if (ch == 004 || ch == 0) break;\n"
"    }\n"
"\n"
"    int idx = next;\n"
"    next = (next + 1) & 3; /* simple ring buffer to survive multiple args */\n"
"\n"
"    size_t need = len + 1;\n"
"    if (need > caps[idx]) {\n"
"        size_t ncap = need < 64 ? 64 : need;\n"
"        char *nb = (char*)realloc(slots[idx], ncap);\n"
"        if (!nb) { fprintf(stderr, \"cstr: out of memory\\n\"); exit(1); }\n"
"        slots[idx] = nb;\n"
"        caps[idx] = ncap;\n"
"    }\n"
"\n"
"    for (size_t i = 0; i < len; i++) slots[idx][i] = (char)(b_char(s, (word)i) & 0xFF);\n"
"    slots[idx][len] = 0;\n"
"    return slots[idx];\n"
"}\n"
"\n"
"/* Duplicate a B string into a freshly allocated C string */\n"
"static char *__b_dup_bstr(word s){\n"
"    size_t cap = 64;\n"
"    char *buf = (char*)malloc(cap);\n"
"    if (!buf) { fprintf(stderr, \"system: out of memory\\n\"); exit(1); }\n"
"\n"
"    size_t i = 0;\n"
"    for (;;) {\n"
"        word ch = b_char(s, (word)i);\n"
"        if (ch == 004 || ch == 0) break;\n"
"        if (i + 1 >= cap) {\n"
"            size_t ncap = cap * 2;\n"
"            char *nbuf = (char*)realloc(buf, ncap);\n"
"            if (!nbuf) { free(buf); fprintf(stderr, \"system: out of memory\\n\"); exit(1); }\n"
"            buf = nbuf;\n"
"            cap = ncap;\n"
"        }\n"
"        buf[i++] = (char)(ch & 0xFF);\n"
"    }\n"
"    buf[i] = 0;\n"
"    return buf;\n"
"}\n"
        "\n"
        "static void __b_setargs(int argc, char **argv){\n"
        "    __b_argc = argc;\n"
        "    __b_argv = argv;\n"
        "\n"
        "    __b_argvb = (word*)malloc(sizeof(word) * ((size_t)argc + 1));\n"
        "    if (!__b_argvb) { fprintf(stderr, \"argv: out of memory\\n\"); exit(1); }\n"
        "\n"
        "    word *vector = (word*)malloc(sizeof(word) * ((size_t)argc + 1));\n"
        "    if (!vector) { fprintf(stderr, \"argv: out of memory\\n\"); exit(1); }\n"
        "    vector[0] = WVAL(argc);\n"
        "    for (int i = 0; i < argc; i++){\n"
        "        __b_argvb[i] = __b_pack_cstr(argv[i]);\n"
        "        vector[i+1] = __b_pack_cstr(argv[i]);\n"
        "        b_lchar(vector[i+1], (word)strlen(argv[i]), 0);\n"
        "    }\n"
        "    b_argv_vector = B_PTR_N(vector, sizeof(word) * ((size_t)argc + 1));\n"
        "}\n"
        "static word __b_argvalues(void) {\n"
        "    return __b_argc ? B_PTR_N(__b_argvb, sizeof(word) * (size_t)__b_argc) : 0;\n"
        "}\n"
        "\n"
        "static word b_argc(void) { return (word)__b_argc; }\n"
        "\n"
"static word b_argv(word i) {\n"
"    if (i < 0 || i >= __b_argc) return 0;\n"
"    return __b_argvb[i];\n"
"}\n"
"\n"
"static word b_reread(void) {\n"
"    if (__b_argc <= 1) return 0;\n"
"\n"
"    /* A pipe can block before its reader starts. Stage the replay in an\n"
"       anonymous seekable file instead, preserving empty argument fields. */\n"
"    FILE *stream = tmpfile();\n"
"    if (!stream) {\n"
"        fprintf(stderr, \"reread: cannot create replay file\\n\");\n"
"        exit(1);\n"
"    }\n"
"    for (int i = 0; i < __b_argc; ++i) {\n"
"        size_t length = strlen(__b_argv[i]);\n"
"        if (fwrite(__b_argv[i], 1, length, stream) != length ||\n"
"            fputc(i + 1 < __b_argc ? ' ' : '\\n', stream) == EOF)\n"
"            goto failed;\n"
"    }\n"
"    if (fflush(stream) != 0 || fseek(stream, 0, SEEK_SET) != 0) goto failed;\n"
"    int descriptor = dup(fileno(stream));\n"
"    if (descriptor < 0) goto failed;\n"
"    fclose(stream);\n"
"    __b_sync_rd();\n"
"    if (rd_fd != 0) close(rd_fd);\n"
"    rd_fd = descriptor;\n"
"    rd_unit = (word)descriptor;\n"
"    return 0;\n"
"\n"
"failed:\n"
"    fclose(stream);\n"
"    fprintf(stderr, \"reread: cannot stage command line\\n\");\n"
"    exit(1);\n"
"}\n"
"\n"
        "/* I/O functions */\n"
"static word b_getchr(void) {\n"
"    __b_sync_rd();\n"
"    unsigned char c;\n"
"    ssize_t n = read(rd_fd, &c, 1);\n"
"    if (n == 1) return (word)c;\n"
"    if (rd_fd != 0) {\n"
"        close(rd_fd);\n"
"        rd_fd = 0;\n"
"        rd_unit = -1;\n"
"        return b_getchr();\n"
"    }\n"
"    return (word)004; /* Return *e on EOF */\n"
"}\n"
"static word b_putchr(word w) {\n"
"    __b_sync_wr();\n"
"    unsigned char c = (unsigned char)(w & 0xFF);\n"
"    (void)write(wr_fd, &c, 1);\n"
"    return w;\n"
"}\n"
"static word b_putstr(word s) {\n"
"    __b_sync_wr();\n"
"    word i = 0;\n"
"    for (;;) {\n"
"        word ch = __bcc_library_call2(\"char\", b_char, s, i++);\n"
"        if (ch == 004 || (!__bcc_strict_runtime && ch == 0)) break;\n"
"        __bcc_library_call1(\"putchar\", b_putchar, ch);\n"
        "    }\n"
        "    return s;\n"
        "}\n"
"static word b_getstr(word buf) {\n"
"    word i = 0;\n"
"    for (;;) {\n"
"        word c = __bcc_library_call0(\"getchar\", b_getchar);\n"
"        if (c == 004 || c == '\\n' || (!__bcc_strict_runtime && c == '\\r')) break;\n"
"        __bcc_library_call3(\"lchar\", b_lchar, buf, i++, c);\n"
"    }\n"
"    __bcc_library_call3(\"lchar\", b_lchar, buf, i, 004);\n"
"    return __bcc_strict_runtime ? i : buf;\n"
"}\n"
"static word b_flush(void){\n"
"    __b_sync_wr();\n"
"    if (wr_fd == 1) {\n"
"        fflush(stdout);\n"
"    } else {\n"
"        fsync(wr_fd);\n"
"    }\n"
        "    return 0;\n"
        "}\n"
        "\n"
        "#include <stdarg.h>\n"
        "\n"
        "", out);
    {
        char *path = fmt("%s/bformat.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        fputs("#define __bcc_format_linkage static\n", out);
        fwrite(header, 1, length, out);
        fputc('\n', out);
        free(header);
    }
    fputs(
        "/* File I/O functions - with actual implementations */\n"
        "#include <fcntl.h>\n"
"static word b_open(word name, word mode){\n"
"    const char *p = __b_cstr(name);\n"
"    int flags = (mode == 0) ? O_RDONLY : O_WRONLY;\n"
"    return (word)open(p, flags);\n"
"}\n"
"static word b_openr(word fd, word name){\n"
"    return __bcc_unix_redirect(fd, fd < 0 ? \"\" : __b_cstr(name), O_RDONLY,\n"
"                               0, &rd_fd, &rd_unit);\n"
"}\n"
"static word b_openw(word fd, word name){\n"
"    return __bcc_unix_redirect(fd, fd < 0 ? \"\" : __b_cstr(name),\n"
"                               O_WRONLY | O_CREAT | O_TRUNC, 1, &wr_fd, &wr_unit);\n"
"}\n"
"static word b_close(word fd) {\n"
"    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
"    int cfd = (int)fd;\n"
"    word r = (word)close(cfd);\n"
"    if (r == 0) {\n"
"        if (cfd == rd_fd || cfd == rd_unit) { rd_fd = 0; rd_unit = -1; }\n"
"        if (cfd == wr_fd || cfd == wr_unit) { wr_fd = 1; wr_unit = -1; }\n"
"    }\n"
"    return r;\n"
"}\n"
"static word b_read(word fd, word buf, word n) {\n"
"    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
"    if (!__bcc_unix_io_buffer_valid(buf, n)) return -1;\n"
"#if WORD_BITS == 16\n"
"    unsigned char *bytes = malloc(n ? (size_t)n : 1);\n"
"    if (!bytes) return -1;\n"
"    ssize_t count = read((int)fd, bytes, (size_t)n);\n"
"    for (ssize_t i = 0; i < count; i++) b_lchar(buf, (word)i, bytes[i]);\n"
"    free(bytes);\n"
"    return WVAL(count);\n"
"#else\n"
"    char *p = (char*)B_CPTR(buf);\n"
"    return (word)read((int)fd, p, (size_t)n);\n"
"#endif\n"
"}\n"
"static word b_write(word fd, word buf, word n) {\n"
"    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
"    if (!__bcc_unix_io_buffer_valid(buf, n)) return -1;\n"
"#if WORD_BITS == 16\n"
"    unsigned char *bytes = malloc(n ? (size_t)n : 1);\n"
"    if (!bytes) return -1;\n"
"    for (word i = 0; i < n; i++) bytes[i] = (unsigned char)b_char(buf, i);\n"
"    ssize_t count = write((int)fd, bytes, (size_t)n);\n"
"    free(bytes);\n"
"    return WVAL(count);\n"
"#else\n"
"    return (word)write((int)fd, B_CPTR(buf), (size_t)n);\n"
"#endif\n"
"}\n"
        "static word b_creat(word name, word mode) {\n"
        "    const char *p = __b_cstr(name);\n"
        "    return (word)creat(p, __bcc_unix_mode(mode, 0));\n"
        "}\n"
        "static word b_seek(word fd, word offset, word whence) {\n"
        "    return __bcc_unix_seek(fd, offset, whence);\n"
        "}\n"
        "\n"
        "/* Process control functions - with actual implementations */\n"
        "static word b_fork(void) {\n"
        "    return (word)fork();\n"
        "}\n"
        "static word __b_wait_status;\n"
        "\n"
        "static word b_wait(void) {\n"
        "    int st = 0;\n"
        "    pid_t pid = wait(&st);\n"
        "    __b_wait_status = (word)st;\n"
        "    return (word)pid;\n"
        "}\n"
"/* B72 section 8 passes exactly count argument strings, including arg0. */\n"
"static word b_execv(word path, word argv, word count) {\n"
"    if (count < 0 || count > 255 || !__bcc_unix_words_valid(argv, (size_t)count)) return -1;\n"
"    char *name = __b_dup_bstr(path);\n"
"    if (!name) return -1;\n"
"    char *arguments[256];\n"
"    size_t n = (size_t)count, i = 0;\n"
"    for (; i < n; i++) {\n"
"        word value = B_INDEX(argv, i);\n"
"        if (!value) break;\n"
"        arguments[i] = __b_dup_bstr(value);\n"
"        if (!arguments[i]) break;\n"
"    }\n"
"    if (i == n) {\n"
"        arguments[n] = NULL;\n"
"        execv(name, arguments);\n"
"    }\n"
"    while (i) free(arguments[--i]);\n"
"    free(name);\n"
"    return -1;\n"
"}\n"
"\n"
"static word b_execl(word path, ...) {\n"
"    char *name = __b_dup_bstr(path);\n"
"    if (!name) return -1;\n"
"    char *arguments[256];\n"
"    size_t n = 0;\n"
"    int complete = 0;\n"
"    va_list ap;\n"
"    va_start(ap, path);\n"
"    while (n < 255) {\n"
"        word value = va_arg(ap, word);\n"
"        if (!value) { complete = 1; break; }\n"
"        arguments[n] = __b_dup_bstr(value);\n"
"        if (!arguments[n]) break;\n"
"        n++;\n"
"    }\n"
"    va_end(ap);\n"
"    if (complete) {\n"
"        arguments[n] = NULL;\n"
"        execv(name, arguments);\n"
"    }\n"
"    while (n) free(arguments[--n]);\n"
"    free(name);\n"
"    return -1;\n"
"}\n"
"\n"
"static word b_system(word cmd) {\n"
"    /* Split arguments without invoking a shell or expanding their contents. */\n"
"    char *line = __b_dup_bstr(cmd);\n"
"    if (!line) return -1;\n"
"    char *argv[128];\n"
"    size_t argc = 0;\n"
"    char *p = line, *q = line;\n"
"    while (*p) {\n"
"        while (*p && isspace((unsigned char)*p)) p++;\n"
"        if (!*p) break;\n"
"        if (argc + 1 >= sizeof(argv)/sizeof(argv[0])) { free(line); return -1; }\n"
"        argv[argc++] = q;\n"
"        int quote = 0;\n"
"        while (*p && (quote || !isspace((unsigned char)*p))) {\n"
"            unsigned char c = (unsigned char)*p++;\n"
"            if (c == '\\\\' && quote != '\\'') {\n"
"                if (!*p) { free(line); return -1; }\n"
"                *q++ = *p++;\n"
"            } else if (c == '\\'' || c == '\"') {\n"
"                if (!quote) quote = c;\n"
"                else if (quote == c) quote = 0;\n"
"                else *q++ = (char)c;\n"
"            } else *q++ = (char)c;\n"
"        }\n"
"        if (quote) { free(line); return -1; }\n"
"        if (*p) p++;\n"
"        *q++ = 0;\n"
"    }\n"
"    if (argc == 0) { free(line); return -1; }\n"
"    argv[argc] = NULL;\n"
"    pid_t pid = fork();\n"
"    if (pid == 0) {\n"
"        execvp(argv[0], argv);\n"
"        _exit(127);\n"
"    }\n"
"    if (pid < 0) { free(line); return -1; }\n"
"    int st = 0;\n"
"    pid_t w;\n"
"    do { w = waitpid(pid, &st, 0); } while (w < 0 && errno == EINTR);\n"
"    free(line);\n"
"    if (w < 0) return -1;\n"
"    return (word)st;\n"
"}\n"
"\n"
"static word b_usleep(word usec) {\n"
"    usleep((useconds_t)usec);\n"
"    return 0;\n"
"}\n"
"\n"
"static word b_callf_dispatch(int nargs, word name, ...) {\n"
"    static int __b_callf_dl_done = 0;\n"
"    if (!__b_callf_dl_done) {\n"
"        __b_callf_dl_done = 1;\n"
"        const char *env = getenv(\"B_CALLF_LIB\");\n"
"        if (env && *env) {\n"
"            const char *p = env;\n"
"            while (*p) {\n"
"                const char *start = p;\n"
"                while (*p && *p != ':') p++;\n"
"                size_t len = (size_t)(p - start);\n"
"                if (len) {\n"
"                    char *path = (char*)malloc(len + 1);\n"
"                    if (path) {\n"
"                        memcpy(path, start, len);\n"
"                        path[len] = '\\0';\n"
"                        (void)dlopen(path, RTLD_NOW | RTLD_GLOBAL);\n"
"                        free(path);\n"
"                    }\n"
"                }\n"
"                if (*p == ':') p++;\n"
"            }\n"
"        }\n"
"    }\n"
"    if (nargs < 0 || nargs > 10) return -1;\n"
"    if (name == 0) return -1;\n"
" \n"
"    char sym[256];\n"
"    __b_bstr_to_cstr(name, sym, sizeof(sym));\n"
" \n"
"    void *fn = dlsym(RTLD_DEFAULT, sym);\n"
"    if (!fn) {\n"
"        size_t len = strlen(sym);\n"
"        if (len + 2 < sizeof(sym)) {\n"
"            sym[len] = '_'; sym[len + 1] = '\\0';\n"
"            fn = dlsym(RTLD_DEFAULT, sym);\n"
"            sym[len] = '\\0';\n"
"        }\n"
"    }\n"
"    if (!fn) return -1;\n"
" \n"
"    void *args[10] = {0};\n"
"    va_list ap;\n"
"    va_start(ap, name);\n"
"    for (int i = 0; i < nargs && i < 10; i++) {\n"
"        word w = va_arg(ap, word);\n"
"        args[i] = B_CPTR(w);\n"
"    }\n"
"    va_end(ap);\n"
" \n"
"    word r = 0;\n"
"    switch (nargs) {\n"
"    case 0: r = ((word (*)(void))fn)(); break;\n"
"    case 1: r = ((word (*)(void*))fn)(args[0]); break;\n"
"    case 2: r = ((word (*)(void*, void*))fn)(args[0], args[1]); break;\n"
"    case 3: r = ((word (*)(void*, void*, void*))fn)(args[0], args[1], args[2]); break;\n"
"    case 4: r = ((word (*)(void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3]); break;\n"
"    case 5: r = ((word (*)(void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4]); break;\n"
"    case 6: r = ((word (*)(void*, void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4], args[5]); break;\n"
"    case 7: r = ((word (*)(void*, void*, void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4], args[5], args[6]); break;\n"
"    case 8: r = ((word (*)(void*, void*, void*, void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]); break;\n"
"    case 9: r = ((word (*)(void*, void*, void*, void*, void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8]); break;\n"
"    case 10: r = ((word (*)(void*, void*, void*, void*, void*, void*, void*, void*, void*, void*))fn)(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9]); break;\n"
"    default: return -1;\n"
"    }\n"
"    return r;\n"
"}\n"
"\n"
"/* System functions - with actual implementations where possible */\n"
"/* Unix V1 counts 60 Hz ticks since 1971, high word first (time(II)). */\n"
"static word b_time(word tvp) {\n"
"    if (tvp && !__bcc_unix_words_valid(tvp, 2)) return -1;\n"
"    struct timespec now;\n"
"    if (clock_gettime(CLOCK_REALTIME, &now) != 0) return -1;\n"
"    if (tvp) {\n"
"        uint64_t elapsed = (uint64_t)now.tv_sec - UINT64_C(31536000);\n"
"        uint32_t ticks = (uint32_t)(elapsed * 60 + (uint64_t)now.tv_nsec * 60 / 1000000000);\n"
"        B_INDEX(tvp, 0) = WVAL(ticks >> 16);\n"
"        B_INDEX(tvp, 1) = WVAL(ticks & 65535);\n"
"    }\n"
"    return 0;\n"
"}\n"
"\n"
"/* B72 section 8 specifies a caller-owned, 16-byte date buffer. */\n"
"static word b_ctime(word tvp, word date) {\n"
"    if (!__bcc_unix_words_valid(tvp, 2) ||\n"
"        !__bcc_unix_words_valid(date, (16 + B_WORD_BYTES - 1) / B_WORD_BYTES)) return -1;\n"
"    uint32_t ticks = ((uint32_t)(uint16_t)B_INDEX(tvp, 0) << 16) | (uint16_t)B_INDEX(tvp, 1);\n"
"    unsigned days = ticks / 5184000U;\n"
"    unsigned seconds = ticks / 60U % 86400U;\n"
"    unsigned year = 1971, month = 0;\n"
"    while (days >= (year % 4 == 0 ? 366U : 365U)) {\n"
"        days -= year % 4 == 0 ? 366U : 365U;\n"
"        year++;\n"
"    }\n"
"    static const unsigned lengths[] = {31,28,31,30,31,30,31,31,30,31,30,31};\n"
"    static const char *months[] = {\"Jan\",\"Feb\",\"Mar\",\"Apr\",\"May\",\"Jun\",\"Jul\",\"Aug\",\"Sep\",\"Oct\",\"Nov\",\"Dec\"};\n"
"    for (;;) {\n"
"        unsigned length = lengths[month] + (month == 1 && year % 4 == 0);\n"
"        if (days < length) break;\n"
"        days -= length;\n"
"        month++;\n"
"    }\n"
"    char text[16];\n"
"    snprintf(text, sizeof(text), \"%s %2u %02u:%02u:%02u\", months[month], days + 1,\n"
"             seconds / 3600, seconds / 60 % 60, seconds % 60);\n"
"    for (size_t i = 0; i < sizeof(text); i++) b_lchar(date, (word)i, (word)(unsigned char)text[i]);\n"
"    return 0;\n"
"}\n"
"\n"
        "static word b_getuid(void) {\n"
        "    return (word)getuid();\n"
        "}\n"
        "static word b_chdir(word path) {\n"
        "    const char *p = __b_cstr(path);\n"
        "    return (word)chdir(p);\n"
        "}\n"
        "static word b_unlink(word path) {\n"
        "    const char *p = __b_cstr(path);\n"
        "    return (word)unlink(p);\n"
        "}\n"
        "\n"
        "/* System functions with actual implementations */\n"
        "static word b_chmod(word path, word mode) {\n"
        "    const char *p = __b_cstr(path);\n"
        "    return (word)chmod(p, __bcc_unix_mode(mode, 0));\n"
        "}\n"
        "static word b_chown(word path, word owner) {\n"
        "    const char *p = __b_cstr(path);\n"
        "    return (word)chown(p, (uid_t)owner, (gid_t)-1);\n"
        "}\n"
        "static word b_link(word old, word new) {\n"
        "    const char *o = __b_cstr(old);\n"
        "    const char *n = __b_cstr(new);\n"
        "    return (word)link(o, n);\n"
        "}\n"
        "static word b_stat(word path, word bufp) {\n"
        "    if (!__bcc_unix_words_valid(bufp, 17)) return -1;\n"
        "    const char *p = __b_cstr(path);\n"
        "    struct stat st;\n"
        "    if (stat(p, &st) != 0) return -1;\n"
        "    __bcc_unix_stat(bufp, &st);\n"
        "    return 0;\n"
        "}\n"
        "\n"
        "static word b_fstat(word fd, word bufp) {\n"
        "    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
        "    if (!__bcc_unix_words_valid(bufp, 17)) return -1;\n"
        "    struct stat st;\n"
        "    if (fstat((int)fd, &st) != 0) return -1;\n"
        "    __bcc_unix_stat(bufp, &st);\n"
        "    return 0;\n"
        "}\n"
        "\n"
        "static word b_setuid(word uid) {\n"
        "    return (word)setuid((uid_t)uid);\n"
        "}\n"
        "static word b_makdir(word path, word mode) {\n"
        "    const char *p = __b_cstr(path);\n"
        "    return (word)mkdir(p, __bcc_unix_mode(mode, 1));\n"
        "}\n"
        "\n"
        "static word b_mkdir(word path, word mode) { return b_makdir(path, mode); }\n"
        "static word b_putnum(word n) {\n"
        "    __bcc_library_call2(\"printn\", b_printn, n, (word)10);\n"
        "    return n;\n"
        "}\n"
        "static word b_gtty(word fd, word ttstat){\n"
        "    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
        "    if (!__bcc_unix_words_valid(ttstat, 3)) return -1;\n"
        "    struct termios t;\n"
        "    if (tcgetattr((int)fd, &t) < 0) return -1;\n"
        "\n"
        "    B_INDEX(ttstat, 0) = (word)t.c_iflag;\n"
        "    B_INDEX(ttstat, 1) = (word)t.c_oflag;\n"
        "    B_INDEX(ttstat, 2) = (word)t.c_lflag;\n"
        "    return 0;\n"
        "}\n"
        "\n"
        "static word b_stty(word fd, word ttstat){\n"
        "    if (!__bcc_unix_fd_valid(fd)) return -1;\n"
        "    if (!__bcc_unix_words_valid(ttstat, 3)) return -1;\n"
        "    struct termios t;\n"
        "    if (tcgetattr((int)fd, &t) < 0) return -1;\n"
        "\n"
        "    t.c_iflag = (tcflag_t)B_INDEX(ttstat, 0);\n"
        "    t.c_oflag = (tcflag_t)B_INDEX(ttstat, 1);\n"
        "    t.c_lflag = (tcflag_t)B_INDEX(ttstat, 2);\n"
        "    return (word)tcsetattr((int)fd, TCSANOW, &t);\n"
        "}\n"
        "static word b_intr(word mode) {\n"
        "    if (mode != 0 && mode != 1) { errno = ENOSYS; return -1; }\n"
        "    if (signal(SIGINT, mode == 0 ? SIG_IGN : SIG_DFL) == SIG_ERR) return -1;\n"
        "    return 0;\n"
        "}\n"
        "\n"
        "/* Builtin aliases for B source */\n"
        "\n",
        out
    );

    {
        char *path = fmt("%s/bprimitives.h", g_libb_path);
        size_t length;
        char *header = read_file_all(path, &length);
        fputs("#define B_BUILTIN_STORAGE __attribute__((weak))\n", out);
        fwrite(header, 1, length, out);
        fputc('\n', out);
        free(header);
        if (!g_compilation_arena) free(path);
    }

    // Emit Thompson B packed strings (works for both pointer modes)
    if (string_pool.len > 0) {
        emit_string_pool(out);
        fputc('\n', out);
    }

    emit_function_prototypes(out, prog);
    emit_global_declarations(out, prog, filename);
    emit_global_initializers(out, prog, filename);

    // Second pass: emit all functions
    int has_main = 0;
    size_t main_param_count = 0;
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = (Top*)prog->tops.data[i];

        if (t->kind == TOP_FUNC) {
            Func *f = t->as.fn;
            if (strcmp(f->name, "main") == 0) {
                has_main = 1;
                main_param_count = f->params.len;
                // Rename main to __b_user_main
                fprintf(out, "word __b_user_main(");
            } else {
                fputs("static word ", out);
                emit_function_body_name(out, f->name);
                fputc('(', out);
            }
            fputs("void)\n", out);
            emit_function_body(out, f, filename);
            fputc('\n', out);
            continue;
        }
    }

    // Emit wrapper main if user defined main
    if (has_main) {
        fputs("int main(int argc, char **argv){\n", out);
        fputs("    __b_setargs(argc, argv);\n", out);
        fputs("    __b_init();\n", out);
        fprintf(out, "    return (int)__bcc_call%zu(", main_param_count > 2 ? 2 : main_param_count);
        emit_function_cell(out, "main");
        if (main_param_count >= 1) fputs(", (word)argc", out);
        if (main_param_count >= 2) fputs(", __b_argvalues()", out);
        fputs(");\n", out);
        fputs("}\n", out);
    }
}

// External Runtime Emitter

// Global for libb path (set by main.c)
const char *g_libb_path = NULL;

void emit_program_c_ext(FILE *out, Program *prog, const char *filename, int byteptr, int no_line, int word_bits, int use_libb) {
    if (!use_libb) {
        // Fall back to inline runtime
        emit_program_c(out, prog, filename, byteptr, no_line, word_bits);
        return;
    }

    current_program = prog;
    current_byteptr = byteptr;
    current_word_bits = word_bits;
    external_calls = (Vec){0};
    string_pool.data = NULL;
    string_pool.len = 0;
    string_pool.cap = 0;

    // Clear name mangling map for fresh compilation
    clear_name_map();

    collect_strings_program(prog);

    // Emit minimal preamble - configuration defines before including libb.h
    fprintf(out, "/* Generated by BCC - B Compiler */\n");
    fprintf(out, "#define __bcc_strict_runtime %d\n", g_strict ? 1 : 0);
    fprintf(out, "#define B_BYTEPTR %d\n", byteptr ? 1 : 0);
    fprintf(out, "#define WORD_BITS %d\n", word_bits);
    fprintf(out, "#include \"libb.h\"\n\n");

    if (g_use_curses) {
        fputs("#include <ncurses.h>\n#include <panel.h>\n\n", out);
    }

    // Emit Thompson B packed strings (still per-file)
    if (string_pool.len > 0) {
        emit_string_pool(out);
        fputc('\n', out);
    }

    emit_function_prototypes(out, prog);
    emit_global_declarations(out, prog, filename);
    emit_global_initializers(out, prog, filename);

    // Second pass: emit all functions
    int has_main = 0;
    size_t main_param_count = 0;
    for (size_t i = 0; i < prog->tops.len; i++) {
        Top *t = (Top*)prog->tops.data[i];

        if (t->kind == TOP_FUNC) {
            Func *f = t->as.fn;
            if (strcmp(f->name, "main") == 0) {
                has_main = 1;
                main_param_count = f->params.len;
                fprintf(out, "word __b_user_main(");
            } else {
                fputs("static word ", out);
                emit_function_body_name(out, f->name);
                fputc('(', out);
            }
            fputs("void)\n", out);
            emit_function_body(out, f, filename);
            fputc('\n', out);
            continue;
        }
    }

    // Emit wrapper main if user defined main
    if (has_main) {
        fputs("int main(int argc, char **argv){\n", out);
        fputs("    __b_setargs(argc, argv);\n", out);
        fputs("    __b_init();\n", out);
        fprintf(out, "    return (int)__bcc_call%zu(", main_param_count > 2 ? 2 : main_param_count);
        emit_function_cell(out, "main");
        if (main_param_count >= 1) fputs(", (word)argc", out);
        if (main_param_count >= 2) fputs(", __b_argvalues()", out);
        fputs(");\n", out);
        fputs("}\n", out);
    }
}
