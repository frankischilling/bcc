layout() {
    extrn dbuf,taghead,tagtail,dnm,gname,scls,soff,ssize,scode,nsy,snam;
    extrn litaddr,nlits,lcell,ownargv,char,lchar,close,firstch;
    auto fd,gkind,gcount,ginit,s,n,i,current;
    fd=reopen();gkind=0;current= -1;
    while(nextrec()) {
        if(firstch!='g' & firstch!='p' & firstch!='e' & firstch!='S' & firstch!='G' & firstch!='l') goto next;
        if(firstch=='p') if(!(taghead=='pr' & !tagtail)) goto next;
        if(firstch=='l') if(!(taghead=='lv' & !tagtail)) goto next;
        if(taghead=='ex' & !tagtail) {nxtnam(dbuf,dnm);refsym(dnm);goto next;}
        if((taghead=='gv' & tagtail=='b') | (taghead=='gv' & tagtail=='p')) {
            if(gkind) fatal("nested global");
            nxtnam(dbuf,gname);gcount=nxti(dbuf);ginit=0;
            if(gcount<0) fatal("negative global size");
            gkind=1;if(taghead=='gv' & tagtail=='p') gkind=2;
            goto next;
        }
        if((taghead=='gv' & tagtail=='c') | (taghead=='gv' & tagtail=='n') | (taghead=='gv' & tagtail=='l')) {
            if(!gkind) fatal("initializer outside global");
            if(taghead=='gv' & tagtail=='n') {nxtnam(dbuf,dnm);refsym(dnm);}
            ginit++;goto next;
        }
        if(taghead=='gv' & tagtail=='e') {
            if(!gkind) fatal("global end without definition");
            n=gcount;if(ginit>n) n=ginit;
            s=defsym(gname,gkind,n+(gkind==2));
            if(tageq(gname,"argv")) ownargv=1;
            gkind=0;goto next;
        }
        if(taghead=='pr' & !tagtail) {
            nxtnam(dbuf,dnm);current=defsym(dnm,3,1);
            if(tageq(dnm,"argv")) ownargv=1;
            goto next;
        }
        if(taghead=='ep' & !tagtail) {
            if(current<0) fatal("epilogue outside function");
            ssize[current]=nxti(dbuf);current= -1;goto next;
        }
        if((taghead=='Sl' & tagtail=='it') | (taghead=='Gl' & tagtail=='it')) {
            n=nxti(dbuf);if(n<0 | n>256) fatal("invalid literal size");
            if(nlits>=512) fatal("too many literals");
            litaddr[nlits++]=alloc((n+1)/2);goto next;
        }
        if(taghead=='lv' & !tagtail) {
            i=findlab(nxti(dbuf));
            if(lcell[i]) fatal("duplicate label cell");
            lcell[i]=alloc(1);goto next;
        }
     next:;
    }
    if(close(fd)<0) fatal("input close failed");
    if(gkind) fatal("unfinished global");
    if(current>=0) fatal("unfinished function");
    i=0;
    while(i<nsy) {
        if(scls[i]==0) {
            n=0;while(n<9) {lchar(dnm,n,char(snam,i*9+n));n++;}
            n=prim(dnm);
            if(n==0) if(!tageq(dnm,"argv")) fatal("unresolved external");
            scls[i]=4;if(n==0) scls[i]=5;
            soff[i]=alloc(1);ssize[i]=1;scode[i]=n;
        }
        i++;
    }
    if(symlit("main")<0) fatal("missing main");
}
