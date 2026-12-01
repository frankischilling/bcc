/* Read a PDP-11 object from a file descriptor or the current archive member.
   The ten-word state holds the source, source kind, section cursor, bytes
   remaining, magic, and five section sizes. The caller owns the source. */

obraw(s, buf, count) {
    extrn read, arread;
    if (s[1]) return(arread(s[0],buf,count));
    return(read(s[0],buf,count));
}

obfill(s, buf, start, end) {
    extrn lkfill;
    if (lkfill(s[0],buf,start,end,s[1]) != 1) return(-1);
    return(0);
}

obword(buf, pos) {
    extrn char;
    return(char(buf,pos) | (char(buf,pos+1)<<8));
}

obbad(s) {
    s[2] = -1;
    return(-1);
}

/* Return the number of header bytes placed in the caller's 16-byte buffer. */
obinit(s, source, archived, head) {
    auto magic, text, data, syms, reloc, size, i;
    s[0] = source;
    s[1] = archived;
    s[2] = -1;
    s[3] = 0;
    i = 5;
    while (i < 10) s[i++] = 0;
    if (obfill(s,head,0,2) < 0) return(-1);
    magic = obword(head,0);
    if (magic == 0405) size = 12;
    else if (magic == 0407) size = 16;
    else return(-1);
    if (obfill(s,head,2,size) < 0) return(-1);
    s[4] = magic;
    text = obword(head,2);
    if (magic == 0405) {
        /* The V1 text size counts the header. Its symbol table comes first. */
        if (text >= 0 & text < 12) return(-1);
        text =- 12;
        syms = obword(head,4);
        reloc = obword(head,6);
        if (reloc&1) return(-1);
        s[7] = reloc;
    } else {
        data = obword(head,4);
        if (data&1) return(-1);
        syms = obword(head,8);
        s[6] = data;
        if (!obword(head,14)) {
            s[7] = text;
            s[8] = data;
        }
    }
    /* Divide the unsigned symbol byte count by four before testing groups of 12. */
    if ((text&1) | (syms&3)) return(-1);
    if (((syms>>2)&037777)%3) return(-1);
    s[5] = text;
    s[9] = syms;
    s[2] = 0;
    return(size);
}

/* Consume each section before advancing. The result is its kind, zero
   at the object boundary, or -1 on a malformed stream. Kinds 1 through 5
   are text, data, text or packed relocation, data relocation, and symbols. */
obnext(s) {
    auto part, kind, tail 1;
    if (s[2] < 0 | s[3]) return(obbad(s));
    if (s[2] == 6) return(0);
    while (s[2] < 5) {
        part = ++s[2];
        kind = part;
        if (s[4] == 0405) {
            if (part == 2) kind = 5;
            if (part > 3) goto atend;
        }
        s[3] = s[kind+4];
        if (s[3]) return(kind);
    }
 atend:
    if (obraw(s,tail,1) != 0) return(obbad(s));
    s[2] = 6;
    return(0);
}

obread(s, buf, count) {
    auto left, n;
    if (s[2] < 0 | count < 0) return(-1);
    left = s[3];
    if (left >= 0 & left < count) count = left;
    if (!count) return(0);
    n = obraw(s,buf,count);
    if (n <= 0) return(obbad(s));
    s[3] =- n;
    return(n);
}

/* Advance from the header or a consumed section. A request for zero
   consumes the remaining sections and verifies the object boundary. */
obfind(obj, want) {
    extrn obnext, obread;
    auto part, n, scratch 32;
    part = obnext(obj);
    while (part > 0 & part != want) {
        while ((n = obread(obj,scratch,64)) > 0) ;
        if (n < 0) return(-1);
        part = obnext(obj);
    }
    return(part);
}
