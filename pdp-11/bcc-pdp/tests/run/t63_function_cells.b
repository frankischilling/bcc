f() { return(7); }
g() { return(9); }
refs[1] f;
swap() { extrn f,g; f=g; return(0); }
choose() { extrn f; return(f); }
main() {
    auto p,saved;
    extrn f,g,refs,putchar,swap,choose;
    p= &f; saved=f;
    if(*p!=f | refs[0]!=p) return(1);
    f=g;
    if(f()!=9 | (*refs[0])()!=9 | saved()!=7) return(2);
    *p=saved;
    if(f()!=7) return(3);
    if(f(swap())!=7) return(4);
    if(f()!=9) return(5);
    f=saved;
    if(choose()(swap())!=7) return(6);
    if(f()!=9) return(7);
    putchar('OK'); putchar('*n');
    return(0);
}
