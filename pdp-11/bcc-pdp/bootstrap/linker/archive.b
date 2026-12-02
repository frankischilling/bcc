/* Read a Unix V1 archive from a caller-owned file descriptor. */
/* The three-word reader stores the descriptor, bytes remaining, and padding. */

arfill(fd, dst, size) { return(lkfill(fd,dst,0,size,0)); }

/* Fill a byte range. Zero means EOF before the range began. */
lkfill(source, dst, start, end, member) {
    extrn read, char, lchar;
    auto block 8, at, n, i;
    at = start;
    while (at < end) {
        if (member) n = arread(source,block,end-at);
        else n = read(source,block,end-at);
        if (!n & at == start) return(0);
        if (n <= 0) return(-1);
        i = 0;
        while (i < n) lchar(dst,at++,char(block,i++));
    }
    return(1);
}

arinit(state, fd) {
    extrn char;
    auto magic 1;
    state[0] = -1;
    state[1] = 0;
    state[2] = 0;
    if (arfill(fd,magic,2) != 1) return(-1);
    if (char(magic,0) != 0155 | char(magic,1) != 0377) return(-1);
    state[0] = fd;
    return(0);
}

arbad(state) {
    state[0] = -1;
    return(-1);
}

/* A member's unsigned size can occupy the sign bit on a PDP-11. */
arread(state, dst, count) {
    extrn read;
    auto left, n;
    if (state[0] < 0 | count < 0) return(-1);
    left = state[1];
    if (left >= 0 & left < count) count = left;
    if (!count) return(0);
    if (!dst) return(-1);
    n = read(state[0],dst,count);
    if (n <= 0) return(arbad(state));
    state[1] =- n;
    return(n);
}

arskip(state) {
    auto buffer 128, n;
    while (state[1]) {
        n = arread(state,buffer,256);
        if (n < 0) return(-1);
    }
    return(0);
}

/* Return one raw 16-byte header, zero at EOF, or -1 on a broken stream. */
arnext(state, header) {
    extrn char;
    auto n, pad 1;
    if (state[0] < 0) return(-1);
    if (arskip(state) < 0) return(-1);
    if (state[2]) {
        state[2] = 0;
        /* The restored ar seeks past the pad and can end before writing it. */
        n = arfill(state[0],pad,1);
        if (n < 0) return(arbad(state));
        if (!n) return(0);
    }
    n = arfill(state[0],header,16);
    if (n < 0) return(arbad(state));
    if (n) {
        state[1] = char(header,14) | (char(header,15)<<8);
        state[2] = state[1]&1;
    }
    return(n);
}

/* Reopen the selected member by its ordinal. The descriptor must start
   at the archive magic. Return -2 if the archive ends before that member. */
arfind(ar, fd, want) {
    auto head 8, i, status;
    if (want < 0 | arinit(ar,fd) < 0) return(-1);
    i = 0;
    while ((status = arnext(ar,head)) > 0)
        if (i++ == want) return(0);
    if (status < 0) return(-1);
    return(-2);
}
