/* Convert the recorded output positions to changes from the input's
   text, data and BSS addresses. The first word is for absolute values. */
lddelta(d, row, magic) {
    d[0] = 0;
    d[1] = row[3];
    d[2] = 0;
    d[3] = 0;
    if (magic == 0405) d[1] =- 12;
    else {
        d[2] = (row[4]-row[0])&0177777;
        d[3] = (row[5]-row[0]-row[1])&0177777;
    }
}

/* Collect symbols before placement when d is zero. With deltas, replay
   only definitions and keep unresolved values from archive selection. */
lddefs(gl, obj, d) {
    extrn symnext, gladd, glstage;
    auto name 4, sym 2, type, value, n, status;
    if (gl[3] != obj[4]) return(-1);
    n = symnext(obj,name,sym);
    while (n > 0) {
        type = sym[0];
        value = sym[1];
        status = 0;
        if (!d) status = glstage(gl,name,type,value);
        else if (type != 040) {
            if (type == 042) value =+ d[1];
            if (type == 043) {
                if (obj[4] == 0405) value =+ d[1];
                else value =+ d[2];
            }
            if (type == 044) value =+ d[3];
            status = gladd(gl,name,type,value);
        }
        if (status < 0) return(status);
        n = symnext(obj,name,sym);
    }
    return(n);
}

/* An undefined symbol can be a link error even without a relocation.
   Call after all selected definitions and common addresses are known. */
ldready(gl) {
    extrn glentry;
    auto i, entry;
    i = 0;
    while (i < gl[2]) {
        entry = glentry(gl,i++);
        if (entry[4] == 040) return(-1);
    }
    return(0);
}

/* Store one directory entry pointer per input symbol, including a zero
   for each local symbol. Ordinals in the relocation stream use this order. */
ldbind(gl, obj, refs, cap) {
    extrn symnext, gltype, glfind, glentry;
    auto name 4, sym 2, n, i, count, cls, entry;
    if (gl[3] != obj[4]) return(-1);
    count = ((obj[9]>>2)&037777)/3;
    if (cap < count) return(-2);
    i = 0;
    n = symnext(obj,name,sym);
    while (n > 0) {
        if (i == count) return(-1);
        cls = gltype(gl,sym[0]);
        if (cls < 0) return(-1);
        entry = 0;
        if (cls) {
            entry = glentry(gl,glfind(gl,name));
            if (!entry) return(-1);
        }
        refs[i++] = entry;
        n = symnext(obj,name,sym);
    }
    if (n < 0 | i != count) return(-1);
    return(0);
}

/* Relocate an initialized section using two independent cursors over the
   same object. The caller positions src at text or data and rel at its
   relocation section, then discards output if either stream is invalid. */
ldemit(src, rel, refs, d, origin, out) {
    extrn obread, obword, relinit, relnext, relref, apply5, apply7;
    extrn char, lchar, owword, owwrite;
    auto r 38, rec 2, bytes 32, tail 1, magic, part, n, i, at;
    auto place, delta, word, index, target, entry;
    part = src[2];
    magic = src[4];
    if (part != 1 & (part != 2 | magic != 0407)) return(-1);
    if (rel[4] != magic | rel[5] != src[5] | rel[6] != src[6] |
        rel[9] != src[9] | src[3] != src[part+4]) return(-1);
    if (relinit(r,rel,part+2) < 0) return(-1);

    place = d[part];
    delta = place;
    at = (origin+d[1]+12)&0177777;
    if (magic == 0405) delta =+ origin;
    n = obread(src,bytes,64);
    while (n > 0) {
        if (n&1) {
            if (obread(src,tail,1) != 1) return(-1);
            lchar(bytes,n++,char(tail,0));
        }
        i = 0;
        while (i < n) {
            if (relnext(r,rel,rec) != 1) return(-1);
            word = obword(bytes,i);
            index = relref(magic,rec,word,r[3]);
            if (index == -1) return(-1);
            target = 0;
            if (index >= 0) {
                entry = refs[index];
                if (!entry) return(-1);
                if (entry[4] == 040) return(-1);
                target = entry[5];
                if (entry[4] != 041) target =+ origin;
            }
            if (magic == 0405) word = apply5(rec,word,delta,at,target);
            else word = apply7(rec,word,d,place,target,origin);
            owword(bytes,i,word);
            at = (at+2)&0177777;
            i =+ 2;
        }
        if (owwrite(out,bytes,n) < 0) return(-1);
        n = obread(src,bytes,64);
    }
    if (n < 0 | relnext(r,rel,rec) != 0) return(-1);
    return(0);
}

/* Advance from the header or a consumed section. A request for zero
   consumes the remaining sections and verifies the object boundary. */
ldpart(obj, want) {
    extrn obnext, obread;
    auto part, n, scratch 32;
    part = obnext(obj);
    while (part > 0 & part != want) {
        n = obread(obj,scratch,64);
        while (n > 0) n = obread(obj,scratch,64);
        if (n < 0) return(-1);
        part = obnext(obj);
    }
    return(part);
}
