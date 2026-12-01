glwords(value) {
    auto words;
    words = (value>>1)&077777;
    if (value&1) {
        if (words == 077777) return(-1);
        words++;
    }
    return(words);
}

/* Allocate common storage at the start of output BSS, before ordinary BSS.
   On success the symbols become BSS definitions and *used is the byte
   count. Check the full allocation before changing the directory. */
glplace(gl, base, used) {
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
