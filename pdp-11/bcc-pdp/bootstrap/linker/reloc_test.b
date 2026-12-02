main() {
    extrn argv, open, close, exit, arinit, arnext;
    auto fd, member, archive 3, header 8;
    fd = 0;
    if (argv[0] > 1) {
        fd = open(argv[2],0);
        if (fd < 0) exit(3);
    }
    if (argv[0] > 2) {
        if (arinit(archive,fd) < 0) exit(1);
        member = arnext(archive,header);
        while (member > 0) {
            check(archive,1);
            member = arnext(archive,header);
        }
        if (member < 0) exit(1);
    } else check(fd,0);
    if (fd) if (close(fd) < 0) exit(3);
    exit(0);
}

check(source, archived) {
    extrn obinit, obnext, obread, exit;
    auto obj 10, head 8, buf 128, part, n;
    if (obinit(obj,source,archived,head) < 0) exit(1);
    part = obnext(obj);
    while (part > 0) {
        if (part == 3 | part == 4) rdump(obj,part,buf);
        else {
            n = obread(obj,buf,256);
            while (n > 0) n = obread(obj,buf,256);
            if (n < 0) exit(1);
        }
        part = obnext(obj);
    }
    if (part < 0) exit(1);
}

rdump(obj, part, buf) {
    extrn relinit, relnext, lchar, exit;
    auto rel 38, rec 2, n, used;
    if (relinit(rel,obj,part) < 0) exit(1);
    n = relnext(rel,obj,rec);
    used = 0;
    while (n > 0) {
        lchar(buf,used++,rec[0]);
        lchar(buf,used++,rec[1]&0377);
        lchar(buf,used++,(rec[1]>>8)&0377);
        if (used == 255) {
            wbytes(buf,used);
            used = 0;
        }
        n = relnext(rel,obj,rec);
    }
    if (n < 0) exit(1);
    if (used) wbytes(buf,used);
}

wbytes(buf, size) {
    extrn write, exit;
    if (write(1,buf,size) != size) exit(2);
}
