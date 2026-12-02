/* Link objects and archives to a stripped executable on standard output. */
lnlay[7]; lnrows[576]; lnpath[96]; lnord[96];
lnsym[4]; lnnames[1536]; lnplan[98]; lnscr[384];
lnout[2]; lnrefs[512];

main() {
    extrn argv, lnlay, lnrows, lnsym, lnnames, lnout;
    extrn layinit, laydone, glinit, glsize, glreset, glplace;
    extrn owinit, owdone, ldready;
    auto magic, i, name, sizes 3, common, used;

    magic = lnmagic(argv);
    if (!magic) return(lnerr("usage: link [-u name] object ... >image*n",40));
    if (layinit(lnlay,lnrows,96,magic) < 0 | glinit(lnsym,lnnames,256,magic) < 0)
        return(1);
    i = 2;
    while (i <= argv[0]) {
        name = argv[i++];
        if (lnoption(name)) {
            if (i > argv[0]) goto input;
            if (lnundef(argv[i++]) < 0) goto input;
        } else if (lnfile(name) < 0) goto input;
    }

    if (glsize(lnsym,0,&common) < 0) goto place;
    if (laydone(lnlay,common,sizes) < 0) goto place;
    glreset(lnsym);
    i = 0;
    while (i < lnlay[2]) if (lnadjust(i++) < 0) goto place;
    if (glplace(lnsym,(sizes[0]+sizes[1])&0177777,&used) < 0) goto place;
    if (common != used | ldready(lnsym) < 0) goto place;

    if (owinit(lnout,1,magic,sizes) < 0) goto output;
    if (lnemit(1) < 0) goto output;
    if (lnemit(2) < 0) goto output;
    if (owdone(lnout) < 0) goto output;
    return(0);
 input:
    return(lnerr("link: invalid input or table full*n",34));
 place:
    return(lnerr("link: unresolved symbol or invalid placement*n",45));
 output:
    return(lnerr("link: invalid relocation or output error*n",41));
}

lnerr(message, size) {
    extrn write;
    write(2,message,size);
    return(1);
}

lnoption(name) {
    extrn char;
    auto end;
    if (char(name,0) != '-') return(0);
    if (char(name,1) != 'u') return(0);
    end = char(name,2);
    return(!end | end == 4);
}

lnundef(name) {
    extrn lnsym, glstage, char, lchar;
    auto raw 4, i, c;
    i = 0;
    c = char(name,0);
    if (!c | c == 4) return(-1);
    while (c != 0 & c != 4) {
        if (i == 8) return(-1);
        lchar(raw,i++,c);
        c = char(name,i);
    }
    while (i < 8) lchar(raw,i++,0);
    return(glstage(lnsym,raw,040,0));
}

lnkind(name) {
    extrn open, close, arfill, obword;
    auto fd, raw 1, n;
    fd = open(name,0);
    if (fd < 0) return(-1);
    n = arfill(fd,raw,2);
    if (close(fd) < 0 | n != 1) return(-1);
    return(obword(raw,0));
}

lnmagic(args) {
    extrn close;
    auto i, kind, fd, ar 3, head 8, obj 10, name;
    i = 2;
    while (i <= args[0]) {
        name = args[i++];
        if (lnoption(name)) {
            i++;
            goto next;
        }
        kind = lnkind(name);
        if (kind == 0405 | kind == 0407) return(kind);
        if (kind != 0177555) return(0);
        fd = lnopen(name,0,obj,ar,head);
        if (fd == -1) return(0);
        if (fd >= 0) {
            if (close(fd) < 0) return(0);
            return(obj[4]);
        }
     next:;
    }
    return(0);
}

lnopen(name, ordinal, obj, ar, head) {
    extrn open, close, arfind, obinit;
    auto fd, result;
    fd = open(name,0);
    if (fd < 0) return(-1);
    if (ordinal < 0) result = obinit(obj,fd,0,head);
    else {
        result = arfind(ar,fd,ordinal);
        if (!result) result = obinit(obj,ar,1,head);
    }
    if (result < 0) {
        if (close(fd) < 0) return(-1);
        return(result);
    }
    return(fd);
}

