glwords(value) {
    auto words;
    words = (value>>1)&077777;
    if (value&1) {
        if (words == 077777) return(-1);
        words++;
    }
    return(words);
}

/* Check and, on the second traversal, assign common storage before other BSS. */
glwalk(gl, base, used, place) {
    extrn glentry;
    auto count, limit, n, i, entry;
    if (base&1) return(-1);
    count = 0;
    limit = 077777-((base>>1)&077777);
    i = 0;
    while (i < gl[2]) {
        entry = glentry(gl,i++);
        if (entry[4] != 040 | !entry[5]) goto next;
        n = glwords(entry[5]);
        if (n < 0 | n > limit-count) return(-1);
        if (place) {
            entry[4] = 044;
            entry[5] = (base+(count<<1))&0177777;
        }
        count =+ n;
     next:;
    }
    *used = (count<<1)&0177777;
    return(0);
}

glsize(gl, base, used) { return(glwalk(gl,base,used,0)); }

glplace(gl, base, used) {
    if (glsize(gl,base,used) < 0) return(-1);
    return(glwalk(gl,base,used,1));
}
