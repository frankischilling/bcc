/* Record module section sizes, then assign byte positions in load order.
   The seven-word state uses six caller-supplied words per module:
   text, data, bss sizes followed by their final offsets from load origin. */

layinit(s, records, cap, magic) {
    if (magic != 0405 & magic != 0407) return(-1);
    if (cap < 0 | cap > 5461) return(-1);
    s[0] = records;
    s[1] = cap;
    s[2] = 0;
    s[3] = magic;
    s[4] = 0;
    s[5] = 0;
    s[6] = 0;
    return(0);
}

/* Compare the low 16 bits as unsigned without requiring a wider B word. */
laygt(a, b) {
    auto hi, other;
    hi = (a>>1)&077777;
    other = (b>>1)&077777;
    if (hi != other) return(hi > other);
    return((a&1) > (b&1));
}

layfit(a, b) { return(!laygt(b,0177777-a)); }

layadd(s, text, data, bss) {
    auto t, d, z, row;
    if ((text|data)&1) return(-1);
    if (s[2] >= s[1]) return(-2);
    t = s[4];
    d = s[5];
    z = s[6];
    if (s[3] == 0405) {
        if (data) return(-1);
        if (!layfit(z,z&1)) return(-1);
        z = (z+(z&1))&0177777;
        if (!layfit(t,z)) return(-1);
        t = (t+z)&0177777;
        z = 0;
    } else if (bss&1) return(-1);
    if (!layfit(t,text) | !layfit(d,data) | !layfit(z,bss)) return(-1);
    row = &s[0][6*s[2]++];
    row[0] = text;
    row[1] = data;
    row[2] = bss;
    s[4] = (t+text)&0177777;
    s[5] = (d+data)&0177777;
    s[6] = (z+bss)&0177777;
    return(0);
}

/* Publish header sizes only when every load offset fits in a PDP-11 word.
   Under 0405 the text count and positions include the 12-byte header.
   Under 0407 common storage starts immediately after initialized data. */
laydone(s, common, sizes) {
    auto t, d, z, start, end;
    t = s[4];
    d = s[5];
    z = s[6];
    if (!s[2]) return(-1);
    if (s[3] == 0405) {
        if (common | !layfit(t,12)) return(-1);
        start = 12;
        t = (t+12)&0177777;
    } else {
        if ((common&1) | !layfit(z,common)) return(-1);
        start = 0;
        z = (z+common)&0177777;
    }
    if (!layfit(t,d)) return(-1);
    end = (t+d)&0177777;
    if (!layfit(end,z)) return(-1);
    layrows(s,start,t,end+common);
    sizes[0] = t;
    sizes[1] = d;
    sizes[2] = z;
    return(0);
}

layrows(s, t, d, z) {
    auto i, row;
    i = 0;
    while (i < s[2]) {
        row = &s[0][6*i++];
        row[3] = t&0177777;
        t =+ row[0];
        if (s[3] == 0405) {
            row[4] = 0;
            row[5] = t&0177777;
            t =+ row[2]+(row[2]&1);
        } else {
            row[4] = d&0177777;
            row[5] = z&0177777;
            d =+ row[1];
            z =+ row[2];
        }
    }
}
