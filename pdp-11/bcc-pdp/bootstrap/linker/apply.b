/* Locate the symbol named by a decoded relocation. A local relocation
   has no symbol (-2). Return -1 on an invalid external table reference. */
relref(magic, rec, value, symbols) {
    auto tag, index;
    tag = rec[0];
    if (magic == 0405) {
        if (tag < 2) return(-2);
        if (value&3) return(-1);
        index = (value>>2)&037777;
        if (index%3) return(-1);
        index = index/3;
    } else {
        if (tag < 8) return(-2);
        index = rec[1];
    }
    if (index < 0 | index >= symbols) return(-1);
    return(index);
}

/* Apply one 0405 relocation. Location and target are final byte addresses.
   Delta is the movement of this object's text from its assembled address. */
apply5(rec, value, delta, location, target) {
    auto tag;
    tag = rec[0];
    if (!tag) return(value&0177777);
    if (tag == 1) return((value+delta)&0177777);
    value = target+rec[1];
    if (tag == 2 | tag == 12) value =- location+2;
    return(value&0177777);
}

/* Apply one 0407 relocation. Deltas are for absolute, text, data and bss.
   The relative adjustment is the delta of the section containing the word.
   The relocation of an external symbol uses its final address. Relative
   external addends also need the assembler origin removed. */
apply7(rec, value, deltas, place, target, origin) {
    auto tag;
    tag = rec[0];
    if (tag < 8) value =+ deltas[tag>>1];
    else {
        value =+ target;
        if (tag&1) value =- origin;
    }
    if (tag&1) value =- place;
    return(value&0177777);
}
