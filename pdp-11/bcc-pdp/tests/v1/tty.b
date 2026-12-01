/* The terminal registers and software modes are supplied by Unix V1. */
main() {
    extrn gtty, stty, putchar;
    auto saved 4, set 3, check 4, bad, mode;
    saved[0]=12345; saved[1]=12345; saved[2]=12345; saved[3]=77;
    if(gtty(0,saved)<0) return(1);
    if(saved[0]==12345 | saved[1]==12345 | saved[2]==12345 | saved[3]!=77) return(2);
    if(stty(0,saved)<0) return(3);
    if(gtty(-1,saved)>=0) return(4);

    /* A zero register argument leaves the line configuration in place. */
    set[0]=0; set[1]=0;
    mode=saved[2];
    if(mode & 010) mode=mode-010; else mode=mode | 010;
    set[2]=mode;
    if(stty(0,set)<0) return(5);
    check[3]=77;
    bad=gtty(0,check)<0;
    if(!bad) {
        if(check[2]!=mode | check[3]!=77) bad=1;
        if((check[0]&030)!=(saved[0]&030)) bad=1;
        if((check[1]&030)!=(saved[1]&030)) bad=1;
    }
    set[2]=saved[2];
    if(stty(0,set)<0) return(6);
    if(bad | gtty(0,check)<0) return(7);
    if(check[2]!=saved[2]) return(8);
    putchar('O'); putchar('K'); putchar('*n');
    return(0);
}
