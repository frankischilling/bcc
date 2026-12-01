#ifndef BCC_BPATHS_H
#define BCC_BPATHS_H

#include <limits.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static inline int bcc_same_inode(const struct stat *left, const struct stat *right) {
    return left->st_dev == right->st_dev && left->st_ino == right->st_ino;
}

static inline int bcc_parent_status(char *path, struct stat *status) {
    char *slash = strrchr(path, '/');
    if (!slash) return stat(".", status);
    if (slash == path) return stat("/", status);
    *slash = 0;
    int result = stat(path, status);
    *slash = '/';
    return result;
}

/* Follow final links even when their destinations do not exist yet. */
static inline char *bcc_final_target(const char *path) {
    char target[PATH_MAX + 1];
    char *name = strdup(path);
    if (!name) return NULL;
    for (unsigned depth = 0; depth < 40; ++depth) {
        ssize_t length = readlink(name, target, sizeof(target));
        if (length < 0 || (size_t)length == sizeof(target)) break;
        char *slash = strrchr(name, '/');
        size_t prefix = target[0] != '/' && slash ? (size_t)(slash - name) + 1 : 0;
        char *resolved = realloc(name, prefix + (size_t)length + 1);
        if (!resolved) {
            free(name);
            return NULL;
        }
        name = resolved;
        memcpy(name + prefix, target, (size_t)length);
        name[prefix + (size_t)length] = 0;
    }
    return name;
}

/* Compare two destinations, including paths that would create the same file. */
static inline int bcc_same_path(const char *a, const char *b) {
    if (strcmp(a, b) == 0) return 1;
    struct stat left, right;
    int have_left = stat(a, &left) == 0;
    int have_right = stat(b, &right) == 0;
    if (have_left && have_right) return bcc_same_inode(&left, &right);
    if (have_left || have_right) return 0;

    char *left_path = bcc_final_target(a);
    char *right_path = bcc_final_target(b);
    int result = -1;
    if (left_path && right_path) {
        const char *left_name = strrchr(left_path, '/');
        const char *right_name = strrchr(right_path, '/');
        result = strcmp(left_path, right_path) == 0 ||
                 (strcmp(left_name ? left_name + 1 : left_path,
                         right_name ? right_name + 1 : right_path) == 0 &&
                  bcc_parent_status(left_path, &left) == 0 &&
                  bcc_parent_status(right_path, &right) == 0 &&
                  bcc_same_inode(&left, &right));
    }
    free(right_path);
    free(left_path);
    return result;
}

#endif
