/* Write a stripped executable to a caller-owned descriptor. Supply text
   first and data second. The two state words hold the descriptor and
   remaining initialized bytes. A failed write makes the state unusable. */

owinit(s, fd, magic, sizes) {
    extrn layfit, laygt, write;
    auto head 8, n, text, data, bss, payload;
    s[0] = -1;
    s[1] = 0;
    if (fd < 0) return(-1);
    text = sizes[0];
    data = sizes[1];
    bss = sizes[2];
    if ((text|data)&1) return(-1);
    if (!layfit(text,data)) return(-1);
    payload = (text+data)&0177777;
    if (!layfit(payload,bss)) return(-1);
    owword(head,0,magic);
    owword(head,2,text);
    if (magic == 0405) {
        if (data | laygt(12,text)) return(-1);
        n = 12;
        payload = (text-n)&0177777;
        owword(head,4,0);
        owword(head,6,0);
        owword(head,8,bss);
        owword(head,10,0);
    } else {
        if (magic != 0407 | (bss&1) | !layfit(payload,16)) return(-1);
        n = 16;
        owword(head,4,data);
        owword(head,6,bss);
        owword(head,8,0);
        owword(head,10,0);
        owword(head,12,0);
        owword(head,14,1);
    }
    if (write(fd,head,n) != n) return(-1);
    s[0] = fd;
    s[1] = payload;
    return(0);
}

owwrite(s, bytes, n) {
    extrn laygt, write;
    if (s[0] < 0 | n < 0 | n > 32767 | laygt(n,s[1])) return(-1);
    if (n == 0) return(0);
    if (write(s[0],bytes,n) != n) {
        s[0] = -1;
        return(-1);
    }
    s[1] = (s[1]-n)&0177777;
    return(0);
}

owdone(s) {
    auto fd;
    fd = s[0];
    s[0] = -1;
    if (fd < 0 | s[1]) return(-1);
    return(0);
}

owword(bytes, i, value) {
    extrn lchar;
    lchar(bytes,i,value&0377);
    lchar(bytes,i+1,(value>>8)&0377);
}
