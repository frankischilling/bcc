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
	.string	"rb"
.LC4:
	.string	"cannot open '%s': %s"
.LC5:
	.string	"fseek failed"
.LC6:
	.string	"ftell failed"
.LC7:
	.string	"out of memory"
.LC8:
	.string	"read failed for '%s'"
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
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rsi, %r13
	leaq	.LC3(%rip), %rsi
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	call	fopen@PLT
	testq	%rax, %rax
	je	.L39
	xorl	%esi, %esi
	movl	$2, %edx
	movq	%rax, %rdi
	movq	%rax, %rbx
	call	fseek@PLT
	testl	%eax, %eax
	jne	.L31
	movq	%rbx, %rdi
	call	ftell@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	js	.L40
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	fseek@PLT
	testl	%eax, %eax
	jne	.L31
	leaq	1(%rbp), %rdi
	call	malloc@PLT
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L41
	movq	%rax, %rdi
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movl	$1, %esi
	call	fread@PLT
	movq	%rbx, %rdi
	movq	%rax, %r15
	call	fclose@PLT
	cmpq	%r15, %rbp
	jne	.L42
	movb	$0, (%r12,%rbp)
	testq	%r13, %r13
	je	.L27
	movq	%rbp, 0(%r13)
.L27:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r12, %rax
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
.L31:
	.cfi_restore_state
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L39:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r14, %rsi
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L42:
	movq	%r14, %rsi
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L41:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L40:
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE72:
	.size	read_file_all, .-read_file_all
	.section	.rodata.str1.1
.LC9:
	.string	"gcc"
.LC10:
	.string	"-std=c99"
.LC11:
	.string	"-I%s"
.LC12:
	.string	"-O2"
.LC13:
	.string	"-Wall"
.LC14:
	.string	"-Wextra"
.LC15:
	.string	"-Werror"
.LC16:
	.string	"-g"
.LC17:
	.string	"-c"
.LC18:
	.string	"-o"
.LC19:
	.string	"-ldl"
.LC20:
	.string	"-lm"
.LC21:
	.string	"Running:"
.LC22:
	.string	"\n"
.LC23:
	.string	" %s"
	.text
	.p2align 4
	.globl	run_gcc_multi
	.type	run_gcc_multi, @function
run_gcc_multi:
.LFB75:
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
	movq	.LC24(%rip), %xmm1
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
	leaq	.LC10(%rip), %rax
	testl	%edx, %edx
	sete	%r15b
	movq	%rax, %xmm2
	punpcklqdq	%xmm2, %xmm1
	movaps	%xmm1, (%rsp)
	testl	%r12d, %r12d
	je	.L77
	testb	%r15b, %r15b
	jne	.L128
.L77:
	xorl	%r13d, %r13d
.L44:
	leaq	80(%rsp), %rax
	movl	$4099, %esi
	leaq	g_libb_dir(%rip), %r9
	movl	$4099, %ecx
	movq	%rax, 56(%rsp)
	movq	%rax, %rdi
	movl	$2, %edx
	xorl	%eax, %eax
	leaq	.LC11(%rip), %r8
	call	__snprintf_chk@PLT
	movq	8(%rbx), %rsi
	xorl	%eax, %eax
	testq	%rbp, %rbp
	je	.L45
	movq	8(%rbp), %rax
