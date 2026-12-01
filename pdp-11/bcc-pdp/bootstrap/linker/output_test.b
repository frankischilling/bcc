main() {
    extrn read, close, exit, owinit, owwrite, owdone;
    auto hdr 5, sizes 3, s 2, buf 64, mode, n;
    if (read(0,hdr,10)!=10) exit(10);
    mode=load(hdr,8);
    sizes[0]=load(hdr,2);
    sizes[1]=load(hdr,4);
    sizes[2]=load(hdr,6);
    if (mode==1) close(1);
    if (owinit(s,1,load(hdr,0),sizes)<0) exit(11);
    if (mode==2) close(1);
    n=read(0,buf,128);
    while (n>0) {
        if (owwrite(s,buf,n)<0) {
            if (mode==2) {
                if (owwrite(s,buf,0)>=0) exit(14);
            }
            exit(12);
        }
        n=read(0,buf,128);
    }
    if (n<0 | owdone(s)<0) exit(13);
    if (owdone(s)>=0 | owwrite(s,buf,0)>=0) exit(15);
    return(0);
}

load(buf, i) {
    extrn char;
    return(char(buf,i)|(char(buf,i+1)<<8));
}
