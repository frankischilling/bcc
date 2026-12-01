/* Buffer compiler output in 256-byte blocks; write diagnostics immediately. */
lineno 1;
outfd 1;
outdiag 0;
nlab 0;

obufio[128]; oposio 0; outrem 0; owide 1;
oflush() {
    extrn oposio,obufio,outfd,outrem,owide,write,close,exit,fatal;
    if (!oposio) return;
    if (!owide) {
        /* A negative 16-bit count still has at least 32768 bytes. */
        if (outrem >= 0 & oposio > outrem) {
            oposio=0;
            close(outfd);
            fatal("output exceeds Unix V1 file size");
        }
        outrem =- oposio;
    }
    if (write(outfd,obufio,oposio)!=oposio) exit(1);
    oposio=0;
}
outinit(fd) {
    extrn outfd,outdiag,outrem;
    oflush();outfd=fd;outdiag=0;outrem=0177777;
}
outlim(on) {
    extrn owide;
    owide = !on;
}
outc(c) {
    extrn outfd,outdiag,lchar,write,exit,obufio,oposio;
    auto b 1;
    if(!outdiag){lchar(obufio,oposio++,c);if(oposio==256)oflush();return;}
    lchar(b,0,c);
    if(write(outfd,b,1)!=1){if(write(1,b,1)==1)return;exit(1);}
}
/* IC buffers are NUL-terminated; B source literals end with EOT. */
outs(s) {
    extrn char;
    auto i,c;
    i=0;
    while(c=char(s,i++)) outc(c);
}
bouts(s) {
    extrn char;
    auto i,c;
    i=0;
    while((c=char(s,i++))!=4) {
        if(c==0) return;
        outc(c);
    }
}
