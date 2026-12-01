main() {
    extrn argv, char, exit, glinit, gladd, arselect;
    auto gl 4, table 96, plan 18, names 96, magic, cap, status, i;
    if (argv[0] != 4) exit(3);
    magic = 0407;
    if (char(argv[2],0) == '5') magic = 0405;
    if (glinit(gl,table,16,magic) < 0) exit(3);
    if (gladd(gl,"front*0",040,0) != 1) exit(3);
    plan[0] = char(argv[3],0)-'0';
    cap = char(argv[4],0)-'0';
    status = arselect(gl,0,plan,names,cap);
    put(status);
    if (status < 0) exit(1);
    put(plan[1]);
    i = 0;
    while (i < plan[1]) put(plan[2+i++]);
    put(gl[2]);
    i = 0;
    while (i < gl[2]) {
        put(table[6*i+4]);
        put(table[6*i+5]);
        i++;
    }
    exit(0);
}

put(value) {
    extrn lchar, write, exit;
    auto buf 1;
    lchar(buf,0,value&0377);
    lchar(buf,1,(value>>8)&0377);
    if (write(1,buf,2) != 2) exit(3);
}
