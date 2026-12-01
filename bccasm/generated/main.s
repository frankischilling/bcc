	.file	"main.c"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"output '%s' would overwrite input '%s'"
	.text
	.p2align 4
	.type	protect_input, @function
protect_input:
.LFB70:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$304, %rsp
	.cfi_def_cfa_offset 352
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	stat@PLT
	testl	%eax, %eax
	jne	.L1
	xorl	%ebx, %ebx
	cmpq	$0, 8(%rbp)
	leaq	144(%rsp), %r12
	jne	.L3
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L5:
	addq	$1, %rbx
	cmpq	8(%rbp), %rbx
	jnb	.L1
.L3:
	movq	0(%rbp), %rax
	movq	%r12, %rsi
	leaq	0(,%rbx,8), %r14
	movq	(%rax,%rbx,8), %rdi
	call	stat@PLT
	testl	%eax, %eax
	jne	.L5
	movq	(%rsp), %rax
	cmpq	%rax, 144(%rsp)
	jne	.L5
	movq	8(%rsp), %rax
	cmpq	%rax, 152(%rsp)
	jne	.L5
	movq	0(%rbp), %rax
	movq	%r13, %rsi
	leaq	.LC0(%rip), %rdi
	movq	(%rax,%r14), %rdx
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L1:
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	addq	$304, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE70:
	.size	protect_input, .-protect_input
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"/proc/self/exe"
.LC2:
	.string	"%s/lib"
	.text
	.p2align 4
	.type	init_libb_path, @function
