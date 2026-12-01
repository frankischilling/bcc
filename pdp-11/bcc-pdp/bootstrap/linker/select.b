/* The plan stores its capacity, count and selected member ordinals.
   Scratch stores six words per external symbol in one candidate member. */
arselect(gl, fd, plan, scratch, cap) {
    extrn seek;
    auto prior, result;
    plan[1] = 0;
    if (cap < 0 | cap > 5461 | plan[0] < 0 | plan[0] > 32766) return(-1);
    while (1) {
        prior = plan[1];
        if (seek(fd,0,0) < 0) return(-1);
        result = arpass(gl,fd,plan,scratch,cap);
        if (result < 0) return(result);
        if (gl[3] == 0407 | prior == plan[1]) return(0);
    }
}

arpass(gl, fd, plan, scratch, cap) {
    extrn arinit, arnext;
    auto archive 3, head 8, member, status, count;
    if (arinit(archive,fd) < 0) return(-1);
    member = 0;
    status = arnext(archive,head);
    while (status > 0) {
        if (member == 32767) return(-1);
        if (!arsaved(plan,member)) {
            count = arnames(gl,archive,scratch,cap);
            if (count < 0) return(count);
            status = aradmit(gl,plan,member,scratch,count);
            if (status < 0) return(status);
        }
        member++;
        status = arnext(archive,head);
    }
    if (!member & gl[3] == 0407) return(-1);
    return(status);
}

arsaved(plan, member) {
    auto i;
    i = 0;
    while (i < plan[1]) {
        if (plan[2+i] == member) return(1);
        i++;
    }
    return(0);
}

arnames(gl, archive, scratch, cap) {
    extrn obinit, obnext, obread;
    auto obj 10, head 8, bytes 32, part, n, count;
    if (obinit(obj,archive,1,head) < 0) return(-1);
    if (obj[4] != gl[3]) return(-1);
    count = 0;
    part = obnext(obj);
    while (part > 0) {
        if (part == 5) {
            count = arsyms(gl,obj,scratch,cap);
            if (count < 0) return(count);
        } else {
            n = obread(obj,bytes,64);
            while (n > 0) n = obread(obj,bytes,64);
            if (n < 0) return(-1);
        }
        part = obnext(obj);
    }
    if (part < 0) return(-1);
    return(count);
}

arsyms(gl, obj, scratch, cap) {
    extrn symnext, gltype;
    auto row 6, n, cls, count, entry, i;
    count = 0;
    n = symnext(obj,row,&row[4]);
    while (n > 0) {
        cls = gltype(gl,row[4]);
        if (cls < 0) return(-1);
        if (cls) {
            if (count == cap) return(-2);
            entry = &scratch[6*count++];
            i = 0;
            while (i < 6) {
                entry[i] = row[i];
                i++;
            }
        }
        n = symnext(obj,row,&row[4]);
    }
    if (n < 0) return(-1);
    return(count);
}

aradmit(gl, plan, member, scratch, count) {
    extrn glneed, glhint, gladd, glfind, glentry;
    auto i, entry, needed, status, index, saved;
    i = 0;
    needed = 0;
    while (i < count) {
        entry = &scratch[6*i++];
        status = glneed(gl,entry,entry[4]);
        if (status < 0) return(status);
        if (status) needed = 1;
    }
    if (needed & plan[1] == plan[0]) return(-2);
    i = 0;
    while (i < count) {
        entry = &scratch[6*i++];
        if (!needed) status = glhint(gl,entry,entry[4],entry[5]);
        else {
            index = glfind(gl,entry);
            if (index >= 0) {
                saved = glentry(gl,index);
                if (saved[4] != 040) goto next;
            }
            status = gladd(gl,entry,entry[4],entry[5]);
        }
        if (status < 0) return(status);
     next:;
    }
    if (needed) {
        plan[2+plan[1]] = member;
        plan[1]++;
    }
    return(0);
}
