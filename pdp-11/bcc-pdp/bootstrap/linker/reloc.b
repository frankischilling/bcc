/* Decode the active relocation section of an object reader. The 38-word
   state holds the remaining entries, packed bits, unread bit count,
   symbol count, buffer cursor and size, and 64 bytes of input. On error the remaining count becomes negative. */

relinit(r, obj, kind) {
    auto size;
    r[0] = -1;
    if (kind != 3 & kind != 4) return(-1);
    if (obj[2] != kind | !obj[3]) return(-1);
    if (obj[4] == 0405 & kind != 3) return(-1);
    if (obj[3] != obj[kind+4]) return(-1);
    size = obj[5];
    if (kind == 4) size = obj[6];
    r[0] = (size>>1)&077777;
    r[1] = 0;
    r[2] = 0;
    r[3] = ((obj[9]>>2)&037777)/3;
    r[4] = 0;
    r[5] = 0;
    return(0);
}

relbyte(r, obj) {
    extrn obread, char;
    if (r[4] == r[5]) {
        r[5] = obread(obj,&r[6],64);
        if (r[5] <= 0) return(-1);
        r[4] = 0;
    }
    return(char(&r[6],r[4]++));
}

relword(r, obj, out) {
    auto low, high;
    low = relbyte(r,obj);
    if (low < 0) return(-1);
    high = relbyte(r,obj);
    if (high < 0) return(-1);
    *out = low | (high<<8);
    return(0);
}

relbits(r, obj, count, out) {
    auto bits;
    bits = 0;
    while (count--) {
        if (!r[2]) {
            if (relword(r,obj,&r[1]) < 0) return(-1);
            r[2] = 16;
        }
        bits = (bits<<1) | ((r[1]>>15)&1);
        r[1] = (r[1]<<1)&0177777;
        r[2]--;
    }
    *out = bits;
    return(0);
}

/* Return 1 for an entry, 0 at the end, or -1 for invalid relocation.
   The two result words are the encoded tag and its operand. In 0405,
   tags 12 and 14 carry a packed addend. The referenced symbol's table
   offset remains in the corresponding text word. In 0407, tags 8 and
   9 carry the symbol index and the addend remains in text or data. */
relnext(r, obj, out) {
    auto tag, value, bits;
    if (r[0] < 0) return(-1);
    if (!r[0]) {
        if (obj[3] | r[1] | (r[4] != r[5])) goto bad;
        return(0);
    }
    value = 0;
    if (obj[4] == 0405) {
        if (relbits(r,obj,2,&tag) < 0) goto bad;
        if (tag == 3) {
            if (relbits(r,obj,2,&bits) < 0) goto bad;
            tag = 12+bits;
            if (tag == 15) goto bad;
            if (tag != 13) if (relbits(r,obj,16,&value) < 0) goto bad;
        }
    } else {
        if (relword(r,obj,&bits) < 0) goto bad;
        tag = bits&017;
        if (tag > 9) goto bad;
        value = (bits>>4)&07777;
        if (tag < 8) {
            if (value) goto bad;
        } else if (value >= r[3]) goto bad;
    }
    out[0] = tag;
    out[1] = value;
    r[0]--;
    return(1);
 bad:
    r[0] = -1;
    return(-1);
}