.L45:
	leaq	40(%rsi,%rax), %rdi
	movq	%rsi, 48(%rsp)
	salq	$3, %rdi
	call	malloc@PLT
	movq	48(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r12
	je	.L129
	movdqa	(%rsp), %xmm3
	movups	%xmm3, (%rax)
	testl	%r14d, %r14d
	je	.L130
	movl	$3, %eax
	movl	$16, %edx
	movl	$2, %r8d
.L47:
	movl	40(%rsp), %r11d
	testl	%r11d, %r11d
	je	.L48
	leaq	.LC13(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L48:
	movl	44(%rsp), %r10d
	testl	%r10d, %r10d
	je	.L49
	leaq	.LC14(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L49:
	movl	4256(%rsp), %r9d
	testl	%r9d, %r9d
	je	.L50
	leaq	.LC15(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L50:
	movl	36(%rsp), %edi
	testl	%edi, %edi
	je	.L51
	leaq	.LC16(%rip), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L51:
	movl	4272(%rsp), %ecx
	testl	%ecx, %ecx
	je	.L52
	movq	56(%rsp), %rcx
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	addl	$1, %eax
	salq	$3, %rdx
.L52:
	testl	%r14d, %r14d
	je	.L53
	leaq	.LC17(%rip), %rcx
	leal	2(%rax), %edi
	movslq	%eax, %r8
	movq	%rcx, (%r12,%rdx)
	movslq	%eax, %rdx
	leaq	.LC18(%rip), %rcx
	movq	%rcx, (%r12,%rdx,8)
	movq	24(%rsp), %rcx
	leal	1(%rax), %edx
	movslq	%edx, %rdx
	movq	%rcx, (%r12,%rdx,8)
	testq	%rsi, %rsi
	je	.L131
.L54:
	movq	(%rbx), %r9
	leaq	(%r12,%r8,8), %r8
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L57:
	movq	(%r9,%rax,8), %rdx
	movq	%rdx, 16(%r8,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	.L57
	addl	%esi, %edi
.L56:
	testq	%r13, %r13
	je	.L58
	testb	%r15b, %r15b
	je	.L58
	leal	1(%rdi), %r8d
	movslq	%edi, %rdi
	movq	%r13, (%r12,%rdi,8)
	testq	%rbp, %rbp
	je	.L60
	movq	8(%rbp), %rsi
	testq	%rsi, %rsi
	je	.L60
.L61:
	movslq	%r8d, %rax
	movq	0(%rbp), %r9
	leaq	(%r12,%rax,8), %rdi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L64:
	movq	(%r9,%rax,8), %rdx
	movq	%rdx, (%rdi,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	.L64
	addl	%esi, %r8d
.L63:
	testl	%r14d, %r14d
	je	.L60
.L62:
	movl	4296(%rsp), %eax
	movslq	%r8d, %r8
	movq	$0, (%r12,%r8,8)
	testl	%eax, %eax
	jne	.L132
.L65:
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	js	.L127
	je	.L133
	movl	$0, 76(%rsp)
	leaq	76(%rsp), %rbp
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L134:
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L127
.L73:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L134
	movq	%r12, %rdi
	call	free@PLT
	movl	76(%rsp), %eax
	testb	$127, %al
	je	.L135
.L70:
	movl	$1, %eax
.L43:
	movq	4184(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L136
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
.L130:
	.cfi_restore_state
	leaq	.LC12(%rip), %rax
	movl	$24, %edx
	movl	$3, %r8d
	movq	%rax, 16(%r12)
	movl	$4, %eax
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L128:
	movl	4288(%rsp), %ecx
	movl	4280(%rsp), %edx
	leaq	g_libb_dir(%rip), %rdi
	movl	4296(%rsp), %esi
	call	compile_libb@PLT
	movq	%rax, %r13
	jmp	.L44
	.p2align 4,,10
	.p2align 3
.L53:
	leaq	.LC18(%rip), %rcx
	cltq
	leal	2(%r8), %edi
	movq	%rcx, (%r12,%rdx)
	movq	24(%rsp), %rcx
	movq	%rcx, (%r12,%rax,8)
	testq	%rsi, %rsi
	jne	.L54
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L60:
	leaq	.LC20(%rip), %rdx
	leaq	.LC19(%rip), %rbx
	movslq	%r8d, %rax
	addl	$2, %r8d
	movq	%rbx, %xmm0
	movq	%rdx, %xmm4
	punpcklqdq	%xmm4, %xmm0
	movups	%xmm0, (%r12,%rax,8)
	jmp	.L62
	.p2align 4,,10
	.p2align 3
.L58:
	movl	%edi, %r8d
	testq	%rbp, %rbp
	je	.L63
	movq	8(%rbp), %rsi
	testq	%rsi, %rsi
	jne	.L61
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L127:
	movq	%r12, %rdi
	call	free@PLT
	jmp	.L70
	.p2align 4,,10
	.p2align 3
.L132:
	movq	stderr(%rip), %rdi
	leaq	.LC21(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	8(%r12), %rbx
	leaq	.LC23(%rip), %rbp
	call	__fprintf_chk@PLT
	movq	(%r12), %rcx
	testq	%rcx, %rcx
	je	.L68
	.p2align 4,,10
	.p2align 3
.L67:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	xorl	%eax, %eax
	addq	$8, %rbx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	-8(%rbx), %rcx
	testq	%rcx, %rcx
	jne	.L67
.L68:
	movq	stderr(%rip), %rdi
	leaq	.LC22(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L135:
	movzbl	%ah, %eax
	jmp	.L43
.L131:
	movl	%edi, %r8d
	testq	%rbp, %rbp
	je	.L62
	movq	8(%rbp), %rsi
	movl	%edi, %r8d
	testq	%rsi, %rsi
	jne	.L61
	jmp	.L62
.L133:
	leaq	.LC9(%rip), %rdi
	movq	%r12, %rsi
	call	execvp@PLT
	movl	$127, %edi
	call	_exit@PLT
.L136:
	call	__stack_chk_fail@PLT
.L129:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE75:
	.size	run_gcc_multi, .-run_gcc_multi
	.section	.rodata.str1.1
.LC25:
	.string	"Reading %s...\n"
.LC27:
	.string	"Lexing...\n"
.LC28:
	.string	"Parsing...\n"
.LC29:
	.string	"Semantic analysis...\n"
.LC30:
	.string	"Code generation...\n"
.LC31:
	.string	"w"
.LC32:
	.string	"/tmp/bcc_XXXXXX.c"
	.section	.rodata.str1.8
	.align 8
.LC33:
	.string	"cannot create temporary C file: %s"
	.align 8
.LC34:
	.string	"cannot open temporary C stream: %s"
	.section	.rodata.str1.1
.LC35:
	.string	"cannot write '%s'"
.LC36:
	.string	"r"
.LC37:
	.string	"cannot read '%s'"
	.text
	.p2align 4
	.globl	compile_b_to_c
	.type	compile_b_to_c, @function
compile_b_to_c:
.LFB76:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	%r9d, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	%r8d, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$248, %rsp
	.cfi_def_cfa_offset 304
	movl	%esi, 4(%rsp)
	movq	320(%rsp), %r15
	movl	%edx, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 232(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	jne	.L184
	leaq	88(%rsp), %rsi
	leaq	96(%rsp), %r12
	movq	$0, 88(%rsp)
	call	read_file_all
	leaq	112(%rsp), %rdx
	xorl	%esi, %esi
	movq	%rbx, %r8
	movq	%rax, %rbp
	movq	%rdx, %rdi
	xorl	%eax, %eax
	movl	$14, %ecx
	rep stosq
	movl	328(%rsp), %eax
	leaq	16(%rsp), %rdi
	movl	$1, %ecx
	movl	$1, %edx
	movq	%rbp, 96(%rsp)
	movl	%eax, 208(%rsp)
	movq	88(%rsp), %rax
	movq	%rbx, 128(%rsp)
	movq	%rax, 104(%rsp)
	movq	.LC26(%rip), %rax
	movq	%rbp, 200(%rsp)
	movq	%rax, 120(%rsp)
	call	mk_tok@PLT
	movdqu	16(%rsp), %xmm0
	movdqu	32(%rsp), %xmm1
	movq	%r12, %rdi
	movdqu	48(%rsp), %xmm2
	movq	64(%rsp), %rax
	movups	%xmm0, 136(%rsp)
	movq	%rax, 184(%rsp)
	movups	%xmm1, 152(%rsp)
	movups	%xmm2, 168(%rsp)
	call	next@PLT
	testl	%r13d, %r13d
	jne	.L159
	movq	%r12, %rdi
	call	parse_program_ast@PLT
	leaq	136(%rsp), %rdi
	movq	%rax, %r12
	call	tok_free@PLT
	testl	%r14d, %r14d
	jne	.L185
.L144:
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	sem_check_program@PLT
.L146:
	movl	312(%rsp), %r8d
	testl	%r8d, %r8d
	je	.L147
	testq	%r15, %r15
	je	.L147
	movq	%r15, %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L150
	leaq	.LC31(%rip), %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L186
.L149:
	subq	$8, %rsp
	.cfi_def_cfa_offset 312
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movq	%r13, %rdi
	movl	344(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 320
	movl	344(%rsp), %r9d
	movl	24(%rsp), %r8d
	movl	20(%rsp), %ecx
	call	emit_program_c_ext@PLT
	movq	%r13, %rdi
	call	ferror@PLT
	movq	%r13, %rdi
	movl	%eax, %ebx
	call	fclose@PLT
	popq	%rsi
	.cfi_def_cfa_offset 312
	popq	%rdi
	.cfi_def_cfa_offset 304
	testl	%ebx, %ebx
	jne	.L162
	cmpl	$-1, %eax
	je	.L162
	movl	304(%rsp), %ecx
	testl	%ecx, %ecx
	je	.L154
	leaq	.LC36(%rip), %rsi
	movq	%r14, %rdi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	jne	.L155
	jmp	.L187
	.p2align 4,,10
	.p2align 3
.L156:
	movq	stdout(%rip), %rsi
	call	putc@PLT
.L155:
	movq	%rbx, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	cmpl	$-1, %eax
	jne	.L156
	movq	%rbx, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	jne	.L188
	movq	%rbx, %rdi
	call	fclose@PLT
.L154:
	movq	%rbp, %rdi
	call	free@PLT
.L137:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L189
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r14, %rax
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
.L147:
	.cfi_restore_state
	leaq	.LC32(%rip), %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L150
	movq	%rax, %rdi
	movl	$2, %esi
	call	mkstemps@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	js	.L190
	leaq	.LC31(%rip), %rsi
	movl	%eax, 12(%rsp)
	call	fdopen@PLT
	movl	12(%rsp), %edi
	testq	%rax, %rax
	movq	%rax, %r13
	jne	.L149
	movl	%edi, 4(%rsp)
	call	__errno_location@PLT
	movl	4(%rsp), %edi
	movl	(%rax), %ebx
	call	close@PLT
	movq	%r15, %rdi
	call	unlink@PLT
	movl	%ebx, %edi
	call	strerror@PLT
	leaq	.LC34(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L184:
	movq	%rdi, %rcx
	movl	$2, %esi
	leaq	96(%rsp), %r12
	movq	stderr(%rip), %rdi
	leaq	.LC25(%rip), %rdx
	call	__fprintf_chk@PLT
	leaq	88(%rsp), %rsi
	movq	%rbx, %rdi
	movq	$0, 88(%rsp)
	call	read_file_all
	leaq	112(%rsp), %rdx
	xorl	%esi, %esi
	movq	%rbx, %r8
	movq	%rax, %rbp
	movq	%rdx, %rdi
	xorl	%eax, %eax
	movl	$14, %ecx
	rep stosq
	movl	328(%rsp), %eax
	movl	$1, %edx
	leaq	16(%rsp), %rdi
	movl	$1, %ecx
	movq	%rbp, 96(%rsp)
	movl	%eax, 208(%rsp)
	movq	88(%rsp), %rax
	movq	%rbx, 128(%rsp)
	movq	%rax, 104(%rsp)
	movq	.LC26(%rip), %rax
	movq	%rbp, 200(%rsp)
	movq	%rax, 120(%rsp)
	call	mk_tok@PLT
	movq	64(%rsp), %rax
	movq	%r12, %rdi
	movdqu	16(%rsp), %xmm3
	movdqu	32(%rsp), %xmm4
	movdqu	48(%rsp), %xmm5
	movq	%rax, 184(%rsp)
	movups	%xmm3, 136(%rsp)
	movups	%xmm4, 152(%rsp)
	movups	%xmm5, 168(%rsp)
	call	next@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC27(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	testl	%r13d, %r13d
	jne	.L159
	movq	stderr(%rip), %rdi
	leaq	.LC28(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%r12, %rdi
	call	parse_program_ast@PLT
	leaq	136(%rsp), %rdi
	movq	%rax, %r12
	call	tok_free@PLT
	testl	%r14d, %r14d
	jne	.L191
.L142:
	movq	stderr(%rip), %rdi
	leaq	.LC29(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	sem_check_program@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC30(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L146
	.p2align 4,,10
	.p2align 3
.L185:
	movq	%r12, %rdi
	call	dump_ast_program@PLT
	movl	304(%rsp), %edx
	testl	%edx, %edx
	jne	.L144
	jmp	.L158
	.p2align 4,,10
	.p2align 3
.L191:
	movq	%r12, %rdi
	call	dump_ast_program@PLT
	movl	304(%rsp), %eax
	testl	%eax, %eax
	jne	.L142
.L158:
	movq	%rbp, %rdi
	call	free@PLT
.L140:
	xorl	%r14d, %r14d
	jmp	.L137
	.p2align 4,,10
	.p2align 3
.L159:
	movq	%r12, %rdi
	call	dump_token_stream@PLT
	movq	%rbp, %rdi
	call	free@PLT
	jmp	.L140
.L162:
	movq	%r14, %rsi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L150:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L189:
	call	__stack_chk_fail@PLT
.L190:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC33(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
.L188:
	movq	%r14, %rsi
	leaq	.LC37(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L187:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r14, %rsi
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L186:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r15, %rsi
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE76:
	.size	compile_b_to_c, .-compile_b_to_c
	.section	.rodata.str1.1
.LC38:
	.string	"a.out"
.LC39:
	.string	"--asm"
.LC40:
	.string	"--keep-c"
.LC41:
	.string	"--emit-c"
.LC42:
	.string	"-Wno-all"
.LC43:
	.string	"-Wno-extra"
.LC44:
	.string	"--byteptr"
.LC45:
	.string	"--wordptr"
.LC46:
	.string	"--word="
.LC47:
	.string	"16"
.LC48:
	.string	"32"
.LC49:
	.string	"host"
	.section	.rodata.str1.8
	.align 8
.LC50:
	.string	"--word must be 16, 32, or host"
	.section	.rodata.str1.1
.LC51:
	.string	"--strict"
.LC52:
	.string	"--pedantic"
.LC53:
	.string	"--dump-tokens"
.LC54:
	.string	"--dump-ast"
.LC55:
	.string	"--dump-c"
.LC56:
	.string	"--no-line"
.LC57:
	.string	"--verbose-errors"
.LC58:
	.string	"-v"
.LC59:
	.string	"--inline-runtime"
.LC60:
	.string	"missing value after -o"
.LC61:
	.string	"-l"
.LC62:
	.string	"missing value after -l"
.LC63:
	.string	"ncurses"
.LC64:
	.string	"ncursesw"
.LC65:
	.string	"curses"
.LC66:
	.string	"panel"
.LC67:
	.string	"panelw"
.LC68:
	.string	"-l%s"
.LC69:
	.string	"-X"
.LC70:
	.string	"missing value after -X"
.LC71:
	.string	"unknown option: %s"
.LC72:
	.string	"usage:\n"
	.section	.rodata.str1.8
	.align 8
.LC73:
	.string	"  %s [options] input.b ... [-o out]\n"
	.section	.rodata.str1.1
.LC74:
	.string	"Multi-file compilation:\n"
	.section	.rodata.str1.8
	.align 8
.LC75:
	.string	"  %s a.b b.b c.b -o prog    compile and link multiple .b files\n"
	.section	.rodata.str1.1
.LC76:
	.string	"options:\n"
	.section	.rodata.str1.8
	.align 8
.LC77:
	.string	"  -S          emit C code to stdout (single file only)\n"
	.align 8
.LC78:
	.string	"  --asm       emit assembly code to stdout (single file only)\n"
	.align 8
.LC79:
	.string	"  -c          compile to object file(s), don't link\n"
	.align 8
.LC80:
	.string	"  -E          emit C code to file (single file only)\n"
	.align 8
.LC81:
	.string	"  --keep-c    keep generated C files\n"
	.align 8
.LC82:
	.string	"  --emit-c    use a.b -> a.b.c naming for C files (implies --keep-c)\n"
	.align 8
.LC83:
	.string	"  -g          include debug information\n"
	.align 8
.LC84:
	.string	"  -l LIB      pass library to linker (can be repeated)\n"
	.align 8
.LC85:
	.string	"  -X FLAG     pass FLAG directly to gcc (can be repeated)\n"
	.align 8
.LC86:
	.string	"  -Wall       enable all warnings (default)\n"
	.align 8
.LC87:
	.string	"  -Wno-all    disable all warnings\n"
	.align 8
.LC88:
	.string	"  -Wextra     enable extra warnings (default)\n"
	.align 8
.LC89:
	.string	"  -Wno-extra  disable extra warnings\n"
	.align 8
.LC90:
	.string	"  -Werror     treat warnings as errors\n"
	.align 8
.LC91:
	.string	"  --byteptr   use byte-addressed pointers\n"
	.align 8
.LC92:
	.string	"  --wordptr   use word-addressed pointers (strict/16-bit default)\n"
	.align 8
.LC93:
	.string	"  --word=N    word size: 16, 32, or host (default: host)\n"
	.align 8
.LC94:
	.string	"              16-bit mode uses translated B addresses and packed words\n"
	.align 8
.LC95:
	.string	"  -v          verbose compilation output\n"
	.align 8
.LC96:
	.string	"  --inline-runtime  embed runtime in each C file (old behavior)\n"
	.section	.rodata.str1.1
.LC97:
	.string	"Strictness:\n"
	.section	.rodata.str1.8
	.align 8
.LC98:
	.string	"  --strict        select the Thompson PDP-11 B72 dialect checks\n"
	.align 8
.LC99:
	.string	"  --pedantic      error on any non-standard syntax (use with --strict)\n"
	.align 8
.LC100:
	.string	"Extensions disabled by --strict:\n"
	.align 8
.LC101:
	.string	"  - Hex literals (0x...)       use octal instead\n"
	.align 8
.LC102:
	.string	"  - Line comments (//)         use /* */ instead\n"
	.align 8
.LC103:
	.string	"  - Backslash escapes (\\n)     use *n instead\n"
	.align 8
.LC104:
	.string	"  - C-style compound (+=)      use =+ instead\n"
	.align 8
.LC105:
	.string	"  - Bracketed auto vectors      use auto v 3; instead\n"
	.align 8
.LC106:
	.string	"  - break/continue/default      ordinary identifiers in B72\n"
	.align 8
.LC107:
	.string	"  - Logical OR (||)            use | or ?: instead\n"
	.align 8
.LC108:
	.string	"  - Long char constants        use one or two chars\n"
	.align 8
.LC109:
	.string	"  --dump-tokens  show tokenized input\n"
	.align 8
.LC110:
	.string	"  --dump-ast     show parsed AST\n"
	.align 8
.LC111:
	.string	"  --dump-c       emit generated C even when compiling\n"
	.align 8
.LC112:
	.string	"  --no-line      disable #line directives\n"
	.align 8
.LC113:
	.string	"  --verbose-errors use verbose error messages instead of 2-letter codes\n"
	.align 8
.LC114:
	.string	"-c with -o requires exactly one input"
	.align 8
.LC115:
	.string	"inputs produce the same object path '%s'; compile them separately with -o"
	.align 8
.LC116:
	.string	"conflicting external definition '%s'"
	.align 8
.LC117:
	.string	"duplicate external function '%s'"
	.align 8
.LC118:
	.string	"duplicate external variable '%s'"
	.align 8
.LC119:
	.string	"--asm only works with a single input file"
	.section	.rodata.str1.1
.LC120:
	.string	"-S"
.LC121:
	.string	"-"
.LC122:
	.string	"Generated C: %s\n"
	.section	.rodata.str1.8
	.align 8
.LC123:
	.string	"-S and --asm only work with a single input file"
	.align 8
.LC124:
	.string	"-E only works with a single input file"
	.section	.rodata.str1.1
.LC125:
	.string	"%s.c"
.LC126:
	.string	"Compiled %s -> %s\n"
.LC127:
	.string	"Linking %zu file(s)...\n"
.LC129:
	.string	"gcc failed (exit %d)\n"
.LC130:
	.string	"Generated C files:\n"
.LC131:
	.string	"  %s\n"
.LC132:
	.string	"Kept: %s\n"
	.text
	.p2align 4
	.type	run_main, @function
run_main:
.LFB77:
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
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%edi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$488, %rsp
	.cfi_def_cfa_offset 544
	movq	(%rsi), %rdi
	movq	%fs:40, %rax
	movq	%rax, 472(%rsp)
	xorl	%eax, %eax
	call	init_libb_path
	leaq	g_libb_dir(%rip), %rax
	movq	%rax, g_libb_path(%rip)
	call	arena_new@PLT
	pxor	%xmm0, %xmm0
	movq	$0, 224(%rsp)
	movq	%rax, g_compilation_arena(%rip)
	movq	$0, 256(%rsp)
	movq	$0, 16+g_known_functions(%rip)
	movq	$0, 16+g_known_variables(%rip)
	movaps	%xmm0, 208(%rsp)
	movaps	%xmm0, 240(%rsp)
	movups	%xmm0, g_known_functions(%rip)
	movups	%xmm0, g_known_variables(%rip)
	cmpl	$1, %ebp
	jle	.L299
	xorl	%esi, %esi
	xorl	%r8d, %r8d
	movq	$0, 48(%rsp)
	movl	$1, %r15d
	movl	$1, 116(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 44(%rsp)
	movl	$0, 132(%rsp)
	movl	$0, 112(%rsp)
	movl	$0, 60(%rsp)
	movl	$1, 40(%rsp)
	movl	$0, 140(%rsp)
	movl	$1, 128(%rsp)
	movl	$1, 124(%rsp)
	movl	$0, 136(%rsp)
	movl	$0, 120(%rsp)
	movl	$0, 56(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movl	$0, (%rsp)
	movl	%r8d, 8(%rsp)
	movl	%esi, 32(%rsp)
	jmp	.L212
	.p2align 4,,10
	.p2align 3
.L428:
	cmpb	$83, 1(%r14)
	jne	.L331
	cmpb	$0, 2(%r14)
	jne	.L331
	movl	$1, (%rsp)
.L195:
	addl	$1, %r15d
	cmpl	%r15d, %ebp
	jle	.L427
.L212:
	movslq	%r15d, %rax
	movq	(%rbx,%rax,8), %r14
	leaq	0(,%rax,8), %r12
	movzbl	(%r14), %r13d
	cmpl	$45, %r13d
	je	.L428
.L331:
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L301
	cmpl	$45, %r13d
	je	.L429
.L333:
	leaq	.LC40(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L423
	leaq	.LC41(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L305
	cmpl	$45, %r13d
	je	.L430
.L334:
	leaq	.LC13(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L307
	leaq	.LC42(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L308
	leaq	.LC14(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L309
	leaq	.LC43(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L310
	leaq	.LC15(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L311
	leaq	.LC44(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L312
	leaq	.LC45(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L313
	movl	$7, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L199
	addq	$7, %r14
	leaq	.LC47(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L314
	leaq	.LC48(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L315
	leaq	.LC49(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	movl	%eax, 24(%rsp)
	testl	%eax, %eax
	je	.L195
	leaq	.LC50(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L301:
	addl	$1, %r15d
	movl	$1, 16(%rsp)
	cmpl	%r15d, %ebp
	jg	.L212
.L427:
	movl	8(%rsp), %r8d
	movl	32(%rsp), %esi
	testl	%r8d, %r8d
	je	.L193
.L213:
	movl	%esi, g_verbose_errors(%rip)
	movq	248(%rsp), %rsi
	movl	$1, g_no_line(%rip)
	testq	%rsi, %rsi
	je	.L431
	movl	(%rsp), %eax
	movl	16(%rsp), %r15d
	orl	%eax, %r15d
	movl	28(%rsp), %eax
	orl	%r15d, %eax
	je	.L432
	leaq	272(%rsp), %rdx
	xorl	%eax, %eax
	movl	$6, %ecx
	movq	%rdx, %rdi
	rep stosl
	movl	20(%rsp), %ecx
	movl	%r15d, %eax
	xorl	$1, %eax
	andl	%ecx, %eax
	movl	28(%rsp), %ecx
	xorl	$1, %ecx
	testb	%cl, %al
	jne	.L227
.L237:
	cmpq	$0, 48(%rsp)
	je	.L433
.L228:
	testl	%r15d, %r15d
	je	.L296
	cmpq	$1, 248(%rsp)
	jbe	.L242
.L241:
	leaq	336(%rsp), %rax
	xorl	%r15d, %r15d
	leaq	304(%rsp), %r10
	movq	%rax, 72(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	.LC26(%rip), %rax
	movq	%r15, 8(%rsp)
	movq	%rax, 96(%rsp)
	leaq	144(%rsp), %rax
	movq	%rax, 64(%rsp)
	leaq	376(%rsp), %rax
	movq	%rax, 88(%rsp)
	movq	%r10, 104(%rsp)
	.p2align 4,,10
	.p2align 3
.L244:
	movq	8(%rsp), %rdx
	movq	240(%rsp), %rax
	movq	104(%rsp), %rsi
	movq	(%rax,%rdx,8), %rbx
	movq	$0, 304(%rsp)
	movq	%rbx, %rdi
	call	read_file_all
	movq	80(%rsp), %rdi
	movq	%rbx, %r8
	xorl	%esi, %esi
	movq	%rax, %rbp
	movl	$14, %ecx
	xorl	%eax, %eax
	movl	$1, %edx
	rep stosq
	movl	24(%rsp), %eax
	movq	64(%rsp), %rdi
	movl	$1, %ecx
	movq	%rbx, 368(%rsp)
	movl	%eax, 448(%rsp)
	movq	304(%rsp), %rax
	movq	%rbp, 336(%rsp)
	movq	%rax, 344(%rsp)
	movq	96(%rsp), %rax
	movq	%rbp, 440(%rsp)
	movq	%rax, 360(%rsp)
	call	mk_tok@PLT
	movq	72(%rsp), %rbx
	movdqu	144(%rsp), %xmm1
	movdqu	160(%rsp), %xmm2
	movq	192(%rsp), %rax
	movdqu	176(%rsp), %xmm3
	movq	%rbx, %rdi
	movups	%xmm1, 376(%rsp)
	movups	%xmm2, 392(%rsp)
	movups	%xmm3, 408(%rsp)
	movq	%rax, 424(%rsp)
	call	next@PLT
	movq	%rbx, %rdi
	xorl	%ebx, %ebx
	call	parse_program_ast@PLT
	movq	88(%rsp), %rdi
	movq	%rax, %r15
	call	tok_free@PLT
	cmpq	$0, 8(%r15)
	je	.L260
	movq	%rbp, 32(%rsp)
	movq	%r15, %rbp
	movq	%rbx, %r15
	jmp	.L243
	.p2align 4,,10
	.p2align 3
.L246:
	cmpl	$2, %eax
	je	.L434
.L253:
	addq	$1, %r15
	cmpq	8(%rbp), %r15
	jnb	.L435
.L243:
	movq	0(%rbp), %rax
	movq	(%rax,%r15,8), %rcx
	movl	(%rcx), %eax
	cmpl	$1, %eax
	jne	.L246
	movq	8(%rcx), %rax
	movq	8+g_known_variables(%rip), %r13
	movq	(%rax), %r14
	leaq	g_known_variables(%rip), %rax
	movq	(%rax), %r12
	testq	%r13, %r13
	je	.L247
	xorl	%ebx, %ebx
	jmp	.L249
	.p2align 4,,10
	.p2align 3
.L436:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L247
.L249:
	movq	(%r12,%rbx,8), %rdi
	movq	%r14, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L436
.L255:
	movq	%r14, %rsi
	leaq	.LC116(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L429:
	cmpb	$99, 1(%r14)
	je	.L437
.L332:
	cmpl	$45, %r13d
	jne	.L333
	cmpb	$69, 1(%r14)
	jne	.L333
	cmpb	$0, 2(%r14)
	jne	.L333
	movl	$1, 28(%rsp)
	jmp	.L195
	.p2align 4,,10
	.p2align 3
.L437:
	cmpb	$0, 2(%r14)
	jne	.L332
	movl	$1, 20(%rsp)
	jmp	.L195
.L305:
	movl	$1, 120(%rsp)
.L423:
	movl	$1, 56(%rsp)
	jmp	.L195
.L299:
	xorl	%eax, %eax
	xorl	%r15d, %r15d
	movl	$1, 116(%rsp)
	xorl	%esi, %esi
	movl	%eax, 24(%rsp)
	movl	%eax, 44(%rsp)
	xorl	%eax, %eax
	movl	%eax, 132(%rsp)
	movl	%eax, 112(%rsp)
	movl	%eax, 60(%rsp)
	xorl	%eax, %eax
	movl	%eax, 140(%rsp)
	xorl	%eax, %eax
	movq	%r15, 48(%rsp)
	movl	$1, 40(%rsp)
	movl	$1, 128(%rsp)
	movl	$1, 124(%rsp)
	movl	%eax, 136(%rsp)
	movl	%eax, 120(%rsp)
	movl	%eax, 56(%rsp)
	movl	%eax, 28(%rsp)
	movl	%eax, 20(%rsp)
	movl	%eax, 16(%rsp)
	movl	%eax, (%rsp)
.L193:
	cmpl	$0, g_strict(%rip)
	jne	.L328
	cmpl	$16, 24(%rsp)
	jne	.L213
.L328:
	xorl	%r14d, %r14d
	movl	%r14d, 40(%rsp)
	jmp	.L213
.L432:
	movl	132(%rsp), %eax
	movl	112(%rsp), %edx
	xorl	$1, %eax
	andl	%edx, %eax
	movl	60(%rsp), %edx
	orl	%edx, %eax
	jne	.L438
	leaq	272(%rsp), %rdx
	movl	$6, %ecx
	cmpl	$0, 20(%rsp)
	movq	%rdx, %rdi
	rep stosl
	je	.L223
.L227:
	subq	$1, %rsi
	je	.L329
	cmpq	$0, 48(%rsp)
	jne	.L224
.L329:
	leaq	240(%rsp), %rax
	movl	%r15d, 64(%rsp)
	movq	48(%rsp), %r14
	xorl	%r13d, %r13d
	movq	%rax, 8(%rsp)
	movq	%rdx, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L226:
	testq	%r14, %r14
	je	.L229
	movq	%r14, %rdi
	call	sdup@PLT
	movq	%rax, %rbx
.L230:
	movq	280(%rsp), %r12
	testq	%r12, %r12
	je	.L234
	movq	272(%rsp), %r15
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L236:
	movq	(%r15,%rbp,8), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L439
	addq	$1, %rbp
	cmpq	%r12, %rbp
	jne	.L236
.L234:
	movq	8(%rsp), %rsi
	movq	%rbx, %rdi
	addq	$1, %r13
	call	protect_input
	movq	32(%rsp), %rdi
	movq	%rbx, %rsi
	call	vec_push@PLT
	cmpq	248(%rsp), %r13
	jb	.L226
	movl	64(%rsp), %r15d
	jmp	.L237
.L430:
	cmpb	$103, 1(%r14)
	jne	.L334
	cmpb	$0, 2(%r14)
	jne	.L334
	movl	$1, 136(%rsp)
	jmp	.L195
	.p2align 4,,10
	.p2align 3
.L247:
	movq	8+g_known_functions(%rip), %r13
	movq	g_known_functions(%rip), %r12
	testq	%r13, %r13
	je	.L250
	xorl	%ebx, %ebx
	jmp	.L252
	.p2align 4,,10
	.p2align 3
.L440:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L250
.L252:
	movq	(%r12,%rbx,8), %rdi
	movq	%r14, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L440
	movq	%r14, %rsi
	leaq	.LC117(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L250:
	movq	%r14, %rdi
	addq	$1, %r15
	call	sdup@PLT
	leaq	g_known_functions(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	cmpq	8(%rbp), %r15
	jb	.L243
.L435:
	movq	32(%rsp), %rbp
.L260:
	movq	%rbp, %rdi
	call	free@PLT
	addq	$1, 8(%rsp)
	movq	8(%rsp), %rax
	cmpq	248(%rsp), %rax
	jb	.L244
	cmpl	$0, 16(%rsp)
	movq	104(%rsp), %r10
	movq	248(%rsp), %rax
	je	.L261
.L297:
	subq	$1, %rax
	jne	.L441
	pushq	%rbp
	.cfi_def_cfa_offset 552
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$1, %edx
	pushq	$0
	.cfi_def_cfa_offset 560
	movl	40(%rsp), %r15d
	pushq	%r15
	.cfi_def_cfa_offset 568
	pushq	$0
	.cfi_def_cfa_offset 576
	pushq	$0
	.cfi_def_cfa_offset 584
	pushq	$0
	.cfi_def_cfa_offset 592
	movq	288(%rsp), %rax
	movl	92(%rsp), %r14d
	movl	88(%rsp), %r13d
	movq	(%rax), %rdi
	movl	%r14d, %ecx
	movl	%r13d, %esi
	call	compile_b_to_c
	leaq	384(%rsp), %rdi
	movl	$6, %ecx
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	movq	%rax, %rbx
	xorl	%eax, %eax
	leaq	336(%rsp), %rbp
	rep stosl
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	leaq	208(%rsp), %r12
	call	vec_push@PLT
	leaq	.LC120(%rip), %rdi
	call	sdup@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	pushq	%r14
	.cfi_def_cfa_offset 552
	xorl	%edx, %edx
	movq	%rbp, %rdi
	pushq	%r15
	.cfi_def_cfa_offset 560
	leaq	.LC121(%rip), %rsi
	pushq	%r13
	.cfi_def_cfa_offset 568
	pushq	$0
	.cfi_def_cfa_offset 576
	pushq	%r12
	.cfi_def_cfa_offset 584
	movl	180(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 592
	movl	176(%rsp), %r9d
	movl	172(%rsp), %r8d
	movl	184(%rsp), %ecx
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	movl	%eax, %ebp
	movl	56(%rsp), %eax
	orl	%ebp, %eax
	jne	.L442
	movq	%rbx, %rdi
	call	unlink@PLT
.L264:
	movq	%rbx, %rdi
	xorl	%ebx, %ebx
	call	free@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	movq	%rbx, g_compilation_arena(%rip)
	jmp	.L192
	.p2align 4,,10
	.p2align 3
.L434:
	movq	8(%rcx), %rax
	movq	8+g_known_functions(%rip), %r13
	movq	g_known_functions(%rip), %r12
	movq	16(%rax), %r14
	testq	%r13, %r13
	je	.L254
	xorl	%ebx, %ebx
	jmp	.L256
	.p2align 4,,10
	.p2align 3
.L443:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L254
.L256:
	movq	(%r12,%rbx,8), %rdi
	movq	%r14, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L443
	jmp	.L255
	.p2align 4,,10
	.p2align 3
.L254:
	movq	8+g_known_variables(%rip), %r13
	leaq	g_known_variables(%rip), %rax
	movq	(%rax), %r12
	testq	%r13, %r13
	je	.L257
	xorl	%ebx, %ebx
	jmp	.L259
	.p2align 4,,10
	.p2align 3
.L444:
	addq	$1, %rbx
	cmpq	%rbx, %r13
	je	.L257
.L259:
	movq	(%r12,%rbx,8), %rdi
	movq	%r14, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L444
	movq	%r14, %rsi
	leaq	.LC118(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L257:
	movq	%r14, %rdi
	call	sdup@PLT
	leaq	g_known_variables(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L253
.L223:
	cmpq	$0, 48(%rsp)
	je	.L445
.L296:
	movl	20(%rsp), %eax
	xorl	$1, %eax
	orl	28(%rsp), %eax
	jne	.L295
	cmpq	$1, 248(%rsp)
	ja	.L241
.L425:
	leaq	304(%rsp), %r10
.L267:
	xorl	%eax, %eax
	movl	$6, %ecx
	movq	%r10, %rdi
	xorl	%r13d, %r13d
	cmpq	$0, 248(%rsp)
	leaq	.LC125(%rip), %r15
	leaq	240(%rsp), %r14
	rep stosl
	je	.L278
	movq	%r14, (%rsp)
	movq	%r10, %r14
	jmp	.L272
.L448:
	movq	%r12, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rbx
	movq	%rbx, %rdi
	call	malloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L276
	movq	%rbx, %rdx
	movq	%r12, %r8
	movq	%r15, %rcx
	movq	%rax, %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	movq	(%rsp), %rsi
	movq	%rbp, %rdi
	call	protect_input
	movq	%r12, %rdi
	movl	$1, %edx
	pushq	%rsi
	.cfi_def_cfa_offset 552
	movl	124(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 560
	movl	40(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 568
	pushq	%rbp
	.cfi_def_cfa_offset 576
	pushq	$1
	.cfi_def_cfa_offset 584
	movl	172(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 592
	movl	160(%rsp), %r9d
	movl	108(%rsp), %r8d
	movl	92(%rsp), %ecx
	movl	88(%rsp), %esi
	call	compile_b_to_c
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	free@PLT
.L293:
	movq	%rbx, %rsi
	movq	%r14, %rdi
	call	vec_push@PLT
	movl	44(%rsp), %ecx
	testl	%ecx, %ecx
	jne	.L446
.L277:
	addq	$1, %r13
	cmpq	248(%rsp), %r13
	jnb	.L447
.L272:
	movq	240(%rsp), %rax
	movl	120(%rsp), %edi
	movq	(%rax,%r13,8), %r12
	testl	%edi, %edi
	jne	.L448
	pushq	%rax
	.cfi_def_cfa_offset 552
	movl	124(%rsp), %eax
	movl	$1, %edx
	movq	%r12, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 560
	movl	40(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 568
	pushq	$0
	.cfi_def_cfa_offset 576
	pushq	$0
	.cfi_def_cfa_offset 584
	movl	172(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 592
	movl	160(%rsp), %r9d
	movl	108(%rsp), %r8d
	movl	92(%rsp), %ecx
	movl	88(%rsp), %esi
	call	compile_b_to_c
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	movq	%rax, %rbx
	jmp	.L293
.L438:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%r12d, %r12d
	call	arena_mark@PLT
	cmpq	$0, 248(%rsp)
	je	.L424
	movl	44(%rsp), %r14d
	movl	24(%rsp), %r15d
	movq	%r12, %r13
	movq	%rax, %rbp
	movl	116(%rsp), %ebx
	movq	%rdx, %r12
.L220:
	movq	240(%rsp), %rax
	subq	$8, %rsp
	.cfi_def_cfa_offset 552
	movl	%r14d, %ecx
	movl	$1, %edx
	movq	(%rax,%r13,8), %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 560
	addq	$1, %r13
	pushq	%r15
	.cfi_def_cfa_offset 568
	pushq	$0
	.cfi_def_cfa_offset 576
	pushq	$0
	.cfi_def_cfa_offset 584
	pushq	$0
	.cfi_def_cfa_offset 592
	movl	160(%rsp), %r9d
	movl	108(%rsp), %r8d
	movl	88(%rsp), %esi
	call	compile_b_to_c
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	g_compilation_arena(%rip), %rdi
	call	arena_rewind@PLT
	cmpq	248(%rsp), %r13
	jb	.L220
.L424:
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%r10d, %r10d
	movq	%r10, g_compilation_arena(%rip)
.L221:
	xorl	%ebp, %ebp
.L192:
	movq	472(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L449
	addq	$488, %rsp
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
.L307:
	.cfi_restore_state
	movl	$1, 124(%rsp)
	jmp	.L195
.L242:
	cmpl	$0, 16(%rsp)
	movq	248(%rsp), %rax
	jne	.L297
	leaq	336(%rsp), %rax
	leaq	304(%rsp), %r10
	movq	%rax, 72(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	.LC26(%rip), %rax
	movq	%rax, 96(%rsp)
	leaq	144(%rsp), %rax
	movq	%rax, 64(%rsp)
	leaq	376(%rsp), %rax
	movq	%rax, 88(%rsp)
.L266:
	movq	240(%rsp), %rax
	xorl	%r11d, %r11d
	movq	%r10, %rsi
	movq	(%rax), %rbx
	movq	%r11, 304(%rsp)
	movq	%rbx, %rdi
	call	read_file_all
	movq	80(%rsp), %rdi
	movq	%rbx, %r8
	xorl	%esi, %esi
	movq	%rax, %rbp
	movl	$28, %ecx
	xorl	%eax, %eax
	movq	64(%rsp), %r14
	rep stosl
	movq	304(%rsp), %rax
	movl	24(%rsp), %r15d
	movl	$1, %edx
	movq	%r14, %rdi
	movl	$1, %ecx
	movq	%rbp, 336(%rsp)
	movq	%rax, 344(%rsp)
	movq	96(%rsp), %rax
	movl	%r15d, 448(%rsp)
	movq	%rax, 360(%rsp)
	movq	%rbx, 368(%rsp)
	movq	%rbp, 440(%rsp)
	call	mk_tok@PLT
	movq	88(%rsp), %rdi
	movq	%r14, %rsi
	movl	$14, %ecx
	rep movsl
	movq	72(%rsp), %r14
	movq	%r14, %rdi
	call	next@PLT
	movq	%r14, %rdi
	call	parse_program_ast@PLT
	leaq	376(%rsp), %rdi
	movq	%rax, %r12
	call	tok_free@PLT
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	sem_check_program@PLT
	movl	40(%rsp), %ecx
	movl	%r15d, %r9d
	movq	%rbx, %rdx
	movq	stdout(%rip), %rdi
	movl	$1, %r8d
	movq	%r12, %rsi
	call	emit_program_c@PLT
	movq	%rbp, %rdi
	call	free@PLT
	jmp	.L424
.L442:
	movq	stderr(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC122(%rip), %rdx
	call	__fprintf_chk@PLT
	jmp	.L264
.L261:
	cmpl	$0, (%rsp)
	je	.L265
	cmpq	$1, %rax
	jbe	.L266
	leaq	.LC123(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L229:
	movq	240(%rsp), %rax
	movl	$47, %esi
	movq	(%rax,%r13,8), %r12
	movq	%r12, %rdi
	call	strrchr@PLT
	movl	$46, %esi
	leaq	1(%rax), %rdx
	testq	%rax, %rax
	cmovne	%rdx, %r12
	movq	%r12, %rdi
	call	strrchr@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L232
	cmpq	%rax, %r12
	je	.L232
	subq	%r12, %rbp
.L233:
	leaq	3(%rbp), %rdi
	call	xmalloc@PLT
	movq	%rbp, %rdx
	movq	%r12, %rsi
	movl	$28462, %r12d
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	memcpy@PLT
	addq	%rbx, %rbp
	movw	%r12w, 0(%rbp)
	movb	$0, 2(%rbp)
	jmp	.L230
.L232:
	movq	%r12, %rdi
	call	strlen@PLT
	movq	%rax, %rbp
	jmp	.L233
.L433:
	leaq	.LC38(%rip), %rax
	movq	%rax, 48(%rsp)
	jmp	.L228
.L445:
	leaq	.LC38(%rip), %rax
	movq	%rax, 48(%rsp)
.L295:
	movq	48(%rsp), %rdi
	leaq	240(%rsp), %rsi
	call	protect_input
	cmpq	$1, 248(%rsp)
	ja	.L241
	cmpl	$0, 28(%rsp)
	je	.L425
	leaq	336(%rsp), %rax
	leaq	304(%rsp), %r10
	movq	%rax, 72(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	.LC26(%rip), %rax
	movq	%rax, 96(%rsp)
	leaq	144(%rsp), %rax
	movq	%rax, 64(%rsp)
	leaq	376(%rsp), %rax
	movq	%rax, 88(%rsp)
.L268:
	movq	240(%rsp), %rax
	xorl	%r9d, %r9d
	movq	%r10, %rsi
	movq	(%rax), %rbp
	movq	%r9, 304(%rsp)
	movq	%rbp, %rdi
	call	read_file_all
	movq	80(%rsp), %rdi
	movq	%rbp, %r8
	xorl	%esi, %esi
	movq	%rax, %rbx
	movl	$28, %ecx
	xorl	%eax, %eax
	movq	64(%rsp), %r15
	rep stosl
	movl	24(%rsp), %eax
	movl	$1, %edx
	movl	$1, %ecx
	movq	%r15, %rdi
	movq	%rbx, 336(%rsp)
	movl	%eax, 448(%rsp)
	movq	304(%rsp), %rax
	movq	%rbp, 368(%rsp)
	movq	%rax, 344(%rsp)
	movq	96(%rsp), %rax
	movq	%rbx, 440(%rsp)
	movq	%rax, 360(%rsp)
	call	mk_tok@PLT
	movq	88(%rsp), %rdi
	movq	%r15, %rsi
	movl	$14, %ecx
	rep movsl
	movq	72(%rsp), %r15
	movq	%r15, %rdi
	call	next@PLT
	movq	%r15, %rdi
	call	parse_program_ast@PLT
	leaq	376(%rsp), %rdi
	movq	%rax, %r12
	call	tok_free@PLT
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	sem_check_program@PLT
	movq	48(%rsp), %rdi
	leaq	.LC31(%rip), %rsi
	call	fopen@PLT
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L450
	movl	24(%rsp), %r9d
	movl	40(%rsp), %ecx
	movq	%rbp, %rdx
	movq	%rax, %rdi
	movl	$1, %r8d
	movq	%r12, %rsi
	call	emit_program_c@PLT
	movq	%r13, %rdi
	call	ferror@PLT
	movq	%r13, %rdi
	movl	%eax, %ebp
	call	fclose@PLT
	testl	%ebp, %ebp
	jne	.L330
	addl	$1, %eax
	je	.L330
	movq	%rbx, %rdi
	call	free@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%r8d, %r8d
	movq	%r8, g_compilation_arena(%rip)
	jmp	.L221
.L431:
	movq	stderr(%rip), %rdi
	leaq	.LC72(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC22(%rip), %rbp
	call	__fprintf_chk@PLT
	movq	(%rbx), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC73(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC74(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	(%rbx), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC75(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	leaq	.LC84(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC85(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC86(%rip), %rdx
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
	movq	%rbp, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC97(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC98(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC99(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC100(%rip), %rdx
	movl	$2, %esi
	xorl	%r13d, %r13d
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
	movq	%rbp, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	movl	$2, %ebp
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
	movq	stderr(%rip), %rdi
	leaq	.LC112(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC113(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	movq	%r13, g_compilation_arena(%rip)
	jmp	.L192
.L308:
	xorl	%esi, %esi
	movl	%esi, 124(%rsp)
	jmp	.L195
.L447:
	movq	%r14, %r10
.L278:
	cmpl	$0, 44(%rsp)
	jne	.L451
.L274:
	xorl	%ebx, %ebx
	cmpl	$0, 20(%rsp)
	jne	.L426
	movl	44(%rsp), %eax
	xorl	%edx, %edx
	movq	%r10, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 552
	movl	32(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 560
	movl	56(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 568
	movl	140(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 576
	leaq	240(%rsp), %rax
	pushq	%rax
	.cfi_def_cfa_offset 584
	movl	180(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 592
	movl	176(%rsp), %r9d
	movl	172(%rsp), %r8d
	movl	184(%rsp), %ecx
	movq	96(%rsp), %rsi
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	testl	%eax, %eax
	je	.L284
.L282:
	movq	stderr(%rip), %rdi
	movl	%eax, %ecx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC129(%rip), %rdx
	call	__fprintf_chk@PLT
	cmpl	$0, 56(%rsp)
	je	.L285
.L288:
	movq	g_compilation_arena(%rip), %rdi
	movl	$1, %ebp
	call	arena_free@PLT
	xorl	%edx, %edx
	movq	%rdx, g_compilation_arena(%rip)
	jmp	.L192
.L283:
	movq	304(%rsp), %rax
	movups	%xmm0, 344(%rsp)
	movl	$1, %edx
	leaq	336(%rsp), %rdi
	leaq	(%rax,%rbx,8), %rax
	movq	%rax, 336(%rsp)
	movq	272(%rsp), %rax
	movq	(%rax,%rbx,8), %rsi
	movl	44(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 552
	movl	32(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 560
	movl	56(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 568
	movl	140(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 576
	leaq	240(%rsp), %rax
	pushq	%rax
	.cfi_def_cfa_offset 584
	movl	180(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 592
	movl	176(%rsp), %r9d
	movl	172(%rsp), %r8d
	movl	184(%rsp), %ecx
	call	run_gcc_multi
	addq	$48, %rsp
	.cfi_def_cfa_offset 544
	testl	%eax, %eax
	jne	.L282
	addq	$1, %rbx
.L426:
	movdqa	.LC128(%rip), %xmm0
	cmpq	312(%rsp), %rbx
	jb	.L283
.L284:
	xorl	%ebx, %ebx
	leaq	.LC132(%rip), %r12
	jmp	.L291
.L289:
	cmpl	$0, 44(%rsp)
	jne	.L452
.L290:
	movq	%rbp, %rdi
	addq	$1, %rbx
	call	free@PLT
.L291:
	cmpq	312(%rsp), %rbx
	jnb	.L424
	movq	304(%rsp), %rax
	cmpl	$0, 56(%rsp)
	movq	(%rax,%rbx,8), %rbp
	jne	.L289
	movq	%rbp, %rdi
	call	unlink@PLT
	jmp	.L290
.L309:
	movl	$1, 128(%rsp)
	jmp	.L195
.L451:
	movq	312(%rsp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r10, (%rsp)
	movq	stderr(%rip), %rdi
	leaq	.LC127(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	(%rsp), %r10
	jmp	.L274
.L446:
	movq	stderr(%rip), %rdi
	movq	%rbx, %r8
	movq	%r12, %rcx
	xorl	%eax, %eax
	leaq	.LC126(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L277
.L452:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rcx
	movq	%r12, %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L290
.L265:
	cmpl	$0, 28(%rsp)
	je	.L267
	cmpq	$1, %rax
	jbe	.L268
	leaq	.LC124(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L439:
	movq	%rbx, %rsi
	leaq	.LC115(%rip), %rdi
	call	dief@PLT
.L311:
	movl	$1, 140(%rsp)
	jmp	.L195
.L310:
	xorl	%ecx, %ecx
	movl	%ecx, 128(%rsp)
	jmp	.L195
.L224:
	leaq	.LC114(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L276:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L330:
	movq	48(%rsp), %rsi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L285:
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	leaq	.LC130(%rip), %rdx
	leaq	.LC131(%rip), %rbp
	call	__fprintf_chk@PLT
	jmp	.L286
.L287:
	movq	304(%rsp), %rax
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	movl	$2, %esi
	movq	(%rax,%rbx,8), %rcx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__fprintf_chk@PLT
.L286:
	cmpq	312(%rsp), %rbx
	jb	.L287
	jmp	.L288
.L441:
	leaq	.LC119(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L449:
	call	__stack_chk_fail@PLT
.L313:
	xorl	%edx, %edx
	movl	$1, 8(%rsp)
	movl	%edx, 40(%rsp)
	jmp	.L195
.L312:
	movl	$1, 8(%rsp)
	movl	$1, 40(%rsp)
	jmp	.L195
.L450:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	48(%rsp), %rsi
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L315:
	movl	$32, 24(%rsp)
	jmp	.L195
.L314:
	movl	$16, 24(%rsp)
	jmp	.L195
.L199:
	leaq	.LC51(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L200
	movl	$1, g_strict(%rip)
	xorl	%edi, %edi
	movl	%edi, g_extensions(%rip)
	jmp	.L195
.L200:
	leaq	.LC52(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L201
	movl	$1, g_pedantic(%rip)
	jmp	.L195
.L201:
	leaq	.LC53(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L316
	leaq	.LC54(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L317
	leaq	.LC55(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L318
	leaq	.LC56(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L195
	leaq	.LC57(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L319
	leaq	.LC58(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L320
	leaq	.LC59(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L321
	leaq	.LC18(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L202
	addl	$1, %r15d
	cmpl	%ebp, %r15d
	jge	.L453
	movq	8(%rbx,%r12), %rax
	movq	%rax, 48(%rsp)
	jmp	.L195
.L316:
	movl	$1, 60(%rsp)
	jmp	.L195
.L453:
	leaq	.LC60(%rip), %rdi
	call	dief@PLT
.L202:
	leaq	.LC61(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L204
	addl	$1, %r15d
	cmpl	%ebp, %r15d
	jge	.L454
	movq	8(%rbx,%r12), %r12
	leaq	.LC63(%rip), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L206
	leaq	.LC64(%rip), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L206
	leaq	.LC65(%rip), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L206
	leaq	.LC66(%rip), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L206
	leaq	.LC67(%rip), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L207
.L206:
	movl	$1, g_use_curses(%rip)
.L207:
	movq	%r12, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 64(%rsp)
	call	malloc@PLT
	movq	64(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r14
	je	.L276
	movq	%rsi, %rcx
	movq	%rax, %rdi
	movq	%r12, %r9
	movl	$2, %edx
	leaq	.LC68(%rip), %r8
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	leaq	208(%rsp), %rax
	movq	%r14, %rsi
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L195
.L454:
	leaq	.LC62(%rip), %rdi
	call	dief@PLT
.L321:
	xorl	%eax, %eax
	movl	%eax, 116(%rsp)
	jmp	.L195
.L204:
	leaq	.LC69(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L209
	addl	$1, %r15d
	cmpl	%ebp, %r15d
	jge	.L455
	movq	8(%rbx,%r12), %rdi
	call	sdup@PLT
	leaq	208(%rsp), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L195
.L320:
	movl	$1, 44(%rsp)
	jmp	.L195
.L319:
	movl	$1, 32(%rsp)
	jmp	.L195
.L318:
	movl	$1, 132(%rsp)
	jmp	.L195
.L317:
	movl	$1, 112(%rsp)
	jmp	.L195
.L455:
	leaq	.LC70(%rip), %rdi
	call	dief@PLT
.L209:
	cmpb	$45, (%r14)
	je	.L456
	leaq	240(%rsp), %rdi
	movq	%r14, %rsi
	call	vec_push@PLT
	jmp	.L195
.L456:
	movq	%r14, %rsi
	leaq	.LC71(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE77:
	.size	run_main, .-run_main
	.section	.rodata.str1.1
.LC134:
	.string	"cannot write standard output"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB78:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	run_main
	movq	stdout(%rip), %rdi
	movl	%eax, %ebp
	call	ferror@PLT
	movq	stdout(%rip), %rdi
	movl	%eax, %ebx
	call	fflush@PLT
	testl	%ebx, %ebx
	jne	.L460
	cmpl	$-1, %eax
	je	.L460
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	%ebp, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L460:
	.cfi_restore_state
	leaq	.LC134(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE78:
	.size	main, .-main
	.local	g_libb_dir
	.comm	g_libb_dir,4096,32
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC24:
	.quad	.LC9
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC26:
	.long	1
	.long	1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC128:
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
