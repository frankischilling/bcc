/* Compare two files byte by byte. */
main() {
    extrn argv, open, read, close, write, char;
    auto f, g, a 64, b 64, i, j, n, m, status;
    if (argv[0]!=3) { write(2,"usage: cmp f1 f2*n",17); return(1); }
    f=open(argv[2],0);
    if (f<0) { write(2,"cmp: open f1*n",13); return(1); }
    g=open(argv[3],0);
    if (g<0) { write(2,"cmp: open f2*n",13); close(f); return(1); }
    i=j=n=m=0;
    status=1;
    while (1) {
        if (i==n) { n=read(f,a,128); i=0; }
        if (j==m) { m=read(g,b,128); j=0; }
        if (n<0 | m<0) { write(2,"cmp: read*n",10); goto done; }
        if (n==0 | m==0) {
            if (n!=m) goto diff;
            if (write(1,"same*n",5)==5) status=0;
            goto done;
        }
        if (char(a,i++)!=char(b,j++)) goto diff;
    }
diff:
    write(1,"differ*n",7);
done:
    if (close(f)<0) status=1;
    if (close(g)<0) status=1;
    return(status);
}