lnfile(name) {
    extrn lnlay, lnsym, lnplan, lnscr, arselect, open, close;
    auto kind, fd, result, i;
    kind = lnkind(name);
    if (kind == lnlay[3]) return(lnkeep(name,-1));
    if (kind != 0177555) return(-1);
    fd = open(name,0);
    if (fd < 0) return(-1);
    lnplan[0] = lnlay[1]-lnlay[2];
    result = arselect(lnsym,fd,lnplan,lnscr,64);
    if (close(fd) < 0 | result < 0) return(-1);
    i = 0;
    while (i < lnplan[1]) if (lnkeep(name,lnplan[2+i++]) < 0) return(-1);
    return(0);
}

lnkeep(name, ordinal) {
    extrn lnlay, lnpath, lnord, lnsym, layadd, close, lddefs, obfind;
    auto obj 10, ar 3, head 8, fd, slot, result, part;
    fd = lnopen(name,ordinal,obj,ar,head);
    if (fd < 0) return(-1);
    result = -1;
    if (obj[4] != lnlay[3]) goto done;
    slot = lnlay[2];
    if (layadd(lnlay,obj[5],obj[6],lnbss(obj,head)) < 0) goto done;
    if (ordinal < 0) {
        part = obfind(obj,5);
        if (part < 0) goto done;
        if (part) if (lddefs(lnsym,obj,0) < 0) goto done;
        if (obfind(obj,0) < 0) goto done;
    }
    lnpath[slot] = name;
    lnord[slot] = ordinal;
    result = 0;
 done:
    if (close(fd) < 0) return(-1);
    return(result);
}

lnadjust(slot) {
    extrn lnlay, lnrows, lddelta;
    auto row, d 4;
    row = &lnrows[6*slot];
    lddelta(d,row,lnlay[3]);
    return(lnsyms(slot,row,d));
}

lnsyms(slot, row, d) {
    extrn lnsym, lnrefs, obfind, lddefs, ldbind, close;
    auto ar 3, obj 10, fd, part;
    fd = lnvalid(slot,obj,ar,row);
    if (fd < 0) return(-1);
    part = obfind(obj,5);
    if (part > 0) {
        if (d) part = lddefs(lnsym,obj,d);
        else part = ldbind(lnsym,obj,lnrefs,512);
    }
    if (close(fd) < 0) return(-1);
    return(part);
}

lnemit(part) {
    extrn lnlay, lnrows;
    auto i, row, pad;
    pad = part == 1 & lnlay[3] == 0405;
    i = 0;
    while (i < lnlay[2]) {
        row = &lnrows[6*i];
        if (row[part-1]) if (lncopy(i,part,row) < 0) return(-1);
        i++;
        if (pad & i < lnlay[2])
            if (lnzero(row[2]) < 0) return(-1);
    }
    return(0);
}

lncopy(slot, part, row) {
    extrn lnout, lnrefs, obfind, lddelta, ldemit, close;
    auto left 10, right 10, la 3, ra 3, d 4;
    auto l, r, result;
    if (lnsyms(slot,row,0) < 0) return(-1);

    l = lnvalid(slot,left,la,row);
    if (l < 0) return(-1);
    r = lnvalid(slot,right,ra,row);
    result = -1;
    if (r < 0) goto done;
    if (obfind(left,part) != part) goto done;
    if (obfind(right,part+2) != part+2) goto done;
    lddelta(d,row,left[4]);
    result = ldemit(left,right,lnrefs,d,040000,lnout);
    if (!result) result = obfind(right,0);
 done:
    if (r >= 0) if (close(r) < 0) result = -1;
    if (close(l) < 0) result = -1;
    return(result);
}

lnvalid(slot, obj, ar, row) {
    extrn lnlay, lnpath, lnord, close;
    auto head 8, fd;
    fd = lnopen(lnpath[slot],lnord[slot],obj,ar,head);
    if (fd < 0) return(-1);
    if (obj[4] == lnlay[3] & obj[5] == row[0] & obj[6] == row[1])
        if (lnbss(obj,head) == row[2]) return(fd);
    close(fd);
    return(-1);
}

lnbss(obj, head) {
    extrn obword;
    auto offset;
    offset = 6;
    if (obj[4] == 0405) offset = 8;
    return(obword(head,offset));
}

lnzero(count) {
    extrn lnout, owwrite;
    auto zero 32, i, n;
    i = 0;
    while (i < 32) zero[i++] = 0;
    count = (count+(count&1))&0177777;
    while (count) {
        n = 64;
        if (count >= 0 & count < n) n = count;
        if (owwrite(lnout,zero,n) < 0) return(-1);
        count = (count-n)&0177777;
    }
    return(0);
}
