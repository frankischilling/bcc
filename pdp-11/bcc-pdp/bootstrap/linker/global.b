/* A four-word directory owns no storage. Each caller-supplied entry uses
   four words for the eight packed name bytes, then type and value. */

glinit(gl, entries, cap, magic) {
    if (magic != 0405 & magic != 0407) return(-1);
    if (cap < 0 | cap > 5461) return(-1);
    gl[0] = entries;
    gl[1] = cap;
    gl[2] = 0;
    gl[3] = magic;
    return(0);
}

glentry(gl, index) {
    if (index < 0 | index >= gl[2]) return(0);
    return(&gl[0][6*index]);
}

glfind(gl, name) {
    extrn char;
    auto i, j, entry, c;
    i = 0;
    while (i < gl[2]) {
        entry = glentry(gl,i);
        j = 0;
        while (j < 8) {
            c = char(name,j);
            if (c != char(entry,j)) goto next;
            if (!c) return(i);
            j++;
        }
        return(i);
     next:
        i++;
    }
    return(-1);
}

gltype(gl, type) {
    if (type >= 0 & type < 040) return(0);
    if (type == 040) return(1);
    if (type == 041 | type == 043) return(2);
    if (gl[3] == 0407) if (type == 042 | type == 044) return(2);
    return(-1);
}

/* An archive member is needed when it defines a symbol already unresolved
   in this directory. A common declaration alone does not select a member. */
glneed(gl, name, type) {
    auto cls, index, entry;
    cls = gltype(gl,type);
    if (cls < 0) return(-1);
    if (cls != 2) return(0);
    index = glfind(gl,name);
    if (index < 0) return(0);
    entry = glentry(gl,index);
    return(entry[4] == 040);
}

/* The restored linker updates an existing unresolved symbol from a
   common or undefined archive record even if it skips the member. */
glhint(gl, name, type, value) {
    auto index, entry;
    if (gl[3] != 0407 | type != 040) return(0);
    index = glfind(gl,name);
    if (index < 0) return(0);
    entry = glentry(gl,index);
    if (entry[4] != 040) return(0);
    entry[5] = value&0177777;
    return(1);
}

/* Values of definitions are in output section coordinates. Return 1 for
   insertion, 2 for resolving an existing name, and 0 for other accepted
   entries. Return -1 for invalid or conflicting definitions, -2 if full. */
gladd(gl, name, type, value) {
    extrn char, lchar;
    auto cls, index, entry, i, c;
    cls = gltype(gl,type);
    if (cls <= 0) return(cls);
    if (!char(name,0)) return(-1);
    value =& 0177777;
    if (cls == 1 & gl[3] == 0405) value = 0;
    index = glfind(gl,name);
    if (index >= 0) {
        entry = glentry(gl,index);
        if (entry[4] != 040) {
            if (cls == 1) return(0);
            if (gl[3] == 0407)
                if (entry[4] == type & entry[5] == value) return(0);
            return(-1);
        }
        entry[4] = type;
        entry[5] = value;
        if (cls == 2) return(2);
        return(0);
    }
    if (gl[2] == gl[1]) return(-2);
    index = gl[2]++;
    entry = glentry(gl,index);
    i = 0;
    c = 1;
    while (i < 8) {
        if (c) c = char(name,i);
        lchar(entry,i,c);
        i++;
    }
    entry[4] = type;
    entry[5] = value;
    return(1);
}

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