init_libb_path:
.LFB71:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$4096, %rsp
	.cfi_def_cfa_offset 4120
	orq	$0, (%rsp)
	subq	$4096, %rsp
	.cfi_def_cfa_offset 8216
	orq	$0, (%rsp)
	subq	$24, %rsp
	.cfi_def_cfa_offset 8240
	movl	$4095, %edx
	movq	%fs:40, %rax
	movq	%rax, 8200(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbp
	movq	%rdi, %rbx
	leaq	.LC1(%rip), %rdi
	movq	%rbp, %rsi
	call	readlink@PLT
	testq	%rax, %rax
	jg	.L24
	testq	%rbx, %rbx
	je	.L16
	cmpb	$0, (%rbx)
	jne	.L25
.L16:
	movl	$1768697646, g_libb_dir(%rip)
	movw	$98, 4+g_libb_dir(%rip)
.L13:
	movq	8200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L26
	addq	$8216, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L24:
	.cfi_restore_state
	movb	$0, (%rsp,%rax)
	movq	%rbp, %rdi
.L23:
	call	dirname@PLT
	movl	$4096, %ecx
	movl	$2, %edx
	leaq	.LC2(%rip), %r8
	movq	%rax, %r9
	movl	$4096, %esi
	leaq	g_libb_dir(%rip), %rdi
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	jmp	.L13
.L25:
	leaq	4096(%rsp), %rdi
	movl	$4095, %edx
	movq	%rbx, %rsi
	call	strncpy@PLT
	movb	$0, 8191(%rsp)
	movq	%rax, %rdi
	jmp	.L23
.L26:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE71:
	.size	init_libb_path, .-init_libb_path
	.section	.rodata.str1.1
.LC3:
	.string	"Semantic analysis...\n"
.LC4:
	.string	"Code generation...\n"
.LC5:
	.string	"out of memory"
.LC6:
	.string	"w"
.LC7:
	.string	"cannot open '%s': %s"
.LC8:
	.string	"/tmp/bcc_XXXXXX.c"
	.section	.rodata.str1.8
	.align 8
.LC9:
	.string	"cannot create temporary C file: %s"
	.align 8
.LC10:
	.string	"cannot open temporary C stream: %s"
	.section	.rodata.str1.1
.LC11:
	.string	"cannot write '%s'"
.LC12:
	.string	"r"
.LC13:
	.string	"cannot read '%s'"
	.text
	.p2align 4
	.type	emit_c_file.constprop.0, @function
emit_c_file.constprop.0:
.LFB81:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	%ecx, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	%r9d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	%edx, 8(%rsp)
	movq	80(%rsp), %r15
	testl	%r8d, %r8d
	jne	.L54
	testl	%r13d, %r13d
	jne	.L29
.L57:
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	testq	%r15, %r15
	je	.L31
.L58:
	movq	%r15, %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L34
	leaq	.LC6(%rip), %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L55
.L33:
	subq	$8, %rsp
	.cfi_def_cfa_offset 88
	movq	%rbp, %rdx
	movq	%rbx, %rsi
	movl	$1, %r8d
	movl	104(%rsp), %eax
	movq	%r14, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 96
	movl	104(%rsp), %r9d
	movl	24(%rsp), %ecx
	call	emit_program_c_ext@PLT
	movq	%r14, %rdi
	call	ferror@PLT
	movq	%r14, %rdi
	movl	%eax, %ebx
	call	fclose@PLT
	popq	%rdx
	.cfi_def_cfa_offset 88
	popq	%rcx
	.cfi_def_cfa_offset 80
	testl	%ebx, %ebx
	jne	.L42
	cmpl	$-1, %eax
	je	.L42
	testl	%r12d, %r12d
	jne	.L56
.L27:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r13, %rax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	.cfi_restore_state
	call	dump_ast_program@PLT
	testl	%r13d, %r13d
	je	.L57
.L29:
	movq	stderr(%rip), %rdi
	leaq	.LC3(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	testq	%r15, %r15
	jne	.L58
.L31:
	leaq	.LC8(%rip), %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L34
	movq	%rax, %rdi
	movl	$2, %esi
	call	mkstemps@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	js	.L59
	leaq	.LC6(%rip), %rsi
	movl	%eax, 12(%rsp)
	call	fdopen@PLT
	movl	12(%rsp), %edi
	testq	%rax, %rax
	movq	%rax, %r14
	jne	.L33
	movl	%edi, 8(%rsp)
	call	__errno_location@PLT
	movl	8(%rsp), %edi
	movl	(%rax), %ebx
	call	close@PLT
	movq	%r15, %rdi
	call	unlink@PLT
	movl	%ebx, %edi
	call	strerror@PLT
	leaq	.LC10(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L56:
	leaq	.LC12(%rip), %rsi
	movq	%r13, %rdi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	jne	.L39
	jmp	.L60
	.p2align 4,,10
	.p2align 3
.L40:
	movq	stdout(%rip), %rsi
	call	putc@PLT
.L39:
	movq	%rbx, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	cmpl	$-1, %eax
	jne	.L40
	movq	%rbx, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	jne	.L61
	movq	%rbx, %rdi
	call	fclose@PLT
	jmp	.L27
.L42:
	movq	%r13, %rsi
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L55:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r15, %rsi
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L34:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L60:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r13, %rsi
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L61:
	movq	%r13, %rsi
	leaq	.LC13(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L59:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC9(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE81:
	.size	emit_c_file.constprop.0, .-emit_c_file.constprop.0
	.section	.rodata.str1.1
.LC14:
	.string	"rb"
.LC15:
	.string	"cannot read '%s': %s"
.LC16:
	.string	"input too large: '%s'"
.LC17:
	.string	"cannot close '%s': %s"
	.text
	.p2align 4
	.globl	read_file_all
	.type	read_file_all, @function
read_file_all:
.LFB72:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	%rsi, (%rsp)
	leaq	.LC14(%rip), %rsi
	movq	%rdi, 8(%rsp)
	call	fopen@PLT
	testq	%rax, %rax
	je	.L81
	movl	$8192, %edi
	movq	%rax, %r12
	call	malloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L70
	movl	$8192, %ebx
	xorl	%r15d, %r15d
	movl	$8191, %r13d
	.p2align 4,,10
	.p2align 3
.L64:
	movq	%r13, %r14
	movq	%rbx, %rsi
	leaq	0(%rbp,%r15), %rdi
	movq	%r12, %r8
	subq	%r15, %r14
	cmpq	%rbx, %r15
	movl	$1, %edx
	cmovnb	%r15, %rsi
	movq	%r14, %rcx
	subq	%r15, %rsi
	call	__fread_chk@PLT
	addq	%rax, %r15
	cmpq	%r14, %rax
	jb	.L82
	testq	%rbx, %rbx
	js	.L83
	addq	%rbx, %rbx
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	call	realloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L70
	leaq	-1(%rbx), %r13
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L82:
	movq	%r12, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	je	.L66
	call	__errno_location@PLT
	movl	(%rax), %edi
	cmpl	$4, %edi
	jne	.L84
	movq	%r12, %rdi
	call	clearerr@PLT
	jmp	.L64
.L66:
	movq	%r12, %rdi
	call	fclose@PLT
	testl	%eax, %eax
	jne	.L85
	movq	(%rsp), %rax
	movb	$0, 0(%rbp,%r15)
	testq	%rax, %rax
	je	.L62
	movq	%r15, (%rax)
.L62:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbp, %rax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L70:
	.cfi_restore_state
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L83:
	movq	8(%rsp), %rsi
	leaq	.LC16(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L84:
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC15(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L81:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L85:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC17(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE72:
	.size	read_file_all, .-read_file_all
	.section	.rodata.str1.1
.LC18:
	.string	"Reading %s...\n"
	.text
	.p2align 4
	.type	parse_input, @function
parse_input:
.LFB74:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movl	%esi, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movl	%edx, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	%rdi, %rbx
	subq	$224, %rsp
	.cfi_def_cfa_offset 272
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	jne	.L95
.L87:
	movq	%rbx, %rdi
	leaq	72(%rsp), %rsi
	leaq	120(%rsp), %r12
	call	read_file_all
	movl	$11, %ecx
	movq	%r12, %rdi
	movq	%rbx, %r8
	movq	%rax, %rbp
	xorl	%eax, %eax
	movl	$1, %edx
	xorl	%esi, %esi
	rep stosq
	movq	72(%rsp), %rax
	movq	%rsp, %rdi
	movl	$1, %ecx
	movq	%rbx, 112(%rsp)
	leaq	80(%rsp), %rbx
	movq	%rax, 88(%rsp)
	movq	.LC19(%rip), %rax
	movl	%r14d, 192(%rsp)
	movq	%rax, 104(%rsp)
	movq	$0, 96(%rsp)
	movq	%rbp, 80(%rsp)
	movq	%rbp, 184(%rsp)
	call	mk_tok@PLT
	movdqu	(%rsp), %xmm0
	movdqu	16(%rsp), %xmm1
	movq	%rbx, %rdi
	movdqu	32(%rsp), %xmm2
	movq	48(%rsp), %rax
	movups	%xmm0, 120(%rsp)
	movq	%rax, 168(%rsp)
	movups	%xmm1, 136(%rsp)
	movups	%xmm2, 152(%rsp)
	call	next@PLT
	movq	%rbx, %rdi
	testl	%r13d, %r13d
	jne	.L96
	call	parse_program_ast@PLT
	movq	%rax, %rbx
.L89:
	movq	%r12, %rdi
	call	tok_free@PLT
	movq	%rbp, %rdi
	call	free@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L97
	addq	$224, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L95:
	.cfi_restore_state
	movq	%rdi, %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC18(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L96:
	call	dump_token_stream@PLT
	xorl	%ebx, %ebx
	jmp	.L89
.L97:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE74:
	.size	parse_input, .-parse_input
	.section	.rodata.str1.1
.LC20:
	.string	"gcc"
.LC21:
	.string	"-std=c99"
.LC22:
	.string	"-I%s"
.LC23:
	.string	"-O2"
.LC24:
	.string	"-Wall"
.LC25:
	.string	"-Wextra"
.LC26:
	.string	"-Werror"
.LC27:
	.string	"-g"
.LC28:
	.string	"-c"
.LC29:
	.string	"-o"
.LC30:
	.string	"-ldl"
.LC31:
	.string	"-lm"
.LC32:
	.string	"Running:"
.LC33:
	.string	"\n"
.LC34:
	.string	" %s"
	.text
	.p2align 4
	.globl	run_gcc_multi
	.type	run_gcc_multi, @function
run_gcc_multi:
.LFB76:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$4096, %rsp
	.cfi_def_cfa_offset 4152
	orq	$0, (%rsp)
	subq	$104, %rsp
	.cfi_def_cfa_offset 4256
	movq	.LC35(%rip), %xmm1
	movl	4272(%rsp), %r12d
	movq	4264(%rsp), %rbp
	movq	%rsi, 24(%rsp)
	movq	%rdi, %rbx
	movl	%edx, %r14d
	movl	%ecx, 36(%rsp)
	movl	%r8d, 40(%rsp)
	movl	%r9d, 44(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 4184(%rsp)
	leaq	.LC21(%rip), %rax
	testl	%edx, %edx
	sete	%r15b
	movq	%rax, %xmm2
	punpcklqdq	%xmm2, %xmm1
	movaps	%xmm1, (%rsp)
	testl	%r12d, %r12d
	je	.L132
	testb	%r15b, %r15b
	jne	.L183
.L132:
	xorl	%r13d, %r13d
.L99:
	leaq	80(%rsp), %rax
	movl	$4099, %esi
	leaq	g_libb_dir(%rip), %r9
	movl	$4099, %ecx
	movq	%rax, 56(%rsp)
	movq	%rax, %rdi
	movl	$2, %edx
	xorl	%eax, %eax
	leaq	.LC22(%rip), %r8
	call	__snprintf_chk@PLT
	movq	8(%rbx), %rsi
	xorl	%eax, %eax
	testq	%rbp, %rbp
	je	.L100
	movq	8(%rbp), %rax
.L100:
	leaq	40(%rsi,%rax), %rdi
	movq	%rsi, 48(%rsp)
	salq	$3, %rdi
	call	malloc@PLT
	movq	48(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r12
	je	.L184
	movdqa	(%rsp), %xmm3
	movups	%xmm3, (%rax)
	testl	%r14d, %r14d
	je	.L185
	movl	$3, %eax
	movl	$16, %edx
	movl	$2, %r8d
.L102:
	movl	40(%rsp), %r11d
	testl	%r11d, %r11d
	je	.L103
	leaq	.LC24(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L103:
	movl	44(%rsp), %r10d
	testl	%r10d, %r10d
	je	.L104
	leaq	.LC25(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L104:
	movl	4256(%rsp), %r9d
	testl	%r9d, %r9d
	je	.L105
	leaq	.LC26(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L105:
	movl	36(%rsp), %edi
	testl	%edi, %edi
	je	.L106
	leaq	.LC27(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L106:
	movl	4272(%rsp), %ecx
	testl	%ecx, %ecx
	je	.L107
	movq	56(%rsp), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L107:
	testl	%r14d, %r14d
	je	.L108
	leaq	.LC28(%rip), %rcx
	leal	2(%rax), %edi
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	leaq	.LC29(%rip), %rcx
	movq	%rcx, (%r12,%rdx,8)
	movq	24(%rsp), %rcx
	leal	1(%rax), %edx
	movslq	%edx, %rdx
	movq	%rcx, (%r12,%rdx,8)
	testq	%rsi, %rsi
	je	.L186
.L109:
	movq	(%rbx), %r9
	leaq	(%r12,%r8,8), %r8
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L112:
	movq	(%r9,%rax,8), %rdx
	movq	%rdx, 16(%r8,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	.L112
	addl	%esi, %edi
.L111:
	testq	%r13, %r13
	je	.L113
	testb	%r15b, %r15b
	je	.L113
	leal	1(%rdi), %r8d
	movslq	%edi, %rdi
	movq	%r13, (%r12,%rdi,8)
	testq	%rbp, %rbp
	je	.L115
	movq	8(%rbp), %rsi
	testq	%rsi, %rsi
	je	.L115
.L116:
	movslq	%r8d, %rax
	movq	0(%rbp), %r9
	leaq	(%r12,%rax,8), %rdi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L119:
	movq	(%r9,%rax,8), %rdx
	movq	%rdx, (%rdi,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	.L119
	addl	%esi, %r8d
.L118:
	testl	%r14d, %r14d
	je	.L115
.L117:
	movl	4296(%rsp), %eax
	movslq	%r8d, %r8
	movq	$0, (%r12,%r8,8)
	testl	%eax, %eax
	jne	.L187
.L120:
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	js	.L182
	je	.L188
	movl	$0, 76(%rsp)
	leaq	76(%rsp), %rbp
	jmp	.L128
	.p2align 4,,10
	.p2align 3
.L189:
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L182
.L128:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L189
	movq	%r12, %rdi
	call	free@PLT
	movl	76(%rsp), %eax
	testb	$127, %al
	je	.L190
.L125:
	movl	$1, %eax
.L98:
	movq	4184(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L191
	addq	$4200, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L185:
	.cfi_restore_state
	leaq	.LC23(%rip), %rax
	movl	$24, %edx
	movl	$3, %r8d
	movq	%rax, 16(%r12)
	movl	$4, %eax
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L183:
	movl	4288(%rsp), %ecx
	movl	4280(%rsp), %edx
	leaq	g_libb_dir(%rip), %rdi
	movl	4296(%rsp), %esi
	call	compile_libb@PLT
	movq	%rax, %r13
	jmp	.L99
	.p2align 4,,10
	.p2align 3
.L108:
	leaq	.LC29(%rip), %rcx
	cltq
	leal	2(%r8), %edi
	movq	%rcx, (%r12,%rdx)
	movq	24(%rsp), %rcx
	movq	%rcx, (%r12,%rax,8)
	testq	%rsi, %rsi
	jne	.L109
	jmp	.L111
	.p2align 4,,10
	.p2align 3
.L115:
	leaq	.LC31(%rip), %rdx
	leaq	.LC30(%rip), %rbx
	movslq	%r8d, %rax
	addl	$2, %r8d
	movq	%rbx, %xmm0
	movq	%rdx, %xmm4
	punpcklqdq	%xmm4, %xmm0
	movups	%xmm0, (%r12,%rax,8)
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L113:
	movl	%edi, %r8d
	testq	%rbp, %rbp
	je	.L118
	movq	8(%rbp), %rsi
	testq	%rsi, %rsi
	jne	.L116
	jmp	.L118
	.p2align 4,,10
	.p2align 3
.L182:
	movq	%r12, %rdi
	call	free@PLT
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L187:
	movq	stderr(%rip), %rdi
	leaq	.LC32(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	8(%r12), %rbx
	leaq	.LC34(%rip), %rbp
	call	__fprintf_chk@PLT
	movq	(%r12), %rcx
	testq	%rcx, %rcx
	je	.L123
	.p2align 4,,10
	.p2align 3
.L122:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	xorl	%eax, %eax
	addq	$8, %rbx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	-8(%rbx), %rcx
	testq	%rcx, %rcx
	jne	.L122
.L123:
	movq	stderr(%rip), %rdi
	leaq	.LC33(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L120
	.p2align 4,,10
	.p2align 3
.L190:
	movzbl	%ah, %eax
	jmp	.L98
.L186:
	movl	%edi, %r8d
	testq	%rbp, %rbp
	je	.L117
	movq	8(%rbp), %rsi
	movl	%edi, %r8d
	testq	%rsi, %rsi
	jne	.L116
	jmp	.L117
.L188:
	leaq	.LC20(%rip), %rdi
	movq	%r12, %rsi
	call	execvp@PLT
	movl	$127, %edi
	call	_exit@PLT
.L191:
	call	__stack_chk_fail@PLT
.L184:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE76:
	.size	run_gcc_multi, .-run_gcc_multi
	.section	.rodata.str1.1
.LC36:
	.string	"a.out"
.LC37:
	.string	"--asm"
.LC38:
	.string	"--keep-c"
.LC39:
	.string	"--emit-c"
.LC40:
	.string	"-Wno-all"
.LC41:
	.string	"-Wno-extra"
.LC42:
	.string	"--byteptr"
.LC43:
	.string	"--wordptr"
.LC44:
	.string	"--word="
.LC45:
	.string	"16"
.LC46:
	.string	"32"
.LC47:
	.string	"host"
	.section	.rodata.str1.8
	.align 8
.LC48:
	.string	"--word must be 16, 32, or host"
	.section	.rodata.str1.1
.LC49:
	.string	"--strict"
.LC50:
	.string	"--pedantic"
.LC51:
	.string	"--dump-tokens"
.LC52:
	.string	"--dump-ast"
.LC53:
	.string	"--dump-c"
.LC54:
	.string	"--no-line"
.LC55:
	.string	"--verbose-errors"
.LC56:
	.string	"-v"
.LC57:
	.string	"--inline-runtime"
.LC58:
	.string	"missing value after -o"
.LC59:
	.string	"-l"
.LC60:
	.string	"missing value after -l"
.LC61:
	.string	"ncurses"
.LC62:
	.string	"ncursesw"
.LC63:
	.string	"curses"
.LC64:
	.string	"panel"
.LC65:
	.string	"panelw"
.LC66:
	.string	"-l%s"
.LC67:
	.string	"-X"
.LC68:
	.string	"missing value after -X"
.LC69:
	.string	"unknown option: %s"
.LC70:
	.string	"usage:\n"
	.section	.rodata.str1.8
	.align 8
.LC71:
	.string	"  %s [options] input.b ... [-o out]\n"
	.section	.rodata.str1.1
.LC72:
	.string	"Multi-file compilation:\n"
	.section	.rodata.str1.8
	.align 8
.LC73:
	.string	"  %s a.b b.b c.b -o prog    compile and link multiple .b files\n"
	.section	.rodata.str1.1
.LC74:
	.string	"options:\n"
	.section	.rodata.str1.8
	.align 8
.LC75:
	.string	"  -S          emit C code to stdout (single file only)\n"
	.align 8
.LC76:
	.string	"  --asm       emit assembly code to stdout (single file only)\n"
	.align 8
.LC77:
	.string	"  -c          compile to object file(s), don't link\n"
	.align 8
.LC78:
	.string	"  -E          emit C code to file (single file only)\n"
	.align 8
.LC79:
	.string	"  --keep-c    keep generated C files\n"
	.align 8
.LC80:
	.string	"  --emit-c    use a.b -> a.b.c naming for C files (implies --keep-c)\n"
	.align 8
.LC81:
	.string	"  -g          include debug information\n"
	.align 8
.LC82:
	.string	"  -l LIB      pass library to linker (can be repeated)\n"
	.align 8
.LC83:
	.string	"  -X FLAG     pass FLAG directly to gcc (can be repeated)\n"
	.align 8
.LC84:
	.string	"  -Wall       enable all warnings (default)\n"
	.align 8
.LC85:
	.string	"  -Wno-all    disable all warnings\n"
	.align 8
.LC86:
	.string	"  -Wextra     enable extra warnings (default)\n"
	.align 8
.LC87:
	.string	"  -Wno-extra  disable extra warnings\n"
	.align 8
.LC88:
	.string	"  -Werror     treat warnings as errors\n"
	.align 8
.LC89:
	.string	"  --byteptr   use byte-addressed pointers\n"
	.align 8
.LC90:
	.string	"  --wordptr   use word-addressed pointers (strict/16-bit default)\n"
	.align 8
.LC91:
	.string	"  --word=N    word size: 16, 32, or host (default: host)\n"
	.align 8
.LC92:
	.string	"              16-bit mode uses translated B addresses and packed words\n"
	.align 8
.LC93:
	.string	"  -v          verbose compilation output\n"
	.align 8
.LC94:
	.string	"  --inline-runtime  embed runtime in each C file (old behavior)\n"
	.section	.rodata.str1.1
.LC95:
	.string	"Strictness:\n"
	.section	.rodata.str1.8
	.align 8
.LC96:
	.string	"  --strict        select the Thompson PDP-11 B72 dialect checks\n"
	.align 8
.LC97:
	.string	"  --pedantic      error on any non-standard syntax (use with --strict)\n"
	.align 8
.LC98:
	.string	"Extensions disabled by --strict:\n"
	.align 8
.LC99:
	.string	"  - Hex literals (0x...)       use octal instead\n"
	.align 8
.LC100:
	.string	"  - Line comments (//)         use /* */ instead\n"
	.align 8
.LC101:
	.string	"  - Backslash escapes (\\n)     use *n instead\n"
	.align 8
.LC102:
	.string	"  - C-style compound (+=)      use =+ instead\n"
	.align 8
.LC103:
	.string	"  - Bracketed auto vectors      use auto v 3; instead\n"
	.align 8
.LC104:
	.string	"  - break/continue/default      ordinary identifiers in B72\n"
	.align 8
.LC105:
	.string	"  - Logical OR (||)            use | or ?: instead\n"
	.align 8
.LC106:
	.string	"  - Long char constants        use one or two chars\n"
	.align 8
.LC107:
	.string	"  --dump-tokens  show tokenized input\n"
	.align 8
.LC108:
	.string	"  --dump-ast     show parsed AST\n"
	.align 8
.LC109:
	.string	"  --dump-c       emit generated C even when compiling\n"
	.align 8
.LC110:
	.string	"  --no-line      disable #line directives\n"
	.align 8
.LC111:
	.string	"  --verbose-errors use verbose error messages instead of 2-letter codes\n"
	.align 8
.LC112:
	.string	"-c with -o requires exactly one input"
	.align 8
.LC113:
	.string	"inputs produce the same object path '%s'; compile them separately with -o"
	.align 8
.LC114:
	.string	"-S, --asm and -E only work with a single input file"
	.align 8
.LC115:
	.string	"conflicting external definition '%s'"
	.align 8
.LC116:
	.string	"duplicate external function '%s'"
	.align 8
.LC117:
	.string	"duplicate external variable '%s'"
	.section	.rodata.str1.1
.LC118:
	.string	"-S"
.LC119:
	.string	"-"
.LC120:
	.string	"Generated C: %s\n"
.LC121:
	.string	"%s.c"
.LC122:
	.string	"Compiled %s -> %s\n"
.LC123:
	.string	"Linking %zu file(s)...\n"
.LC125:
	.string	"gcc failed (exit %d)\n"
.LC126:
	.string	"Generated C files:\n"
.LC127:
	.string	"  %s\n"
.LC128:
	.string	"Kept: %s\n"
.LC129:
	.string	"cannot write standard output"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB79:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	%edi, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$312, %rsp
	.cfi_def_cfa_offset 368
	movq	(%rsi), %rdi
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	call	init_libb_path
	leaq	g_libb_dir(%rip), %rax
	movq	%rax, g_libb_path(%rip)
	call	arena_new@PLT
	pxor	%xmm0, %xmm0
	xorl	%esi, %esi
	movq	$0, 128(%rsp)
	movq	%rax, g_compilation_arena(%rip)
	movq	$0, 160(%rsp)
	movq	$0, 16+g_known_functions(%rip)
	movq	$0, 16+g_known_variables(%rip)
	movq	$0, 72(%rsp)
	movl	$1, 28(%rsp)
	movl	$0, 16(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 64(%rsp)
	movl	$0, 44(%rsp)
	movl	$0, 100(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 144(%rsp)
	movups	%xmm0, g_known_functions(%rip)
	movups	%xmm0, g_known_variables(%rip)
	cmpl	$1, %r12d
	jle	.L301
	xorl	%r8d, %r8d
	movl	$1, 40(%rsp)
	movl	$1, %r14d
	movl	$0, 92(%rsp)
	movl	$1, 88(%rsp)
	movl	$1, 84(%rsp)
	movl	$0, 80(%rsp)
	movl	$0, 96(%rsp)
	movl	$0, 68(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 8(%rsp)
	movl	$0, (%rsp)
	movl	%r8d, 48(%rsp)
	movl	%esi, 56(%rsp)
	jmp	.L213
	.p2align 4,,10
	.p2align 3
.L438:
	cmpb	$83, 1(%r15)
	jne	.L333
	cmpb	$0, 2(%r15)
	jne	.L333
	movl	$1, (%rsp)
.L195:
	addl	$1, %r14d
	cmpl	%r14d, %r12d
	jle	.L437
.L213:
	movslq	%r14d, %rax
	movq	0(%rbp,%rax,8), %r15
	leaq	0(,%rax,8), %rbx
	movzbl	(%r15), %r13d
	cmpl	$45, %r13d
	je	.L438
.L333:
	leaq	.LC37(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L303
	cmpl	$45, %r13d
	je	.L439
.L335:
	leaq	.LC38(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L436
	leaq	.LC39(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L307
	cmpl	$45, %r13d
	je	.L440
.L336:
	leaq	.LC24(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L309
	leaq	.LC40(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L310
	leaq	.LC25(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L311
	leaq	.LC41(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L312
	leaq	.LC26(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L313
	leaq	.LC42(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L314
	leaq	.LC43(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L315
	movl	$7, %edx
	leaq	.LC44(%rip), %rsi
	movq	%r15, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L199
	addq	$7, %r15
	leaq	.LC45(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L316
	leaq	.LC46(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L317
	leaq	.LC47(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	movl	%eax, 16(%rsp)
	testl	%eax, %eax
	je	.L195
	leaq	.LC48(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L303:
	addl	$1, %r14d
	movl	$1, 8(%rsp)
	cmpl	%r14d, %r12d
	jg	.L213
.L437:
	movl	48(%rsp), %r8d
	movl	56(%rsp), %esi
	testl	%r8d, %r8d
	je	.L193
.L214:
	movl	%esi, g_verbose_errors(%rip)
	movq	152(%rsp), %rsi
	movl	$1, g_no_line(%rip)
	testq	%rsi, %rsi
	je	.L441
	movl	(%rsp), %eax
	movl	8(%rsp), %r15d
	orl	%eax, %r15d
	movl	32(%rsp), %eax
	orl	%r15d, %eax
	je	.L442
	leaq	176(%rsp), %rdx
	xorl	%eax, %eax
	movl	$6, %ecx
	movq	%rdx, %rdi
	rep stosl
	movl	20(%rsp), %ecx
	movl	%r15d, %eax
	xorl	$1, %eax
	andl	%ecx, %eax
	movl	32(%rsp), %ecx
	xorl	$1, %ecx
	testb	%cl, %al
	jne	.L225
.L231:
	cmpq	$0, 72(%rsp)
	je	.L443
.L227:
	testl	%r15d, %r15d
	je	.L240
.L244:
	movq	152(%rsp), %rdx
	cmpq	$1, %rdx
	ja	.L444
	leaq	208(%rsp), %r14
	movl	$6, %ecx
	xorl	%eax, %eax
	movq	%r14, %rdi
	rep stosl
	testq	%rdx, %rdx
	je	.L250
.L245:
	movq	%r14, 48(%rsp)
	xorl	%r12d, %r12d
	jmp	.L249
	.p2align 4,,10
	.p2align 3
.L251:
	movq	48(%rsp), %rdi
	movq	%r14, %rsi
	addq	$1, %r12
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jnb	.L250
.L249:
	movq	144(%rsp), %rax
	movl	24(%rsp), %ecx
	xorl	%edx, %edx
	movl	16(%rsp), %esi
	movq	(%rax,%r12,8), %rdi
	call	parse_input
	cmpq	$1, 152(%rsp)
	movq	%rax, %r14
	jbe	.L251
	cmpq	$0, 8(%rax)
	je	.L251
	movq	%r12, 56(%rsp)
	xorl	%r15d, %r15d
	jmp	.L266
	.p2align 4,,10
	.p2align 3
.L252:
	cmpl	$2, %eax
	je	.L445
.L259:
	addq	$1, %r15
	cmpq	8(%r14), %r15
	jnb	.L446
.L266:
	movq	(%r14), %rax
	movq	(%rax,%r15,8), %rdx
	movl	(%rdx), %eax
	cmpl	$1, %eax
	jne	.L252
	movq	8(%rdx), %rax
	movq	8+g_known_variables(%rip), %r12
	movq	(%rax), %rbx
	leaq	g_known_variables(%rip), %rax
	movq	(%rax), %rbp
	testq	%r12, %r12
	je	.L253
	xorl	%r13d, %r13d
	jmp	.L255
	.p2align 4,,10
	.p2align 3
.L447:
	addq	$1, %r13
	cmpq	%r13, %r12
	je	.L253
.L255:
	movq	0(%rbp,%r13,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L447
	movq	%rbx, %rsi
	leaq	.LC115(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L439:
	cmpb	$99, 1(%r15)
	je	.L448
.L334:
	cmpl	$45, %r13d
	jne	.L335
	cmpb	$69, 1(%r15)
	jne	.L335
	cmpb	$0, 2(%r15)
	jne	.L335
	movl	$1, 32(%rsp)
	jmp	.L195
	.p2align 4,,10
	.p2align 3
.L448:
	cmpb	$0, 2(%r15)
	jne	.L334
	movl	$1, 20(%rsp)
	jmp	.L195
.L307:
	movl	$1, 96(%rsp)
.L436:
	movl	$1, 68(%rsp)
	jmp	.L195
.L301:
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	movl	$1, 40(%rsp)
	movl	%r10d, 92(%rsp)
	movl	$1, 88(%rsp)
	movl	$1, 84(%rsp)
	movl	%r11d, 80(%rsp)
	movl	%r11d, 96(%rsp)
	movl	%r11d, 68(%rsp)
	movl	%r11d, 32(%rsp)
	movl	%r11d, 20(%rsp)
	movl	%r11d, 8(%rsp)
	movl	%r11d, (%rsp)
.L193:
	cmpl	$0, g_strict(%rip)
	jne	.L330
	cmpl	$16, 16(%rsp)
	jne	.L214
.L330:
	xorl	%r9d, %r9d
	movl	%r9d, 40(%rsp)
	jmp	.L214
.L442:
	movl	64(%rsp), %eax
	movl	44(%rsp), %ecx
	xorl	$1, %eax
	andl	%ecx, %eax
	movl	100(%rsp), %ecx
	orl	%ecx, %eax
	jne	.L449
	leaq	176(%rsp), %rdx
	movl	$6, %ecx
	cmpl	$0, 20(%rsp)
	movq	%rdx, %rdi
	rep stosl
	je	.L450
.L225:
	subq	$1, %rsi
	je	.L331
	cmpq	$0, 72(%rsp)
	jne	.L228
.L331:
	leaq	144(%rsp), %rax
	movl	%r15d, 100(%rsp)
	movq	72(%rsp), %r14
	xorl	%r12d, %r12d
	movq	%rax, 48(%rsp)
	movq	%rdx, 56(%rsp)
	.p2align 4,,10
	.p2align 3
.L230:
	testq	%r14, %r14
	je	.L232
	movq	%r14, %rdi
	call	sdup@PLT
	movq	%rax, %rbx
.L233:
	movq	184(%rsp), %r13
	testq	%r13, %r13
	je	.L237
	movq	176(%rsp), %r15
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L239:
	movq	(%r15,%rbp,8), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L451
	addq	$1, %rbp
	cmpq	%r13, %rbp
	jne	.L239
.L237:
	movq	48(%rsp), %rsi
	movq	%rbx, %rdi
	addq	$1, %r12
	call	protect_input
	movq	56(%rsp), %rdi
	movq	%rbx, %rsi
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jb	.L230
	movl	100(%rsp), %r15d
	jmp	.L231
.L440:
	cmpb	$103, 1(%r15)
	jne	.L336
	cmpb	$0, 2(%r15)
	jne	.L336
	movl	$1, 80(%rsp)
	jmp	.L195
	.p2align 4,,10
	.p2align 3
.L253:
	movq	8+g_known_functions(%rip), %r12
	movq	g_known_functions(%rip), %rbp
	testq	%r12, %r12
	je	.L256
	xorl	%r13d, %r13d
	jmp	.L258
	.p2align 4,,10
	.p2align 3
.L452:
	addq	$1, %r13
	cmpq	%r13, %r12
	je	.L256
.L258:
	movq	0(%rbp,%r13,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L452
	movq	%rbx, %rsi
	leaq	.LC116(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L256:
	movq	%rbx, %rdi
	addq	$1, %r15
	call	sdup@PLT
	leaq	g_known_functions(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	cmpq	8(%r14), %r15
	jb	.L266
.L446:
	movq	56(%rsp), %r12
	jmp	.L251
	.p2align 4,,10
	.p2align 3
.L445:
	movq	8(%rdx), %rax
	movq	8+g_known_functions(%rip), %r13
	movq	g_known_functions(%rip), %r12
	movq	16(%rax), %rbp
	testq	%r13, %r13
	je	.L260
	xorl	%ebx, %ebx
	jmp	.L262
	.p2align 4,,10
	.p2align 3
.L453:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L260
.L262:
	movq	(%r12,%rbx,8), %rdi
	movq	%rbp, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L453
	movq	%rbp, %rsi
	leaq	.LC115(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L260:
	movq	8+g_known_variables(%rip), %r13
	leaq	g_known_variables(%rip), %rax
	movq	(%rax), %r12
	testq	%r13, %r13
	je	.L263
	xorl	%ebx, %ebx
	jmp	.L265
	.p2align 4,,10
	.p2align 3
.L454:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L263
.L265:
	movq	(%r12,%rbx,8), %rdi
	movq	%rbp, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L454
	movq	%rbp, %rsi
	leaq	.LC117(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L263:
	movq	%rbp, %rdi
	call	sdup@PLT
	leaq	g_known_variables(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L259
.L250:
	cmpl	$0, 8(%rsp)
	jne	.L455
	movl	32(%rsp), %eax
	movl	(%rsp), %ebx
	orl	%ebx, %eax
	je	.L269
	movq	144(%rsp), %rax
	movq	(%rax), %r12
	movq	208(%rsp), %rax
	movq	(%rax), %rbp
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	sem_check_program@PLT
	testl	%ebx, %ebx
	je	.L456
	movq	stdout(%rip), %rdi
	testq	%rdi, %rdi
	je	.L272
	movl	16(%rsp), %r9d
	movl	40(%rsp), %ecx
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movl	$1, %r8d
	call	emit_program_c@PLT
.L288:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebp, %ebp
	call	arena_free@PLT
	xorl	%edx, %edx
	movq	%rdx, g_compilation_arena(%rip)
.L218:
	movq	stdout(%rip), %rdi
	call	ferror@PLT
	movq	stdout(%rip), %rdi
	movl	%eax, %ebx
	call	fflush@PLT
	testl	%ebx, %ebx
	jne	.L332
	cmpl	$-1, %eax
	je	.L332
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L457
	addq	$312, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%ebp, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L450:
	.cfi_restore_state
	cmpq	$0, 72(%rsp)
	je	.L458
.L240:
	movl	20(%rsp), %eax
	xorl	$1, %eax
	orl	32(%rsp), %eax
	jne	.L459
.L243:
	leaq	208(%rsp), %r14
	xorl	%eax, %eax
	movl	$6, %ecx
	cmpq	$0, 152(%rsp)
	movq	%r14, %rdi
	rep stosl
	jne	.L245
.L269:
	leaq	240(%rsp), %r15
	xorl	%eax, %eax
	movl	$6, %ecx
	xorl	%ebx, %ebx
	cmpq	$0, 152(%rsp)
	movq	%r15, %rdi
	rep stosl
	leaq	144(%rsp), %rax
	movq	%rax, 32(%rsp)
	je	.L280
	movq	%r15, (%rsp)
	movl	24(%rsp), %r14d
	movl	96(%rsp), %r15d
	jmp	.L274
	.p2align 4,,10
	.p2align 3
.L462:
	movq	%r13, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rdx
	movq	%rdx, %rdi
	movq	%rdx, 8(%rsp)
	call	malloc@PLT
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L278
	movq	8(%rsp), %rdx
	movq	%r13, %r8
	movq	%rax, %rdi
	movl	$2, %esi
	leaq	.LC121(%rip), %rcx
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	movq	32(%rsp), %rsi
	movq	%r12, %rdi
	call	protect_input
	subq	$8, %rsp
	.cfi_def_cfa_offset 376
	movl	%r14d, %ecx
	movq	%r13, %rsi
	movq	216(%rsp), %rax
	movq	(%rax,%rbp), %rdi
	movl	36(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 384
	movl	32(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 392
	pushq	%r12
	.cfi_def_cfa_offset 400
	movl	96(%rsp), %r9d
	movl	76(%rsp), %r8d
	movl	72(%rsp), %edx
	call	emit_c_file.constprop.0
	addq	$32, %rsp
	.cfi_def_cfa_offset 368
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	free@PLT
.L299:
	movq	(%rsp), %rdi
	movq	%rbp, %rsi
	call	vec_push@PLT
	testl	%r14d, %r14d
	jne	.L460
	addq	$1, %rbx
	cmpq	152(%rsp), %rbx
	jnb	.L461
.L274:
	movq	144(%rsp), %rax
	leaq	0(,%rbx,8), %rbp
	movq	(%rax,%rbx,8), %r13
	testl	%r15d, %r15d
	jne	.L462
	movq	208(%rsp), %rax
	subq	$8, %rsp
	.cfi_def_cfa_offset 376
	movl	%r14d, %ecx
	movq	%r13, %rsi
	movq	(%rax,%rbx,8), %rdi
	movl	36(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 384
	movl	32(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 392
	pushq	$0
	.cfi_def_cfa_offset 400
	movl	96(%rsp), %r9d
	movl	76(%rsp), %r8d
	movl	72(%rsp), %edx
	call	emit_c_file.constprop.0
	addq	$32, %rsp
	.cfi_def_cfa_offset 368
	movq	%rax, %rbp
	jmp	.L299
.L460:
	movq	stderr(%rip), %rdi
	movq	%rbp, %r8
	movq	%r13, %rcx
	xorl	%eax, %eax
	leaq	.LC122(%rip), %rdx
	movl	$2, %esi
	addq	$1, %rbx
	call	__fprintf_chk@PLT
	cmpq	152(%rsp), %rbx
	jb	.L274
.L461:
	movq	(%rsp), %r15
.L280:
	cmpl	$0, 24(%rsp)
	jne	.L463
.L276:
	cmpl	$0, 20(%rsp)
	je	.L464
	cmpq	$0, 248(%rsp)
	je	.L288
	xorl	%r12d, %r12d
	movl	40(%rsp), %r13d
	movl	24(%rsp), %r14d
	leaq	272(%rsp), %rbx
	movl	16(%rsp), %r15d
	leaq	112(%rsp), %rbp
	xchgq	%r12, %rbx
	jmp	.L284
.L465:
	addq	$1, %rbx
	cmpq	248(%rsp), %rbx
	jnb	.L285
.L284:
	movq	240(%rsp), %rax
	movdqa	.LC124(%rip), %xmm1
	movl	$1, %edx
	movq	%r12, %rdi
	leaq	(%rax,%rbx,8), %rax
	movups	%xmm1, 280(%rsp)
	movq	%rax, 272(%rsp)
	movq	176(%rsp), %rax
	movq	(%rax,%rbx,8), %rsi
	pushq	%r14
	.cfi_def_cfa_offset 376
	pushq	%r15
	.cfi_def_cfa_offset 384
	pushq	%r13
	.cfi_def_cfa_offset 392
	movl	52(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 400
	pushq	%rbp
	.cfi_def_cfa_offset 408
	movl	132(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 416
	movl	136(%rsp), %r9d
	movl	132(%rsp), %r8d
	movl	128(%rsp), %ecx
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 368
	testl	%eax, %eax
	je	.L465
.L286:
	movq	stderr(%rip), %rdi
	movl	%eax, %ecx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC125(%rip), %rdx
	call	__fprintf_chk@PLT
	cmpl	$0, 68(%rsp)
	je	.L289
.L292:
	movq	g_compilation_arena(%rip), %rdi
	movl	$1, %ebp
	call	arena_free@PLT
	xorl	%eax, %eax
	movq	%rax, g_compilation_arena(%rip)
	jmp	.L218
.L449:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebx, %ebx
	call	arena_mark@PLT
	cmpq	$0, 152(%rsp)
	movq	%rax, %rbp
	movq	%rdx, %r12
	je	.L288
	movl	100(%rsp), %r13d
	movl	24(%rsp), %r14d
	movl	16(%rsp), %r15d
.L221:
	movq	144(%rsp), %rax
	movl	%r14d, %ecx
	movl	%r13d, %edx
	movl	%r15d, %esi
	movq	(%rax,%rbx,8), %rdi
	call	parse_input
	testq	%rax, %rax
	je	.L223
	movq	%rax, %rdi
	call	dump_ast_program@PLT
.L223:
	movq	g_compilation_arena(%rip), %rdi
	movq	%r12, %rdx
	movq	%rbp, %rsi
	addq	$1, %rbx
	call	arena_rewind@PLT
	cmpq	152(%rsp), %rbx
	jb	.L221
	jmp	.L288
.L309:
	movl	$1, 84(%rsp)
	jmp	.L195
.L464:
	movl	24(%rsp), %eax
	xorl	%edx, %edx
	movq	%r15, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 376
	movl	24(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 384
	movl	56(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 392
	movl	52(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 400
	leaq	144(%rsp), %rax
	pushq	%rax
	.cfi_def_cfa_offset 408
	movl	132(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 416
	movl	136(%rsp), %r9d
	movl	132(%rsp), %r8d
	movl	128(%rsp), %ecx
	movq	120(%rsp), %rsi
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 368
	testl	%eax, %eax
	jne	.L286
.L285:
	xorl	%ebx, %ebx
	leaq	.LC128(%rip), %r12
	cmpq	$0, 248(%rsp)
	je	.L288
	movl	68(%rsp), %r13d
	movl	24(%rsp), %r14d
	jmp	.L287
.L293:
	testl	%r14d, %r14d
	jne	.L466
.L294:
	movq	%rbp, %rdi
	addq	$1, %rbx
	call	free@PLT
	cmpq	248(%rsp), %rbx
	jnb	.L288
.L287:
	movq	240(%rsp), %rax
	movq	(%rax,%rbx,8), %rbp
	testl	%r13d, %r13d
	jne	.L293
	movq	%rbp, %rdi
	call	unlink@PLT
	jmp	.L294
.L463:
	movq	248(%rsp), %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC123(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L276
.L456:
	movq	72(%rsp), %rdi
	leaq	.LC6(%rip), %rsi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L272
	movl	16(%rsp), %r9d
	movl	40(%rsp), %ecx
	movq	%rbp, %rsi
	movq	%r12, %rdx
	movl	$1, %r8d
	movq	%rax, %rdi
	call	emit_program_c@PLT
	movq	%rbx, %rdi
	call	ferror@PLT
	movq	%rbx, %rdi
	movl	%eax, %ebp
	call	fclose@PLT
	addl	$1, %eax
	je	.L297
	testl	%ebp, %ebp
	je	.L288
.L297:
	movq	72(%rsp), %rsi
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L232:
	movq	144(%rsp), %rax
	movl	$47, %esi
	movq	(%rax,%r12,8), %r13
	movq	%r13, %rdi
	call	strrchr@PLT
	movl	$46, %esi
	leaq	1(%rax), %rdx
	testq	%rax, %rax
	cmovne	%rdx, %r13
	movq	%r13, %rdi
	call	strrchr@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L235
	cmpq	%rax, %r13
	je	.L235
	subq	%r13, %rbp
.L236:
	leaq	3(%rbp), %rdi
	call	xmalloc@PLT
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	memcpy@PLT
	addq	%rbx, %rbp
	movl	$28462, %edi
	movw	%di, 0(%rbp)
	movb	$0, 2(%rbp)
	jmp	.L233
.L235:
	movq	%r13, %rdi
	call	strlen@PLT
	movq	%rax, %rbp
	jmp	.L236
.L466:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rcx
	movq	%r12, %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L294
.L443:
	leaq	.LC36(%rip), %rax
	movq	%rax, 72(%rsp)
	jmp	.L227
.L441:
	movq	stderr(%rip), %rdi
	leaq	.LC70(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC33(%rip), %rbx
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC71(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC72(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC73(%rip), %rdx
	movl	$2, %ebp
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC74(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC75(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC76(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC77(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC78(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC79(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC80(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC81(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC82(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC83(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC84(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC85(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC86(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC87(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC88(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC89(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC90(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC91(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC92(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC93(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC94(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC95(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC96(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC97(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC98(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC99(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC100(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC101(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC102(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC103(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC104(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC105(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC106(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC107(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC108(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC109(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC110(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC111(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%r8d, %r8d
	movq	%r8, g_compilation_arena(%rip)
	jmp	.L218
.L455:
	pushq	%rsi
	.cfi_def_cfa_offset 376
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	pushq	$0
	.cfi_def_cfa_offset 384
	movl	32(%rsp), %r14d
	pushq	%r14
	.cfi_def_cfa_offset 392
	pushq	$0
	.cfi_def_cfa_offset 400
	movq	176(%rsp), %rax
	movl	56(%rsp), %r15d
	movl	72(%rsp), %r13d
	movq	(%rax), %rsi
	movq	240(%rsp), %rax
	movl	%r13d, %edx
	movl	%r15d, %ecx
	movq	(%rax), %rdi
	call	emit_c_file.constprop.0
	leaq	304(%rsp), %rdi
	movl	$6, %ecx
	addq	$32, %rsp
	.cfi_def_cfa_offset 368
	movq	%rax, %rbx
	xorl	%eax, %eax
	leaq	272(%rsp), %rbp
	rep stosl
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	leaq	112(%rsp), %r12
	call	vec_push@PLT
	leaq	.LC118(%rip), %rdi
	call	sdup@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	pushq	%r15
	.cfi_def_cfa_offset 376
	xorl	%edx, %edx
	movq	%rbp, %rdi
	pushq	%r14
	.cfi_def_cfa_offset 384
	leaq	.LC119(%rip), %rsi
	pushq	%r13
	.cfi_def_cfa_offset 392
	pushq	$0
	.cfi_def_cfa_offset 400
	pushq	%r12
	.cfi_def_cfa_offset 408
	movl	132(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 416
	movl	136(%rsp), %r9d
	movl	132(%rsp), %r8d
	movl	128(%rsp), %ecx
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 368
	movl	%eax, %ebp
	movl	68(%rsp), %eax
	orl	%ebp, %eax
	je	.L267
	movq	stderr(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC120(%rip), %rdx
	call	__fprintf_chk@PLT
.L268:
	movq	%rbx, %rdi
	call	free@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%ecx, %ecx
	movq	%rcx, g_compilation_arena(%rip)
	jmp	.L218
.L459:
	movq	72(%rsp), %rdi
	leaq	144(%rsp), %rsi
	call	protect_input
	cmpl	$0, 32(%rsp)
	je	.L243
	jmp	.L244
.L310:
	xorl	%eax, %eax
	movl	%eax, 84(%rsp)
	jmp	.L195
.L267:
	movq	%rbx, %rdi
	call	unlink@PLT
	jmp	.L268
.L311:
	movl	$1, 88(%rsp)
	jmp	.L195
.L458:
	leaq	.LC36(%rip), %rax
	movq	%rax, 72(%rsp)
	jmp	.L240
.L289:
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	leaq	.LC126(%rip), %rdx
	leaq	.LC127(%rip), %rbp
	call	__fprintf_chk@PLT
	jmp	.L290
.L291:
	movq	240(%rsp), %rax
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	movl	$2, %esi
	movq	(%rax,%rbx,8), %rcx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__fprintf_chk@PLT
.L290:
	cmpq	248(%rsp), %rbx
	jb	.L291
	jmp	.L292
.L451:
	movq	%rbx, %rsi
	leaq	.LC113(%rip), %rdi
	call	dief@PLT
.L313:
	movl	$1, 92(%rsp)
	jmp	.L195
.L312:
	xorl	%r15d, %r15d
	movl	%r15d, 88(%rsp)
	jmp	.L195
.L457:
	call	__stack_chk_fail@PLT
.L444:
	leaq	.LC114(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L332:
	leaq	.LC129(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L278:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L272:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	72(%rsp), %rsi
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L228:
	leaq	.LC112(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L315:
	xorl	%r13d, %r13d
	movl	$1, 48(%rsp)
	movl	%r13d, 40(%rsp)
	jmp	.L195
.L314:
	movl	$1, 48(%rsp)
	movl	$1, 40(%rsp)
	jmp	.L195
.L317:
	movl	$32, 16(%rsp)
	jmp	.L195
.L316:
	movl	$16, 16(%rsp)
	jmp	.L195
.L199:
	leaq	.LC49(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L200
	movl	$1, g_strict(%rip)
	xorl	%eax, %eax
	movl	%eax, g_extensions(%rip)
	jmp	.L195
.L200:
	leaq	.LC50(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L202
	movl	$1, g_pedantic(%rip)
	jmp	.L195
.L202:
	leaq	.LC51(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L318
	leaq	.LC52(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L319
	leaq	.LC53(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L320
	leaq	.LC54(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L195
	leaq	.LC55(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L321
	leaq	.LC56(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L322
	leaq	.LC57(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L323
	leaq	.LC29(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L203
	addl	$1, %r14d
	cmpl	%r14d, %r12d
	jle	.L467
	movq	8(%rbp,%rbx), %rax
	movq	%rax, 72(%rsp)
	jmp	.L195
.L318:
	movl	$1, 100(%rsp)
	jmp	.L195
.L467:
	leaq	.LC58(%rip), %rdi
	call	dief@PLT
.L203:
	leaq	.LC59(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L205
	addl	$1, %r14d
	cmpl	%r14d, %r12d
	jle	.L468
	movq	8(%rbp,%rbx), %rbx
	leaq	.LC61(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L207
	leaq	.LC62(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L207
	leaq	.LC63(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L207
	leaq	.LC64(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L207
	leaq	.LC65(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L208
.L207:
	movl	$1, g_use_curses(%rip)
.L208:
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 104(%rsp)
	call	malloc@PLT
	movq	104(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r15
	je	.L278
	movq	%rsi, %rcx
	movq	%rax, %rdi
	movq	%rbx, %r9
	movl	$2, %edx
	leaq	.LC66(%rip), %r8
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	leaq	112(%rsp), %rax
	movq	%r15, %rsi
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L195
.L468:
	leaq	.LC60(%rip), %rdi
	call	dief@PLT
.L323:
	xorl	%ebx, %ebx
	movl	%ebx, 28(%rsp)
	jmp	.L195
.L205:
	leaq	.LC67(%rip), %rsi
	movq	%r15, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L210
	addl	$1, %r14d
	cmpl	%r14d, %r12d
	jle	.L469
	movq	8(%rbp,%rbx), %rdi
	call	sdup@PLT
	movq	%rax, %rsi
	leaq	112(%rsp), %rax
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L195
.L322:
	movl	$1, 24(%rsp)
	jmp	.L195
.L321:
	movl	$1, 56(%rsp)
	jmp	.L195
.L320:
	movl	$1, 64(%rsp)
	jmp	.L195
.L319:
	movl	$1, 44(%rsp)
	jmp	.L195
.L469:
	leaq	.LC68(%rip), %rdi
	call	dief@PLT
.L210:
	cmpb	$45, (%r15)
	je	.L470
	leaq	144(%rsp), %rdi
	movq	%r15, %rsi
	call	vec_push@PLT
	jmp	.L195
.L470:
	movq	%r15, %rsi
	leaq	.LC69(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE79:
	.size	main, .-main
	.local	g_libb_dir
	.comm	g_libb_dir,4096,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC19:
	.long	1
	.long	1
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC35:
	.quad	.LC20
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC124:
	.quad	1
	.quad	1
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
