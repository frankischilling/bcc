main() {
    extrn argv, exit, layinit, laydone, glinit, glplace, owinit, owdone;
    auto lay 7, rows 24, sizes 3, gl 4, names 96, out 2;
    auto n, i, magic, want, used, d 4;

    n = argv[0]-1;
    if (n < 1 | n > 4) exit(1);
    magic = ldmagic(argv[2]);
    if (layinit(lay,rows,4,magic) < 0) exit(1);
    if (glinit(gl,names,16,magic) < 0) exit(1);
    i = 0;
    while (i < 4) d[i++] = 0;
    i = 0;
    while (i < n) ldlook(argv[2+i++],lay,gl,d);
    if (glplace(gl,0,&want) < 0) exit(1);
    if (laydone(lay,want,sizes) < 0) exit(1);
    if (glinit(gl,names,16,magic) < 0) exit(1);
    i = 0;
    while (i < n) {
        lddelta(d,&rows[6*i],magic);
        ldlook(argv[2+i++],0,gl,d);
    }
    if (glplace(gl,(sizes[0]+sizes[1])&0177777,&used) < 0) exit(1);
    if (used != want | ldready(gl) < 0) exit(1);

    if (owinit(out,1,magic,sizes) < 0) exit(1);
    i = 0;
    while (i < n) {
        if (rows[6*i]) ldtest(argv[2+i],&rows[6*i],1,gl,out);
        if (magic == 0405 & i+1 < n) ldzero(rows[6*i+2],out);
        i++;
    }
    i = 0;
    while (i < n) {
        if (rows[6*i+1]) ldtest(argv[2+i],&rows[6*i],2,gl,out);
        i++;
    }
    if (owdone(out) < 0) exit(1);
    exit(0);
}

ldopen(name, obj, head) {
    extrn open, obinit, exit;
    auto fd;
    fd = open(name,0);
    if (fd < 0) exit(1);
    if (obinit(obj,fd,0,head) < 0) exit(1);
    return(fd);
}

ldmagic(name) {
    extrn close, exit;
    auto obj 10, head 8, fd;
    fd = ldopen(name,obj,head);
    if (close(fd) < 0) exit(1);
    return(obj[4]);
}

ldlook(name, lay, gl, d) {
    extrn obword, layadd, close, exit;
    auto obj 10, head 8, fd, part, bss;
    fd = ldopen(name,obj,head);
    if (obj[4] != gl[3]) exit(1);
    if (lay) {
        bss = obword(head,6);
        if (obj[4] == 0405) bss = obword(head,8);
        if (layadd(lay,obj[5],obj[6],bss) < 0) exit(1);
    }
    part = ldpart(obj,5);
    if (part < 0) exit(1);
    if (part) {
        if (lddefs(gl,obj,d) < 0) exit(1);
        if (ldpart(obj,0) != 0) exit(1);
    }
    if (close(fd) < 0) exit(1);
}

ldtest(name, row, part, gl, out) {
    extrn close, exit;
    auto src 10, rel 10, obj 10, head 8, refs 64, d 4;
    auto f, r, s, found;
    s = ldopen(name,obj,head);
    found = ldpart(obj,5);
    if (found < 0) exit(1);
    if (found) if (ldbind(gl,obj,refs,64) < 0) exit(1);
    if (close(s) < 0) exit(1);
    f = ldopen(name,src,head);
    r = ldopen(name,rel,head);
    if (ldpart(src,part) != part) exit(1);
    if (ldpart(rel,part+2) != part+2) exit(1);
    lddelta(d,row,src[4]);
    if (ldemit(src,rel,refs,d,040000,out) < 0) exit(1);
    if (ldpart(rel,0) != 0) exit(1);
    if (close(f) < 0 | close(r) < 0) exit(1);
}

ldzero(count, out) {
    extrn owwrite, exit;
    auto zero 32, i, n;
    i = 0;
    while (i < 32) zero[i++] = 0;
    count = (count+(count&1))&0177777;
    while (count) {
        n = 64;
        if (count >= 0 & count < n) n = count;
        if (owwrite(out,zero,n) < 0) exit(1);
        count = (count-n)&0177777;
    }
}
