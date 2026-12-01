main() {
    extrn argv, open, write, close, exit, arinit, arnext, arread;
    auto state 3, head 8, bytes 29, fd, n, s;
    fd = 0;
    if (argv[0] > 1) {
        fd = open(argv[2],0);
        if (fd < 0) exit(3);
    }
    if (arinit(state,fd) < 0) exit(1);
    s = arnext(state,head);
    while (s > 0) {
        if (write(1,head,16) != 16) exit(2);
        if (argv[0] < 3) {
            n = arread(state,bytes,57);
            while (n > 0) {
                if (write(1,bytes,n) != n) exit(2);
                n = arread(state,bytes,57);
            }
            if (n < 0) exit(1);
        }
        s = arnext(state,head);
    }
    if (s < 0) exit(1);
    if (fd) if (close(fd) < 0) exit(3);
    exit(0);
}
