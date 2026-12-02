/* b00drv.c -- lex/parse driver: argv handling + file IO.
 *
 * Usage:  b00 [-x] [-o out.ic] in.b
 * Reads in.b, writes IC (intermediate code) records to out.ic (or stdout).
 * IC is line-oriented text; b1 reads it back and emits V1 as.
 *
 * V1 cc dialect: no #include, no FILE*, no void.  argv is int[] of
 * pointers; we re-deref via `char p[]; p = argv[i]`.
 */

usage() {
	errinit();                              /* stderr */
	outs("usage: b00 [-w] [-x] [-o out.ic] in.b\n");
	exit(1);
}

main(argc, argv) int argv[]; {
	extern extflg;
	int extflg;
	int i, fdin, fdout, in, out, done, opt, wide;
	char p[];

	i = 1;
	in = 0;
	out = 0;
	done = 0;
	wide = 0;
	while (i < argc) {
		p = argv[i];
		if (p[0] != '-') {
			if (in) usage();
			in = argv[i];
			goto next;
		}
		opt = p[1];
		if (!opt) usage();
		if (p[2]) usage();
		if (opt == 'x') goto isext;
		if (opt == 's') goto isdone;
		if (opt == 'o') goto isopt;
		if (opt == 'w') { wide = 1; goto next; }
		usage();
	isext:
		extflg = 1;
		goto next;
	isopt:
		i = i + 1;
		if (i >= argc) usage();
		out = argv[i];
		goto next;
	isdone:
		i = i + 1;
		if (i >= argc) usage();
		done = argv[i];
	next:
		i = i + 1;
	}
	if (!in) usage();

	fdin = open(in, 0);
	if (fdin < 0) {
		errinit();
		outs("b00: cannot open input\n");
		exit(1);
	}
	if (out) fdout = creat(out, 016);     /* V1 mode: ownr+ownw+wrldr (host 0644) */
	else     fdout = 1;
	if (fdout < 0) {
		errinit();
		outs("b00: cannot create output\n");
		exit(1);
	}

	stkini();
	lexini(fdin);
	outinit(fdout, wide);
	if (extflg) outs("Acompat\n");

	gettok();
	prog();
	/* A named output can reuse descriptor 1; the path records ownership. */
	if (out) if (close(fdout)) exit(1);
	if (done) markok(done);
	exit(0);
}
