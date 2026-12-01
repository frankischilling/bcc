/* Copy one file to another through a 128-byte buffer. */
main() {
    extrn argv, open, creat, read, write, close, stat, fstat, putstr, char, lchar;
    auto in, out, n, k, i, buf 64, src 20, dst 20, status;
    if (argv[0]!=3) { putstr("usage: copy from to*n"); return(1); }
    in=open(argv[2],0);
    if (in<0) { putstr("copy: open*n"); return(1); }
    if (fstat(in,src)<0) { close(in); return(1); }
    if (stat(argv[3],dst)>=0) if (src[0]==dst[0]) {
        putstr("copy: same inode number*n"); close(in); return(1);
    }
    out=creat(argv[3],016);
    if (out<0) { putstr("copy: creat*n"); close(in); return(1); }
    status=1;
    while ((n=read(in,buf,128))>0) {
        while (n) {
            k=write(out,buf,n);
            if (k<=0) goto done;
            n=-k;
            i=0;
            while (i<n) { lchar(buf,i,char(buf,k+i)); i++; }
        }
    }
    if (n==0) status=0;
done:
    if (close(in)<0) status=1;
    if (close(out)<0) status=1;
    return(status);
}
