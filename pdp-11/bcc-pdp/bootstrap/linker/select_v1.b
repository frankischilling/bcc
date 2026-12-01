main() {
    extrn argv, char, write, glinit, gladd, arselect;
    auto gl 4, table 24, plan 6, names 12, magic, i;
    magic = 0407;
    if (char(argv[2],0) == '5') magic = 0405;
    glinit(gl,table,4,magic);
    gladd(gl,"front*0",040,0);
    plan[0] = 4;
    if (arselect(gl,0,plan,names,2) < 0) {
        charout(21);
        return(1);
    }
    i = 0;
    while (i < plan[1]) {
        charout(plan[2+i]);
        i++;
    }
    return(0);
}
charout(n) {
    extrn lchar, write;
    auto byte 1;
    lchar(byte,0,n+'0');
    write(1,byte,1);
}
