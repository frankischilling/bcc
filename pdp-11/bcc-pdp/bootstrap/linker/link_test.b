main() {
    extrn argv, arinit, arnext, open, close, exit;
    auto fd, ar 3, head 8, n;
    if (argv[0] == 1) {
        words();
        exit(0);
    }
    fd = open(argv[2],0);
    if (fd < 0) exit(3);
    if (argv[0] > 2) {
        if (arinit(ar,fd) < 0) exit(1);
        n = arnext(ar,head);
        while (n > 0) {
            names(ar,1);
            n = arnext(ar,head);
        }
        if (n < 0) exit(1);
    } else names(fd,0);
    if (close(fd) < 0) exit(3);
    exit(0);
}

names(source, archive) {
    extrn obinit, obnext, obread, exit;
    auto obj 10, head 8, buf 128, part, n;
    if (obinit(obj,source,archive,head) < 0) exit(1);
    part = obnext(obj);
    while (part > 0) {
        if (part == 5) symdump(obj,buf);
        else {
            n = obread(obj,buf,256);
            while (n > 0) n = obread(obj,buf,256);
            if (n < 0) exit(1);
        }
        part = obnext(obj);
    }
    if (part < 0) exit(1);
}

symdump(obj, buf) {
    extrn symnext, write, exit;
    auto fields 2, n;
    n = symnext(obj,buf,fields);
    while (n > 0) {
        putword(buf,8,fields[0]);
        putword(buf,10,fields[1]);
        if (write(1,buf,12) != 12) exit(2);
        n = symnext(obj,buf,fields);
    }
    if (n < 0) exit(1);
}

putword(buf, pos, value) {
    extrn lchar;
    lchar(buf,pos,value&0377);
    lchar(buf,pos+1,(value>>8)&0377);
}

words() {
    extrn read, obfill, obword, relref, write, exit;
    auto raw 12, input 2, args 12, i, n, index, result;
    input[0] = 0;
    input[1] = 0;
    n = read(0,raw,1);
    while (n > 0) {
        if (obfill(input,raw,1,12) < 0) exit(1);
        if (obfill(input,raw,12,24) < 0) exit(1);
        i = 0;
        while (i < 12) {
            args[i] = obword(raw,2*i);
            i++;
        }
        index = relref(args[0],&args[1],args[3],args[11]);
        putword(raw,0,index);
        result = 0;
        if (index != -1) result = apply(args);
        putword(raw,2,result);
        if (write(1,raw,4) != 4) exit(2);
        n = read(0,raw,1);
    }
    if (n < 0) exit(1);
}

apply(a) {
    extrn apply5, apply7;
    auto deltas 4;
    if (a[0] == 0405) return(apply5(&a[1],a[3],a[7],a[4],a[5]));
    deltas[0] = 0;
    deltas[1] = a[7];
    deltas[2] = a[8];
    deltas[3] = a[9];
    return(apply7(&a[1],a[3],deltas,a[10],a[5],a[6]));
}
