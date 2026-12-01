digits[10] 0,0,0,0,0,0,0,0,0,0;

main() {
	extrn digits, getchar, putchar, printn;
	auto c, i;
	while ((c = getchar()) != '*e') {
		if (c >= '0') if (c <= '9')
			digits[c - '0']++;
	}
	i = 0;
	while (i < 10) {
		putchar('0' + i);
		putchar(':');
		printn(digits[i],10);
		putchar('*n');
		i++;
	}
	return(0);
}
