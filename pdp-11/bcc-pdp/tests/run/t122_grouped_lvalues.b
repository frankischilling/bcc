main() {
    extrn putchar;
    auto x, p, a 2, i;
    x=5; ((x))=7; p= &(x);
    if(++(x)!=8 | *(p)!=8) return(1);
    i=0; (a[i++])=x;
    if(i!=1 | (a[0])++!=8 | a[0]!=9) return(2);
    ((*p))=+2;
    if(x!=10) return(3);
    p= -1;
    if(&(*p++)!=-1 | p!=0) return(4);
    putchar('OK');putchar('*n');return(0);
}
