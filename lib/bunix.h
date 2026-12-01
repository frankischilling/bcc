/* Unix V1 metadata represented in B word cells on a modern host. */
#ifndef BCC_BUNIX_H
#define BCC_BUNIX_H

#include <limits.h>
#include <sys/resource.h>

static inline int __bcc_unix_fd_valid(word fd) {
    if (fd < 0 || fd > INT_MAX) {
        errno = EBADF;
        return 0;
    }
    return 1;
}

/* Keep the previous redirection until the new descriptor is ready. */
static inline word __bcc_unix_redirect(word fd, const char *path, int flags,
                                      int standard, int *current, word *unit) {
    if (fd > INT_MAX) { errno = EBADF; return -1; }
    if (fd < 0 || !*path) {
        if (*current > 2) close(*current);
        *current = standard;
        *unit = -1;
        return standard;
    }
    int target = (int)fd;
    /* dup2 rejects targets outside the descriptor limit. Check before open
       can create or truncate the output file. */
    struct rlimit limit;
    if (getrlimit(RLIMIT_NOFILE, &limit) != 0) return -1;
    if ((rlim_t)target >= limit.rlim_cur) { errno = EBADF; return -1; }
    int newfd = open(path, flags, 0666);
    if (newfd < 0) return -1;
    if (newfd != target) {
        if (dup2(newfd, target) < 0) { close(newfd); return -1; }
        close(newfd);
    }
    if (*current > 2 && *current != target && *current != newfd) close(*current);
    *current = target;
    *unit = fd;
    return fd;
}

static inline int __bcc_unix_words_valid(word buffer, size_t words) {
    if (words && !buffer) { errno = EFAULT; return 0; }
#if WORD_BITS == 16
    if (!__b_target_words_mapped(buffer, words)) { errno = EFAULT; return 0; }
#endif
    return 1;
}

static inline int __bcc_unix_io_buffer_valid(word buffer, word count) {
    if (count < 0) { errno = EINVAL; return 0; }
#if WORD_BITS == 16 && B_BYTEPTR
    if (!count) return 1;
    size_t offset = (uint16_t)buffer & 1;
    return __bcc_unix_words_valid((uint16_t)buffer - offset,
                                  (offset + (size_t)count + 1) / 2);
#else
    return __bcc_unix_words_valid(buffer, (size_t)count / B_WORD_BYTES +
                                  ((size_t)count % B_WORD_BYTES != 0));
#endif
}

/* V1 absolute offsets use all 16 bits; relative displacements are signed. */
static inline word __bcc_unix_seek(word fd, word offset, word origin) {
    if (!__bcc_unix_fd_valid(fd)) return -1;
    if (origin < 0 || origin > INT_MAX) { errno = EINVAL; return -1; }
    off_t position = (off_t)offset;
#if WORD_BITS == 16
    if (origin == SEEK_SET) position = (off_t)(uint16_t)offset;
#endif
    return lseek((int)fd, position, (int)origin) < 0 ? (word)-1 : (word)0;
}

static inline word __bcc_unix_run(char *const argv[]) {
    pid_t pid = fork();
    if (pid == 0) {
        execvp(argv[0], argv);
        _exit(127);
    }
    if (pid < 0) return -1;
    int status;
    pid_t waited;
    do { waited = waitpid(pid, &status, 0); } while (waited < 0 && errno == EINTR);
    return waited == pid ? (word)status : (word)-1;
}

