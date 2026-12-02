/* Read the active symbol section. The caller supplies a packed name buffer
   of at least eight bytes and two words for the original type and value. */
symnext(obj, name, fields) {
    extrn obfill, obbad, obword;
    auto values 2, left;
    if (obj[4] == 0405) {
        if (obj[2] != 2) return(-1);
    } else if (obj[2] != 5) return(-1);
    left = obj[3];
    if (!left) return(0);
    if (left > 0 & left < 12) return(obbad(obj));
    if (obfill(obj,name,0,8) < 0) return(obbad(obj));
    if (obfill(obj,values,0,4) < 0) return(obbad(obj));
    obj[3] =- 12;
    fields[0] = obword(values,0);
    fields[1] = obword(values,2);
    return(1);
}
