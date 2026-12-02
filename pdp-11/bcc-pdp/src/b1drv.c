/* b1drv.c -- b1 driver: reads IC records, dispatches to cg primitives.
 *
 *   b1 [-l] [-i IC] [-o OUT.s]
 *
 * -l selects the runtime library's private symbol namespace.
 * Default IC = stdin, OUT = stdout.  Reads records line by line via
 * blex1; each line begins with a tag (n, ps, bin, binc, cl, pr, ...)
 * followed by space-separated decimal args (or a name for pr/ex).
 * Literals and data cells are emitted as their records arrive.
 */

dbuf[520]; /* 1040 bytes: enough for 256 decimal literal bytes. */
dtag[5];
dnm[5];
dsb[130]; /* 260 literal bytes. */
adkind 0;
adoff 0;

/* dnm remains intact until the next record is dispatched. */
adflsh() {
    extern adkind, adoff, dnm;
    int adkind, adoff;
    char dnm[];
    if (adkind == 1) cglca(adoff);
    if (adkind == 2) cgara(adoff);
    if (adkind == 3) cgext(dnm);
    adkind = 0;
}


usage() {
	errinit();
	outs("usage: b1 [-w] [-l] [-i IC] [-o OUT.s]\n");
	exit(1);
}

main(argc, argv) int argv[]; {
    extern libmod;
    int libmod;
	int i, ifd, ofd, in, out, done, wide;
	char p[];

	i = 1;
	in = 0;
	out = 0;
	done = 0;
	wide = 0;
	while (i < argc) {
		p = argv[i];
        if (p[0] == '-') if (p[1] == 'l') if (p[2] == 0) goto islib;
		if (p[0] == '-') if (p[1] == 'w') if (p[2] == 0) { wide = 1; goto nxt; }
		if (p[0] == '-') if (p[1] == 's') if (p[2] == 0) goto isdone;
		if (p[0] == '-') if (p[1] == 'i') if (p[2] == 0) goto isi;
		if (p[0] == '-') if (p[1] == 'o') if (p[2] == 0) goto iso;
		usage();
	isi:
		i = i + 1;
		if (i >= argc) usage();
		in = argv[i];
		goto nxt;
	iso:
		i = i + 1;
		if (i >= argc) usage();
		out = argv[i];
		goto nxt;
		goto nxt;
    islib:
        libmod = 1;
        goto nxt;
	isdone:
		i = i + 1;
		if (i >= argc) usage();
		done = argv[i];
	nxt:
		i = i + 1;
	}

	if (in) {
		ifd = open(in, 0);
		if (ifd < 0) { errinit(); outs("b1: open ic\n"); exit(1); }
	} else {
		ifd = 0;
	}
	if (out) {
		ofd = creat(out, 016);   /* V1 mode: ownr+ownw+wrldr (host 0644) */
		if (ofd < 0) { errinit(); outs("b1: creat out\n"); exit(1); }
	} else {
		ofd = 1;
	}

	icini(ifd);
	outinit(ofd, wide);
	dispat();
    if (!libmod) outs("\n.globl .bend\n.bend:\n");
	/* A named output can reuse descriptor 1; the path records ownership. */
	if (out) if (close(ofd)) exit(1);
	if (done) markok(done);
	exit(0);
}

disp1() {
    extern adkind, adoff;
    int adkind, adoff;
	extern dbuf, dtag, dnm, dsb;
	char dbuf[], dtag[], dnm[], dsb[];
	int a, b, c;
	if (tageq(dtag, "n"))   { a = nxti(dbuf); cgnst(a); return (1); }
	if (tageq(dtag, "ps"))  { cgpsh(); return (1); }
	if (tageq(dtag, "bin")) { a = nxti(dbuf); cgbin(a); return (1); }
	if (tageq(dtag, "binc")){ a = nxti(dbuf); b = nxti(dbuf); c = nxti(dbuf); cgbinc(a, b, c); return (1); }
	if (tageq(dtag, "cl"))  { a = nxti(dbuf); cgcll(a); return (1); }
	if (tageq(dtag, "pr"))  { nxtnam(dbuf, dnm); a = nxti(dbuf); b = nxti(dbuf); cgpro(dnm, a, b); return (1); }
	if (tageq(dtag, "ep"))  { a = nxti(dbuf); cgepi(a); return (1); }
	if (tageq(dtag, "rt"))  { cgret(); return (1); }
	if (tageq(dtag, "lc"))  { adoff = nxti(dbuf); adkind = 1; return (1); }
	if (tageq(dtag, "ar"))  { adoff = nxti(dbuf); adkind = 2; return (1); }
	if (tageq(dtag, "dr"))  { cgdrf(); return (1); }
	if (tageq(dtag, "as"))  { cgasn(); return (1); }
	if (tageq(dtag, "bf"))  { a = nxti(dbuf); cgbrf(a); return (1); }
	if (tageq(dtag, "jm"))  { a = nxti(dbuf); cgjmp(a); return (1); }
	if (tageq(dtag, "lb"))  { a = nxti(dbuf); cglab(a); return (1); }
	if (tageq(dtag, "ex"))  { nxtnam(dbuf, dnm); adkind = 3; return (1); }
	return (0);
}