/* Split a mutable command into arguments and release it after running it. */
static inline word __bcc_unix_system(char *line) {
    if (!line) return -1;
    char **argv = NULL;
    size_t argc = 0, capacity = 0;
    word result = -1;
    char *p = line, *q = line;
    while (*p) {
        while (*p && isspace((unsigned char)*p)) p++;
        if (!*p) break;
        if (argc + 1 >= capacity) {
            if (capacity > SIZE_MAX / sizeof(*argv) / 2) goto done;
            capacity = capacity ? capacity * 2 : 16;
            char **larger = realloc(argv, capacity * sizeof(*argv));
            if (!larger) goto done;
            argv = larger;
        }
        argv[argc++] = q;
        int quote = 0;
        while (*p && (quote || !isspace((unsigned char)*p))) {
            unsigned char c = (unsigned char)*p++;
            if (c == '\\' && quote != '\'') {
                if (!*p) goto done;
                *q++ = *p++;
            } else if (c == '\'' || c == '"') {
                if (!quote) quote = c;
                else if (quote == c) quote = 0;
                else *q++ = (char)c;
            } else *q++ = (char)c;
        }
        if (quote) goto done;
        if (*p) p++;
        *q++ = 0;
    }
    if (argc == 0) goto done;
    argv[argc] = NULL;
    result = __bcc_unix_run(argv);

done:
    free(argv);
    free(line);
    return result;
}

static inline mode_t __bcc_unix_mode(word value, int directory) {
    /* Larger modes retain the existing POSIX-mode compatibility interface. */
    if ((uword)value > 077) return (mode_t)value;
    mode_t mode = 0;
    if (value & 040) mode |= S_ISUID;
    if (value & 020) mode |= S_IXUSR | S_IXGRP | S_IXOTH;
    if (value & 010) mode |= S_IRUSR | (directory ? S_IXUSR : 0);
    if (value & 004) mode |= S_IWUSR;
    if (value & 002) mode |= S_IRGRP | S_IROTH | (directory ? S_IXGRP | S_IXOTH : 0);
    if (value & 001) mode |= S_IWGRP | S_IWOTH;
    return mode;
}

static inline uint16_t __bcc_unix_flags(const struct stat *st) {
    uint16_t flags = 0120000; /* allocated and modified, per stat(II), November 1971 */
    int directory = S_ISDIR(st->st_mode);
    if (directory) flags |= 040000;
    if (st->st_size > 4096) flags |= 010000;
    if (st->st_mode & S_ISUID) flags |= 040;
    if (!directory && (st->st_mode & (S_IXUSR | S_IXGRP | S_IXOTH))) flags |= 020;
    if (st->st_mode & S_IRUSR) flags |= 010;
    if (st->st_mode & S_IWUSR) flags |= 004;
    if (st->st_mode & S_IROTH) flags |= 002;
    if (st->st_mode & S_IWOTH) flags |= 001;
    return flags;
}

static inline uint32_t __bcc_unix_ticks(time_t seconds, long nanoseconds) {
    uint64_t elapsed = (uint64_t)seconds - UINT64_C(31536000);
    return (uint32_t)(elapsed * 60 + (uint64_t)nanoseconds * 60 / 1000000000);
}

static inline void __bcc_unix_stat(word destination, const struct stat *st) {
    /* stat(II) writes 34 bytes on the PDP-11, not the full 20-word allowance. */
    word buffer[17] = {0};
    buffer[0] = WVAL((uint16_t)st->st_ino);
    buffer[1] = WVAL(__bcc_unix_flags(st));
    buffer[2] = WVAL(((uint16_t)(st->st_uid & 255) << 8) | (st->st_nlink & 255));
    buffer[3] = WVAL((uint16_t)st->st_size);
    /* Host block addresses are not V1 disk addresses. Leave those slots zero.
       Status-change time is the portable substitute for unavailable birth time. */
#if defined(__APPLE__)
    uint32_t created = __bcc_unix_ticks(st->st_ctimespec.tv_sec, st->st_ctimespec.tv_nsec);
    uint32_t modified = __bcc_unix_ticks(st->st_mtimespec.tv_sec, st->st_mtimespec.tv_nsec);
#else
    uint32_t created = __bcc_unix_ticks(st->st_ctim.tv_sec, st->st_ctim.tv_nsec);
    uint32_t modified = __bcc_unix_ticks(st->st_mtim.tv_sec, st->st_mtim.tv_nsec);
#endif
    buffer[12] = WVAL(created >> 16);
    buffer[13] = WVAL(created & 65535);
    buffer[14] = WVAL(modified >> 16);
    buffer[15] = WVAL(modified & 65535);
    for (unsigned i = 0; i < 17; ++i) B_INDEX(destination, i) = buffer[i];
}

#endif
