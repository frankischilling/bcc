/* 7! is the largest factorial representable by a signed PDP-11 word. */
fact(n) {
    if (n<=1) return(1);
    return(n*fact(n-1));
}

main() {
    extrn argv, fact, char, printn, putchar, putstr;
    auto n, i, c;
    n=5;
    if (argv[0]>2) goto usage;
    if (argv[0]==2) {
        i=n=0;
        while ((c=char(argv[2],i))!=0) {
            if (c<'0' | c>'9') goto usage;
            n=n*10+c-'0';
            if (n>7) goto usage;
            i++;
        }
        if (!i) goto usage;
    }
    printn(fact(n),10);
    putchar('*n');
    return(0);
usage:
    putstr("usage: fact [0-7]*n");
    return(1);
}
