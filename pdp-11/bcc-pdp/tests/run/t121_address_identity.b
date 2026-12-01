main() {
    extrn putchar;
    auto p, q;
    p = -1;
    q = &*p++;
    if (q != -1 | p != 0) return(1);
    p = -3;
    q = &p[1];
    if (q != -2) return(2);
    putchar('OK');
    putchar('*n');
    return(0);
}
