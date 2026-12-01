/* Concatenate the named files, or copy standard input when there are none. */
cpfd(fd) {
    extrn read, write, char, lchar;
    auto buf 64, n, k, i;
    while ((n=read(fd,buf,128))>0) {
        while (n) {
            k=write(1,buf,n);
            if (k<=0) return(1);
            n=-k;
            i=0;
            while (i<n) { lchar(buf,i,char(buf,k+i)); i++; }
        }
    }
    return(n<0);
}

main() {
    extrn argv, open, close, cpfd, write;
    auto i, fd, status;
    if (argv[0]==1) return(cpfd(0));
    i=2;
    while (i<=argv[0]) {
        fd=open(argv[i++],0);
        if (fd<0) { write(2,"cat: open*n",10); return(1); }
        status=cpfd(fd);
        if (close(fd)<0 | status) return(1);
    }
    return(0);
}
