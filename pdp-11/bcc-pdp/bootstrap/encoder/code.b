fnidx -1; retid 0; litno 0; pending 0; paddr 0;
boolout(no,end) {
    branch(no);number(1);jump(end);label(no);number(0);label(end);
}
codeone() {
    extrn dbuf,taghead,tagtail,dnm,fnidx,retid,ssize,scode,soff,cp,phase,pending,paddr;
    auto a,b,s;
    if(taghead=='ex' & !tagtail) {nxtnam(dbuf,dnm);s=symfnd(dnm);paddr=soff[s];pending=1;return(1);}
    if(taghead=='n' & !tagtail) {number(nxti(dbuf));return(1);}
    if(taghead=='ps' & !tagtail) {e0(8);return(1);}
    if(taghead=='lc' & !tagtail) {e1(13,nxti(dbuf));return(1);}
    if(taghead=='dr' & !tagtail) {e0(15);return(1);}
    if(taghead=='cl' & !tagtail) {e1(10,nxti(dbuf));return(1);}
    if(taghead=='ar' & !tagtail) {e1(14,nxti(dbuf));return(1);}
    if(taghead=='bi' & tagtail=='n') {e1(9,nxti(dbuf));return(1);}
    if(taghead=='bf' & !tagtail) {branch(nxti(dbuf));return(1);}
    if(taghead=='lb' & !tagtail) {label(nxti(dbuf));return(1);}
    if(taghead=='jm' & !tagtail) {jump(nxti(dbuf));return(1);}
    if(taghead=='as' & !tagtail) {e0(16);return(1);}
    if(taghead=='rt' & !tagtail) {if(fnidx<0) fatal("return outside function");jump(retid);return(1);}
    if(taghead=='pr' & !tagtail) {
        if(fnidx>=0) fatal("nested function");
        nxtnam(dbuf,dnm);fnidx=symfnd(dnm);a=nxti(dbuf);retid=nxti(dbuf);
        if(phase==2) scode[fnidx]=cp;
        else if(scode[fnidx]!=cp) fatal("function layout changed");
        e1(11,ssize[fnidx]);return(1);
    }
    if(taghead=='ep' & !tagtail) {
        if(fnidx<0) fatal("epilogue outside function");
        label(retid);e0(12);fnidx= -1;return(1);
    }
    if(taghead=='go' & tagtail=='r') {e0(17);return(1);}
    if(taghead=='ix' & !tagtail) {e1(9,43);return(1);}
    return(0);
}
codetwo() {
    extrn dbuf,taghead,tagtail,lcell;
    auto a,b,c,i;
    if((taghead=='bi' & tagtail=='nc') | (taghead=='ca' & tagtail=='c')) {
        a=nxti(dbuf);b=nxti(dbuf);c=nxti(dbuf);
        i=9;if(taghead=='ca' & tagtail=='c') i=21;
        e1(i,a);boolout(b,c);return(1);
    }
    if(taghead=='uo' & !tagtail) {e1(18,nxti(dbuf));return(1);}
    if(taghead=='uo' & tagtail=='n') {
        a=nxti(dbuf);b=nxti(dbuf);e1(18,33);boolout(a,b);return(1);
    }
    if((taghead=='po' & !tagtail) | (taghead=='pi' & !tagtail)) {
        a=nxti(dbuf);b=1;if(!a) b= -1;
        i=19;if(taghead=='pi' & !tagtail) i=20;
        e1(i,b);return(1);
    }
    if(taghead=='vi' & !tagtail) {a=nxti(dbuf);b=nxti(dbuf);e2(22,a,b);return(1);}
    if(taghead=='ca' & !tagtail) {e1(21,nxti(dbuf));return(1);}
    if(taghead=='la' & !tagtail) {
        i=findlab(nxti(dbuf));if(!lcell[i]) fatal("missing label cell");
        number(lcell[i]);return(1);
    }
    return(0);
}
codethr() {
    extrn dbuf,taghead,tagtail,litaddr,litno,nlits,cp;
    auto a,b,c,d;
    if(taghead=='tq' & !tagtail) {branch(nxti(dbuf));return(1);}
    if(taghead=='tc' & !tagtail) {a=nxti(dbuf);b=nxti(dbuf);jump(b);label(a);return(1);}
    if((taghead=='te' & !tagtail) | (taghead=='ao' & tagtail=='e')) {label(nxti(dbuf));return(1);}
    if(taghead=='ao' & !tagtail) {
        a=nxti(dbuf);b=nxti(dbuf);
        if(a) branch(b);else {e1(7,cp+4);jump(b);}
        return(1);
    }
    if(taghead=='sw' & tagtail=='b') {e0(8);jump(nxti(dbuf));return(1);}
    if(taghead=='sw' & tagtail=='c') {
        a=nxti(dbuf);b=nxti(dbuf);c=nxti(dbuf);d=nxti(dbuf);
        jump(d);label(a);e0(23);e0(8);number(c);e1(9,100);
        branch(b);e0(24);label(d);return(1);
    }
    if(taghead=='sw' & tagtail=='x') {
        a=nxti(dbuf);b=nxti(dbuf);jump(b);label(a);e0(24);label(b);return(1);
    }
    if((taghead=='Sl' & tagtail=='it') | (taghead=='Gl' & tagtail=='it')) {
        if(litno>=nlits) fatal("invalid literal count");
        if(taghead=='Sl' & tagtail=='it') number(litaddr[litno]);
        litno++;return(1);
    }
    if(taghead=='st' & !tagtail) {
        a=nxti(dbuf);if(a<0 | a>=nlits) fatal("invalid literal reference");
        number(litaddr[a]);return(1);
    }
    if((taghead=='gv' & tagtail=='b') | (taghead=='gv' & tagtail=='p') | (taghead=='gv' & tagtail=='c') | (taghead=='gv' & tagtail=='n')) return(1);
    if((taghead=='gv' & tagtail=='l') | (taghead=='gv' & tagtail=='e') | (taghead=='lv' & !tagtail)) return(1);
    return(0);
}
codeemit() {
    extrn fnidx,litno,close,dbuf,taghead,tagtail,pending,paddr;
    auto fd;
    fd=reopen();fnidx= -1;litno=0;pending=0;
    while(nextrec()) {
        if(pending) {
            pending=0;
            if(taghead=='dr' & !tagtail) {e1(2,paddr);goto next;}
            number(paddr);
        }
        if(codeone()) goto next;
        if(codetwo()) goto next;
        if(!codethr()) {outs(dbuf);outc('*n');fatal("unsupported record");}
     next:;
    }
    if(pending) {number(paddr);pending=0;}
    if(close(fd)<0) fatal("input close failed");
    if(fnidx>=0) fatal("unfinished function");
}
