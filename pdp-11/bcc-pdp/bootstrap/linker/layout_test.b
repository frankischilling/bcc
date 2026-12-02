main() {
    extrn read, write, char, lchar, exit;
    auto state 7, rows 24, sizes 3, buf 4, byte 1, n;
    start(state,rows,sizes);
    n = read(0,buf,8);
    while (n > 0) {
        while (n < 8) {
            if (read(0,byte,1)!=1) exit(1);
            lchar(buf,n++,char(byte,0));
        }
        step(state,rows,sizes,buf);
        if (write(1,buf,8)!=8) exit(2);
        n = read(0,buf,8);
    }
    if (n < 0) exit(1);
    exit(0);
}

start(s, rows, sizes) {
    extrn layinit;
    layinit(s,rows,0,0405);
    sizes[0] = 0;
    sizes[1] = 0;
    sizes[2] = 0;
}

step(s, rows, sizes, buf) {
    extrn layinit, layadd, laydone;
    auto op, a, b, c, result, row;
    op = wordat(buf,0);
    a = wordat(buf,2);
    b = wordat(buf,4);
    c = wordat(buf,6);
    if (!op) {
        if (b > 4) result = -1;
        else result = layinit(s,rows,b,a);
    } else if (op == 1) result = layadd(s,a,b,c);
    else if (op == 2) result = laydone(s,a,sizes);
    else {
        if (a < 0 | a >= s[2]) result = -1;
        else {
            row = &rows[6*a];
            result = 0;
            place(buf,row[3],row[4],row[5]);
            goto done;
        }
    }
    place(buf,sizes[0],sizes[1],sizes[2]);
 done:
    putword(buf,0,result);
}

place(buf, a, b, c) {
    putword(buf,2,a);
    putword(buf,4,b);
    putword(buf,6,c);
}

wordat(buf, i) {
    extrn char;
    return(char(buf,i)|(char(buf,i+1)<<8));
}

putword(buf, i, value) {
    extrn lchar;
    lchar(buf,i,value&0377);
    lchar(buf,i+1,(value>>8)&0377);
}
