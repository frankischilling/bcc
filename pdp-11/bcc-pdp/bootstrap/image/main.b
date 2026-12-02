imgusage(){
    errinit();bouts("usage: image [-r] [-s marker] output input ...*n");return(1);
}
main(){
    extrn argv,open,close,creat,seek,phase,pc,origin,ncount,tok,binfd;
    extrn obmode,nobsy,rbase,filepos;
    auto pass,i,fd,size,first,out,done,reloc;
    if(argv[0]<3)return(imgusage());
    first=2;done=0;reloc=0;
    if(nameeq(argv[first],"-r")){reloc=1;first++;}
    if(nameeq(argv[first],"-s")){
        if(argv[0]<first+3)return(imgusage());
        done=argv[first+1];first=first+2;
    }
    if(argv[0]<=first)return(imgusage());
    out=argv[first++];
    if(done)if(nameeq(done,out))fatal("marker is the output file");
    i=first;while(i<=argv[0]){
        if(nameeq(out,argv[i]))fatal("output is an input file");
        if(done)if(nameeq(done,argv[i]))fatal("marker is an input file");i++;
    }
    initops();obmode=reloc;pass=1;size=0;
    while(pass<=2){
        phase=pass;pc=0;origin=16396;i=0;while(i<10)ncount[i++]=0;
        if(obmode)origin=040000;
        if(pass==2){
            i=036;if(obmode)i=016;
            binfd=creat(out,i);if(binfd<0)fatal("cannot create output");
            if(obmode){
                header(0407);header(size);header(0);header(0);
                header(nobsy*12);header(0);header(0);header(0);
                rbase=16+size;
            }
            else{header(0405);header(size+12);header(0);header(0);header(0);header(0);}
        }
        i=first;
        while(i<=argv[0]){
            fd=open(argv[i],0);if(fd<0)fatal("cannot open source");lexinit(fd);next();
            while(tok){if(tok==10|tok==';')next();else stmt();}
            if(close(fd)<0)fatal("input close failed");i++;
        }
        if(pc&1)ebyte(0);
        if(pass==1){
            size=pc;
            if(obmode)if(size>(16368-nobsy*12)/2)fatal("relocatable object exceeds 16 KB");
        }
        else{
            if(size!=pc)fatal("image phase mismatch");
            bflush();
            if(obmode){
                rflush();filepos=rbase;
                if(seek(binfd,filepos,0)<0)fatal("symbol table seek failed");
                outsyms();bflush();
            }
            if(close(binfd)<0)fatal("output close failed");
        }
        pass++;
    }
    if(done)markok(done);return(0);
}
