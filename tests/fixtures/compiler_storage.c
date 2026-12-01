#include "bcc.h"

int main(int argc, char **argv) {
    if (argc != 2) return 2;
    Arena *arena = arena_new();
    if (strcmp(argv[1], "alignment") == 0) {
        arena_alloc(arena, SIZE_MAX);
    } else if (strcmp(argv[1], "header") == 0) {
        arena_alloc(arena, SIZE_MAX - (sizeof(void *) - 1));
    } else if (strcmp(argv[1], "used") == 0) {
        arena_alloc(arena, 32);
        arena_alloc(arena, SIZE_MAX - (sizeof(void *) - 1));
    } else if (strcmp(argv[1], "vector") == 0) {
        Vec v = {0};
        v.len = v.cap = SIZE_MAX / sizeof(*v.data) / 2 + 1;
        vec_push(&v, NULL);
    } else if (strcmp(argv[1], "rewind") == 0) {
        char *first = arena_alloc(arena, 1);
        *first = 'x';
        ArenaMark mark = arena_mark(arena);
        void *second = arena_alloc(arena, 7);
        arena_alloc(arena, ARENA_CHUNK_SIZE);
        arena_rewind(arena, mark);
        if (*first != 'x' || arena_alloc(arena, 7) != second) return 2;
    } else {
        return 2;
    }
    arena_free(arena);
    return 0;
}
