main() {
    extrn creat,open,write,read,close,seek,char,unlink,putchar;
    auto fd,b 1;
    fd=creat("seekfile",016);
    if(fd<0) return(1);
    if(write(fd,"ABC",3)!=3) return(2);
    if(close(fd)<0) return(3);
    fd=open("seekfile",0);
    if(fd<0) return(4);
    if(seek(fd,65535,0)<0) return(5);
    if(seek(fd,1,1)<0) return(6);
    if(read(fd,b,1)!=1) return(7);
    if(char(b,0)!='A') return(8);
    if(seek(fd,0,0)<0) return(9);
    if(seek(fd,-1,1)<0) return(10);
    if(read(fd,b,1)!=0) return(11);
    if(seek(fd,-4,2)<0) return(12);
    if(read(fd,b,1)!=0) return(13);
    if(close(fd)<0) return(14);
    if(unlink("seekfile")<0) return(15);
    putchar('OK'); putchar('*n'); return(0);
}
