main() {
    extrn argv, open, close, write, lchar, exit, arinit, arnext;
    extrn obinit, obnext, obread;
    auto fd, member, archive 3, state 10, header 8, data 29;
    fd = 0;
    if (argv[0] > 1) {
        fd = open(argv[2],0);
        if (fd < 0) exit(3);
    }
    if (argv[0] > 2) {
        if (arinit(archive,fd) < 0) exit(1);
        member = arnext(archive,header);
        while (member > 0) {
            if (write(1,header,16) != 16) exit(2);
            dump(state,archive,1,header,data);
            member = arnext(archive,header);
        }
        if (member < 0) exit(1);
    } else dump(state,fd,0,header,data);
    if (fd) if (close(fd) < 0) exit(3);
    exit(0);
}

dump(state, source, archived, header, data) {
    extrn obinit, obnext, obread, write, lchar, exit;
    auto n, part, tag 1, size;
    size = obinit(state,source,archived,header);
    if (size < 0) exit(1);
    if (write(1,header,size) != size) exit(2);
    part = obnext(state);
    while (part > 0) {
        size = state[3];
        lchar(tag,0,part);
        if (write(1,tag,1) != 1) exit(2);
        lchar(tag,0,size&0377);
        lchar(tag,1,(size>>8)&0377);
        if (write(1,tag,2) != 2) exit(2);
        n = obread(state,data,56);
        while (n > 0) {
            if (write(1,data,n) != n) exit(2);
            n = obread(state,data,56);
        }
        if (n < 0) exit(1);
        part = obnext(state);
    }
    if (part < 0) exit(1);
}
