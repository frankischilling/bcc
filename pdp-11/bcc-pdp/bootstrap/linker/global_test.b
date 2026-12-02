main() {
    extrn read, write, char, lchar, exit, obfill, obword, glinit;
    auto gl 4, table 48, raw 7, name 4, input 2, n, op, type, value, i;
    input[0] = 0;
    input[1] = 0;
    if (glinit(gl,table,0,0407) < 0) exit(1);
    n = read(0,raw,1);
    while (n > 0) {
        if (obfill(input,raw,1,13) < 0) exit(1);
        op = char(raw,0);
        type = obword(raw,9);
        value = obword(raw,11);
        i = 0;
        while (i < 8) {
            lchar(name,i,char(raw,i+1));
            i++;
        }
        step(gl,table,op,name,type,value,raw);
        if (write(1,raw,8) != 8) exit(2);
        n = read(0,raw,1);
    }
    if (n < 0) exit(1);
    exit(0);
}

step(gl, table, op, name, type, value, raw) {
    extrn glinit, gladd, glneed, glfind, glentry, glhint, glplace, exit;
    auto status, entry, ix, count;
    if (!op) {
        if (value > 8) exit(1);
        status = glinit(gl,table,value,type);
    } else if (op == 1) status = gladd(gl,name,type,value);
    else if (op == 2) status = glneed(gl,name,type);
    else if (op == 4) status = glhint(gl,name,type,value);
    else {
        count = 0;
        status = glplace(gl,value,&count);
        goto emit;
    }
    count = gl[2];
 emit:
    ix = glfind(gl,name);
    entry = glentry(gl,ix);
    putword(raw,0,status);
    putword(raw,2,count);
    if (entry) {
        putword(raw,4,entry[4]);
        putword(raw,6,entry[5]);
    } else {
        putword(raw,4,0);
        putword(raw,6,0);
    }
}

putword(buf, pos, value) {
    extrn lchar;
    lchar(buf,pos,value&0377);
    lchar(buf,pos+1,(value>>8)&0377);
}
