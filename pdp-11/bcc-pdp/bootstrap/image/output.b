obuf[128]; opos 0; binfd 0; filepos 0;
rbuf[128]; rpos 0; rbase 0;

bflush(){
    extrn opos,obuf,binfd,filepos,write;
    if(opos)if(write(binfd,obuf,opos)!=opos)fatal("output write failed");
    filepos=+opos;opos=0;
}
bput(v){extrn opos,obuf,lchar;lchar(obuf,opos++,v&255);if(opos==256)bflush();}
header(v){bput(v);bput(v>>8);}
rflush(){
    extrn rpos,rbase,rbuf,binfd,filepos,write,seek;
    if(!rpos)return;
    bflush();
    if(seek(binfd,rbase,0)<0)fatal("relocation seek failed");
    if(write(binfd,rbuf,rpos)!=rpos)fatal("relocation write failed");
    if(seek(binfd,filepos,0)<0)fatal("output seek failed");
    rbase=+rpos;rpos=0;
}
emit(v,tag){
    extrn pc,phase,obmode,rpos,rbuf,lchar;
    if(pc>=16372)fatal("native image exceeds 16 KB");
    if(phase==2){
        bput(v);
        if(obmode&!(pc&1)){
            lchar(rbuf,rpos++,tag&255);lchar(rbuf,rpos++,(tag>>8)&255);
            if(rpos==256)rflush();
        }
    }
    pc++;
}
ebyte(v){emit(v,0);}
wordtag(v,tag){extrn pc;if(pc&1)fatal("unaligned word");emit(v,tag);emit(v>>8,0);}
eword(v){wordtag(v,0);}
address(v,kind){extrn origin;if(kind==3)return(norm16(v+origin));return(v);}
aword(v,kind,relative){
    extrn origin,pc,obmode;
    auto tag;
    tag=0;
    if(obmode){
        tag=relative;
        if(kind==3)tag=tag+2;
        if(kind>=32)tag=tag+8+((kind-32)<<4);
    }
    if(relative){
        v=v-pc-2;
        if(!obmode|kind<32)if(kind!=3)v=v-origin;
    }
    else v=address(v,kind);
    wordtag(v,tag);
}
