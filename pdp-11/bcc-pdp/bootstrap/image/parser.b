deflabel(name){
    extrn phase,skind,svalue,pc;
    auto s;
    s=findsym(name);
    if(phase==2){
        if(svalue[s]!=pc)fatal("label phase mismatch");
        return;
    }
    if((skind[s]&31)!=1)fatal("duplicate label");
    skind[s]=(skind[s]&-32)|3;svalue[s]=pc;
}
locdef(n){
    extrn ncount;
    auto raw 4;
    if(n<0|n>9)fatal("bad numeric label");
    if(ncount[n]==32767)fatal("local label overflow");
    ncount[n]++;locname(n,ncount[n],raw);deflabel(raw);
}
finish(){extrn tok;if(tok!=0&tok!=10&tok!=';')fatal("extra statement text");}
string(){
    auto c;
    while(1){c=getch();if(c<0)fatal("unfinished string");if(c=='>')goto done;
        if(c==92){unget(c);c=quoted();}ebyte(c);}
 done:next();finish();
}
stmt(){
    extrn tok,tval,tname,pc,phase,origin,etype,skind,svalue,obmode;
    auto raw 4,i,s,kind,opcode,value;
    if(tok==256|tok==257)if(peek()==':'){
        if(tok==257)locdef(tval);
        else{
            if(nameeq(tname,".")|nameeq(tname,".."))fatal("location counter is not a label");
            deflabel(tname);
        }
        next();next();return;
    }
    if(tok==256)if(peek()=='='){
        i=0;while(i<8){lchar(raw,i,char(tname,i));i++;}
        s= -1;
        if(!nameeq(raw,".")&!nameeq(raw,".."))s=findsym(raw);
        next();next();value=expr();kind=etype;
        if(nameeq(raw,".")){
            if(kind==1)fatal("unresolved location assignment");
            if(obmode&kind!=3)fatal("location assignment needs a text address");
            if(value<pc|value>16372)fatal("invalid location assignment");
            while(pc<value)ebyte(0);
        }
        else if(nameeq(raw,"..")){
            if(obmode){
                if(kind!=2|value!=040000)fatal("relocatable object needs origin 40000");
            }
            else if(kind!=2|value!=16396)fatal("native image needs origin 40014");
            origin=value;
        }
        else{
            if(kind>=32)fatal("assignment from undefined global");
            skind[s]=(skind[s]&-32)|kind;svalue[s]=value;
        }
        finish();return;
    }
    if(tok=='<'){string();return;}
    if(tok==256){
        if(nameeq(tname,".text")){next();finish();return;}
        if(nameeq(tname,".even")){next();if(pc&1)ebyte(0);finish();return;}
        if(nameeq(tname,".globl")){
            next();
         names:if(tok!=256)fatal("expected global name");
            if(obmode)if(!nameeq(tname,".")&!nameeq(tname,".."))global(findsym(tname));
            next();
            if(tok==','){next();goto names;}
            finish();return;
        }
        if(nameeq(tname,".byte")){
            next();
         bytes:value=expr();
            if(phase==2){
                if(etype==3|etype>=32)fatal("relocatable byte");
                if(value< -128|value>255)fatal("byte out of range");
            }
            ebyte(value);if(tok==','){next();goto bytes;}finish();return;
        }
        if(!nameeq(tname,".")&!nameeq(tname,"..")){
            s=findsym(tname);kind=skind[s]&31;opcode=svalue[s];
            if(kind==7|kind==8|kind==9|kind==10|kind==12|kind==14){next();instr(kind,opcode);finish();return;}
        }
    }
    value=expr();aword(value,etype,0);finish();
}