disp2() {
	extern dbuf, dtag, dnm;
	char dbuf[], dtag[], dnm[];
	int a, b, c;
	if (tageq(dtag, "st"))  { a = nxti(dbuf); cgsta(a); return (1); }
	if (tageq(dtag, "uo"))  { a = nxti(dbuf); cguop(a); return (1); }
	if (tageq(dtag, "uon")) { a = nxti(dbuf); b = nxti(dbuf); cguopn(a, b); return (1); }
	if (tageq(dtag, "ao"))  { a = nxti(dbuf); b = nxti(dbuf); cgaob(a, b); return (1); }
	if (tageq(dtag, "aoe")) { a = nxti(dbuf); cgaoe(a); return (1); }
	if (tageq(dtag, "tq"))  { a = nxti(dbuf); cgtnq(a); return (1); }
	if (tageq(dtag, "tc"))  { a = nxti(dbuf); b = nxti(dbuf); cgtnc(a, b); return (1); }
	if (tageq(dtag, "te"))  { a = nxti(dbuf); cgtne(a); return (1); }
	if (tageq(dtag, "ix"))  { cgidx(); return (1); }
	if (tageq(dtag, "ca"))  { a = nxti(dbuf); cgcae(a); return (1); }
	if (tageq(dtag, "cac")) { a = nxti(dbuf); b = nxti(dbuf); c = nxti(dbuf); cgcaec(a, b, c); return (1); }
	if (tageq(dtag, "po"))  { a = nxti(dbuf); cgpoi(a); return (1); }
	if (tageq(dtag, "pi"))  { a = nxti(dbuf); cgpri(a); return (1); }
	if (tageq(dtag, "vi"))  { a = nxti(dbuf); b = nxti(dbuf); cgvini(a, b); return (1); }
	return (0);
}

disp3() {
	extern dbuf, dtag, dnm, dsb;
	char dbuf[], dtag[], dnm[], dsb[];
	int a, b, ld, ln, value, lb, sid, slen, j;
	if (tageq(dtag, "swb")) {
        a = nxti(dbuf);
        if (a < 0) fatal("bad switch label");
        cgswb(a); return (1);
    }
    if (tageq(dtag, "swc")) {
        ld = nxti(dbuf); ln = nxti(dbuf);
        value = nxti(dbuf); lb = nxti(dbuf);
        if (ld < 0 | ln < 0 | lb < 0) fatal("bad switch label");
        cgswc(ld, ln, value, lb); return (1);
    }
    if (tageq(dtag, "swx")) {
        a = nxti(dbuf); b = nxti(dbuf);
        if (a < 0 | b < 0) fatal("bad switch label");
        cgswe(a, b); return (1);
    }

	if (tageq(dtag, "gor")) { cggor(); return (1); }
	if (tageq(dtag, "la"))  { a = nxti(dbuf); cgla(a); return (1); }
	if (tageq(dtag, "lv"))  { a = nxti(dbuf); cglval(a); return (1); }
	if (tageq(dtag, "gvp")) { nxtnam(dbuf, dnm); a = nxti(dbuf); cggvp(dnm, a); return (1); }
	if (tageq(dtag, "gvb")) { nxtnam(dbuf, dnm); a = nxti(dbuf); cggvb(dnm, a); return (1); }
	if (tageq(dtag, "gvc")) { a = nxti(dbuf); cggvc(a); return (1); }
	if (tageq(dtag, "gvn")) { nxtnam(dbuf, dnm); cggvn(dnm); return (1); }
	if (tageq(dtag, "gvl")) { a = nxti(dbuf); cggvl(a); return (1); }
	if (tageq(dtag, "gve")) { cggve(); return (1); }
	if (tageq(dtag, "Slit") | tageq(dtag, "Glit")) {
		slen = nxti(dbuf);
		if (slen < 0) fatal("negative literal length");
		if (slen > 256) fatal("literal length too large");
		j = 0;
		while (j < slen) {
			dsb[j] = nxti(dbuf);
			j = j + 1;
		}
		sid = litinl(slen, dsb);
		if (tageq(dtag, "Slit")) cgsta(sid);
		return (1);
	}
	return (0);
}

/* Read one IC line, dispatch to the matching cg primitive. */
dispat() {
    extern adkind, adoff, dnm;
    int adkind, adoff;
    char dnm[];
	extern dbuf, dtag;
	char dbuf[], dtag[];
	while (1) {
		if (!getln(dbuf, 1040)) { adflsh(); return; }
		icrst();
		nxtnam(dbuf, dtag);
        if (adkind) {
            if (tageq(dtag, "dr")) {
                cglod(adkind, adoff, dnm);
                adkind = 0;
                continue;
            }
            adflsh();
        }
		if (disp1()) continue;
		if (disp2()) continue;
		if (disp3()) continue;
		errinit();
		outs("b1: bad tag '");
		outs(dtag);
		outs("'\n");
		exit(1);
	}
}
