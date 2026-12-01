glwords(value) {
    auto words;
    words = (value>>1)&077777;
    if (value&1) {
        if (words == 077777) return(-1);
        words++;
    }
    return(words);
}

/* Check the common storage size without changing the directory. */
glsize(gl, base, used) {
    extrn glentry;
    auto count, limit, n, i, entry;
    if (base&1) return(-1);
    count = 0;
    limit = 077777-((base>>1)&077777);
    i = 0;
    while (i < gl[2]) {
        entry = glentry(gl,i++);
        if (entry[4] != 040 | !entry[5]) goto sizeend;
        n = glwords(entry[5]);
        if (n < 0 | n > limit-count) return(-1);
        count =+ n;
     sizeend:;
    }
    *used = (count<<1)&0177777;
    return(0);
}

/* Allocate common storage at the start of output BSS, before ordinary BSS. */
glplace(gl, base, used) {
    extrn glentry;
    auto n, i, entry;
    if (glsize(gl,base,used) < 0) return(-1);
    i = 0;
    while (i < gl[2]) {
        entry = glentry(gl,i++);
        if (entry[4] != 040 | !entry[5]) goto moveend;
        n = glwords(entry[5]);
        entry[4] = 044;
        entry[5] = base&0177777;
        base =+ n<<1;
     moveend:;
    }
    return(0);
}
