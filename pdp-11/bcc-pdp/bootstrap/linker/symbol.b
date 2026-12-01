/* Read the active symbol section. The caller supplies a packed name buffer
   of at least eight bytes and two words for the original type and value. */
symnext(obj, name, fields) {
    extrn obread, obword, char, lchar;
    auto bytes 6, block 6, at, n, i;
    if (obj[4] == 0405) {
        if (obj[2] != 2) return(-1);
    } else if (obj[2] != 5) return(-1);
    if (!obj[3]) return(0);
    i = 0;
    while (i < 12) {
        n = obread(obj,block,12-i);
        if (n <= 0) return(-1);
        at = 0;
        while (at < n) lchar(bytes,i++,char(block,at++));
    }
    i = 0;
    while (i < 8) {
        lchar(name,i,char(bytes,i));
        i++;
    }
    fields[0] = obword(bytes,8);
    fields[1] = obword(bytes,10);
    return(1);
}
