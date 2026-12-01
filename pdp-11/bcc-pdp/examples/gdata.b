msg[8] 'g','l','o','b','a','l','*n',0;

main() {
	extrn msg, putchar;
	auto i;
	i = 0;
	while (msg[i]) {
		putchar(msg[i]);
		i++;
	}
	return(0);
}
