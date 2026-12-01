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
.LFB74:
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
.LFE74:
	.size	protect_input, .-protect_input
	.p2align 4
	.type	bcc_final_target, @function
bcc_final_target:
.LFB70:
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$4096, %rsp
	.cfi_def_cfa_offset 4152
	orq	$0, (%rsp)
	subq	$40, %rsp
	.cfi_def_cfa_offset 4192
	movq	%fs:40, %rax
	movq	%rax, 4120(%rsp)
	xorl	%eax, %eax
	call	strdup@PLT
	testq	%rax, %rax
	je	.L14
	movq	%rax, %r13
	leaq	16(%rsp), %rax
	movl	$40, 12(%rsp)
	movq	%rax, (%rsp)
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L33:
	testq	%rax, %rax
	je	.L20
	subq	%r13, %rax
	leaq	1(%rax), %rbx
.L16:
	leaq	0(%rbp,%rbx), %r14
	movq	%r13, %rdi
	leaq	1(%r14), %r15
	movq	%r15, %rsi
	call	realloc@PLT
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L32
	cmpq	%rbx, %r15
	movq	%r15, %rcx
	movq	(%rsp), %rsi
	leaq	(%rax,%rbx), %rdi
	cmovb	%rbx, %rcx
	movq	%rbp, %rdx
	movq	%r12, %r13
	subq	%rbx, %rcx
	call	__memcpy_chk@PLT
	subl	$1, 12(%rsp)
	movb	$0, (%r12,%r14)
	je	.L13
.L18:
	movq	(%rsp), %rsi
	movl	$4097, %edx
	movq	%r13, %rdi
	call	readlink@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	js	.L13
	cmpq	$4097, %rax
	je	.L13
	movl	$47, %esi
	movq	%r13, %rdi
	call	strrchr@PLT
	cmpb	$47, 16(%rsp)
	jne	.L33
.L20:
	xorl	%ebx, %ebx
	jmp	.L16
.L32:
	movq	%r13, %rdi
	call	free@PLT
.L14:
	xorl	%r13d, %r13d
	.p2align 4,,10
	.p2align 3
.L13:
	movq	4120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
	addq	$4136, %rsp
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
.L34:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE70:
	.size	bcc_final_target, .-bcc_final_target
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"gcc"
.LC2:
	.string	"-std=c99"
.LC3:
	.string	"-I%s"
.LC4:
	.string	"too many GCC arguments"
.LC5:
	.string	"out of memory"
.LC6:
	.string	"-O2"
.LC7:
	.string	"-Wall"
.LC8:
	.string	"-Wextra"
.LC9:
	.string	"-Werror"
.LC10:
	.string	"-g"
.LC11:
	.string	"-c"
.LC12:
	.string	"-o"
	.section	.rodata.str1.8
	.align 8
.LC13:
	.string	"-ffile-prefix-map=%s=bcc-unit-%zu.c"
	.section	.rodata.str1.1
.LC14:
	.string	"-ldl"
.LC15:
	.string	"-lm"
.LC16:
	.string	"Running:"
.LC17:
	.string	"\n"
.LC18:
	.string	" %s"
	.text
	.p2align 4
	.type	run_gcc_multi, @function
run_gcc_multi:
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
	subq	$120, %rsp
	.cfi_def_cfa_offset 4272
	movq	.LC19(%rip), %xmm1
	movq	4280(%rsp), %rax
	movl	4320(%rsp), %ebx
	movl	%ecx, 52(%rsp)
	movq	%rdi, %r14
	movl	%edx, %ebp
	movl	%r8d, %r13d
	movq	%rsi, 40(%rsp)
	movl	%r9d, 72(%rsp)
	movq	%rax, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 4200(%rsp)
	leaq	.LC2(%rip), %rax
	movq	$0, 32(%rsp)
	movq	%rax, %xmm2
	movl	%edx, %eax
	xorl	$1, %eax
	punpcklqdq	%xmm2, %xmm1
	movl	%eax, %ecx
	movaps	%xmm1, 16(%rsp)
	andl	$1, %ecx
	movb	%cl, 79(%rsp)
	testl	%eax, 4288(%rsp)
	jne	.L108
.L36:
	leaq	96(%rsp), %r12
	movl	$4099, %ecx
	xorl	%eax, %eax
	movl	$2, %edx
	movq	%r12, %rdi
	leaq	g_libb_dir(%rip), %r9
	movl	$4099, %esi
	leaq	.LC3(%rip), %r8
	call	__snprintf_chk@PLT
	movq	8(%rsp), %rax
	leal	1(%rbx), %edi
	movslq	%edi, %rdi
	movq	8(%rax), %rcx
	movabsq	$2305843009213693911, %rax
	cmpq	%rcx, %rax
	jb	.L37
	subq	%rcx, %rax
	xorl	%edx, %edx
	movq	8(%r14), %rsi
	divq	%rdi
	cmpq	%rsi, %rax
	jb	.L37
	imulq	%rsi, %rdi
	movq	%rsi, 64(%rsp)
	movq	%rcx, 56(%rsp)
	leaq	40(%rcx,%rdi), %rdi
	salq	$3, %rdi
	call	malloc@PLT
	movq	56(%rsp), %rcx
	movq	64(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r15
	je	.L109
	movdqa	16(%rsp), %xmm3
	movups	%xmm3, (%rax)
	testl	%ebp, %ebp
	je	.L110
	movl	$3, %eax
	movl	$16, %edx
	movl	$2, %edi
.L40:
	testl	%r13d, %r13d
	je	.L41
	leaq	.LC7(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L41:
	movl	72(%rsp), %r11d
	testl	%r11d, %r11d
	je	.L42
	leaq	.LC8(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L42:
	movl	4272(%rsp), %r10d
	testl	%r10d, %r10d
	je	.L43
	leaq	.LC9(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L43:
	movl	52(%rsp), %r9d
	testl	%r9d, %r9d
	je	.L44
	leaq	.LC10(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L44:
	movl	4288(%rsp), %r8d
	testl	%r8d, %r8d
	je	.L45
	movq	%r12, (%r15,%rdx)
	movq	%rax, %rdi
	leaq	0(,%rax,8), %rdx
	addq	$1, %rax
.L45:
	testl	%ebp, %ebp
	je	.L46
	leaq	.LC11(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L46:
	leaq	2(%rdi), %r13
	movq	40(%rsp), %rdi
	leaq	.LC12(%rip), %r10
	movq	%r10, (%r15,%rdx)
	movq	%rdi, (%r15,%rax,8)
	testq	%rsi, %rsi
	je	.L47
	movl	%ebp, 16(%rsp)
	xorl	%r12d, %r12d
	movl	%ebx, %ebp
	jmp	.L50
	.p2align 4,,10
	.p2align 3
.L112:
	addq	$1, %r13
	addq	$1, %r12
	cmpq	8(%r14), %r12
	jnb	.L111
.L50:
	movq	(%r14), %rax
	leaq	0(,%r13,8), %rbx
	movq	(%rax,%r12,8), %rsi
	movq	%rsi, (%r15,%r13,8)
	testl	%ebp, %ebp
	je	.L112
	movq	4328(%rsp), %rdx
	leaq	.LC13(%rip), %rdi
	xorl	%eax, %eax
	addq	$2, %r13
	addq	%r12, %rdx
	addq	$1, %r12
	call	fmt@PLT
	movq	%rax, 8(%r15,%rbx)
	cmpq	8(%r14), %r12
	jb	.L50
.L111:
	movq	8(%rsp), %rax
	movl	16(%rsp), %ebp
	movq	8(%rax), %rcx
.L47:
	movq	32(%rsp), %rax
	testq	%rax, %rax
	je	.L51
	cmpb	$0, 79(%rsp)
	je	.L51
	movq	%rax, (%r15,%r13,8)
	addq	$1, %r13
.L51:
	testq	%rcx, %rcx
	je	.L53
	movq	8(%rsp), %rax
	leaq	(%r15,%r13,8), %rsi
	movq	(%rax), %rdi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L52:
	movq	(%rdi,%rax,8), %rdx
	movq	%rdx, (%rsi,%rax,8)
	addq	$1, %rax
	cmpq	%rcx, %rax
	jne	.L52
	addq	%rax, %r13
.L53:
	testl	%ebp, %ebp
	jne	.L55
	leaq	.LC15(%rip), %rdx
	leaq	.LC14(%rip), %rbx
	movq	%rbx, %xmm0
	movq	%rdx, %xmm4
	leaq	(%r15,%r13,8), %rax
	addq	$2, %r13
	punpcklqdq	%xmm4, %xmm0
	movups	%xmm0, (%rax)
.L55:
	movl	4312(%rsp), %eax
	movq	$0, (%r15,%r13,8)
	testl	%eax, %eax
	jne	.L113
.L56:
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	js	.L107
	je	.L114
	movl	$0, 92(%rsp)
	leaq	92(%rsp), %rbp
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L115:
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L107
.L64:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L115
	movq	%r15, %rdi
	call	free@PLT
	movl	92(%rsp), %eax
	testb	$127, %al
	je	.L116
.L61:
	movl	$1, %eax
.L35:
	movq	4200(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L117
	addq	$4216, %rsp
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
.L110:
	.cfi_restore_state
	leaq	.LC6(%rip), %rax
	movl	$24, %edx
	movl	$3, %edi
	movq	%rax, 16(%r15)
	movl	$4, %eax
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L107:
	movq	%r15, %rdi
	call	free@PLT
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L113:
	movq	stderr(%rip), %rdi
	leaq	.LC16(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	8(%r15), %rbx
	leaq	.LC18(%rip), %rbp
	call	__fprintf_chk@PLT
	movq	(%r15), %rcx
	testq	%rcx, %rcx
	je	.L59
	.p2align 4,,10
	.p2align 3
.L58:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	xorl	%eax, %eax
	addq	$8, %rbx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	-8(%rbx), %rcx
	testq	%rcx, %rcx
	jne	.L58
.L59:
	movq	stderr(%rip), %rdi
	leaq	.LC17(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L108:
	movl	4304(%rsp), %ecx
	movl	4296(%rsp), %edx
	leaq	g_libb_dir(%rip), %rdi
	movl	4312(%rsp), %esi
	call	compile_libb@PLT
	movq	%rax, 32(%rsp)
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L116:
	movzbl	%ah, %eax
	jmp	.L35
.L37:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L109:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L114:
	leaq	.LC1(%rip), %rdi
	movq	%r15, %rsi
	call	execvp@PLT
	movl	$127, %edi
	call	_exit@PLT
.L117:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE81:
	.size	run_gcc_multi, .-run_gcc_multi
	.section	.rodata.str1.1
.LC20:
	.string	"/proc/self/exe"
.LC21:
	.string	"%s/lib"
	.text
	.p2align 4
	.type	init_libb_path, @function
init_libb_path:
.LFB76:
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
	leaq	.LC20(%rip), %rdi
	movq	%rbp, %rsi
	call	readlink@PLT
	testq	%rax, %rax
	jg	.L129
	testq	%rbx, %rbx
	je	.L121
	cmpb	$0, (%rbx)
	jne	.L130
.L121:
	movl	$1768697646, g_libb_dir(%rip)
	movw	$98, 4+g_libb_dir(%rip)
.L118:
	movq	8200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L131
	addq	$8216, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L129:
	.cfi_restore_state
	movb	$0, (%rsp,%rax)
	movq	%rbp, %rdi
.L128:
	call	dirname@PLT
	movl	$4096, %ecx
	movl	$2, %edx
	leaq	.LC21(%rip), %r8
	movq	%rax, %r9
	movl	$4096, %esi
	leaq	g_libb_dir(%rip), %rdi
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	jmp	.L118
.L130:
	leaq	4096(%rsp), %rdi
	movl	$4095, %edx
	movq	%rbx, %rsi
	call	strncpy@PLT
	movb	$0, 8191(%rsp)
	movq	%rax, %rdi
	jmp	.L128
.L131:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE76:
	.size	init_libb_path, .-init_libb_path
	.section	.rodata.str1.1
.LC22:
	.string	"Semantic analysis...\n"
.LC23:
	.string	"Code generation...\n"
.LC24:
	.string	"w"
.LC25:
	.string	"cannot open '%s': %s"
.LC26:
	.string	"/tmp/bcc_XXXXXX.c"
	.section	.rodata.str1.8
	.align 8
.LC27:
	.string	"cannot create temporary C file: %s"
	.align 8
.LC28:
	.string	"cannot open temporary C stream: %s"
	.section	.rodata.str1.1
.LC29:
	.string	"cannot write '%s'"
.LC30:
	.string	"r"
.LC31:
	.string	"cannot read '%s'"
	.text
	.p2align 4
	.type	emit_c_file.constprop.0, @function
emit_c_file.constprop.0:
.LFB88:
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
	jne	.L159
	testl	%r13d, %r13d
	jne	.L134
.L162:
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	testq	%r15, %r15
	je	.L136
.L163:
	movq	%r15, %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L139
	leaq	.LC24(%rip), %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L160
.L138:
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
	jne	.L147
	cmpl	$-1, %eax
	je	.L147
	testl	%r12d, %r12d
	jne	.L161
.L132:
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
.L159:
	.cfi_restore_state
	call	dump_ast_program@PLT
	testl	%r13d, %r13d
	je	.L162
.L134:
	movq	stderr(%rip), %rdi
	leaq	.LC22(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC23(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	testq	%r15, %r15
	jne	.L163
.L136:
	leaq	.LC26(%rip), %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L139
	movq	%rax, %rdi
	movl	$2, %esi
	call	mkstemps@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	js	.L164
	leaq	.LC24(%rip), %rsi
	movl	%eax, 12(%rsp)
	call	fdopen@PLT
	movl	12(%rsp), %edi
	testq	%rax, %rax
	movq	%rax, %r14
	jne	.L138
	movl	%edi, 8(%rsp)
	call	__errno_location@PLT
	movl	8(%rsp), %edi
	movl	(%rax), %ebx
	call	close@PLT
	movq	%r15, %rdi
	call	unlink@PLT
	movl	%ebx, %edi
	call	strerror@PLT
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L161:
	leaq	.LC30(%rip), %rsi
	movq	%r13, %rdi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	jne	.L144
	jmp	.L165
	.p2align 4,,10
	.p2align 3
.L145:
	movq	stdout(%rip), %rsi
	call	putc@PLT
.L144:
	movq	%rbx, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	cmpl	$-1, %eax
	jne	.L145
	movq	%rbx, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	jne	.L166
	movq	%rbx, %rdi
	call	fclose@PLT
	jmp	.L132
.L147:
	movq	%r13, %rsi
	leaq	.LC29(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L160:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r15, %rsi
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L139:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L165:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r13, %rsi
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L166:
	movq	%r13, %rsi
	leaq	.LC31(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L164:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC27(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE88:
	.size	emit_c_file.constprop.0, .-emit_c_file.constprop.0
	.section	.rodata.str1.1
.LC32:
	.string	"."
.LC33:
	.string	"/"
	.text
	.p2align 4
	.type	bcc_same_path, @function
bcc_same_path:
.LFB71:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	%rsi, %rbx
	subq	$320, %rsp
	.cfi_def_cfa_offset 368
	movq	%fs:40, %rax
	movq	%rax, 312(%rsp)
	xorl	%eax, %eax
	call	strcmp@PLT
	movl	%eax, %edx
	movl	$1, %eax
	testl	%edx, %edx
	jne	.L196
.L167:
	movq	312(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L197
	addq	$320, %rsp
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
	.p2align 4,,10
	.p2align 3
.L196:
	.cfi_restore_state
	leaq	16(%rsp), %r13
	movq	%rbp, %rdi
	leaq	160(%rsp), %r14
	movq	%r13, %rsi
	call	stat@PLT
	movq	%r14, %rsi
	movq	%rbx, %rdi
	movl	%eax, %r12d
	call	stat@PLT
	movl	%eax, %edx
	movl	%r12d, %eax
	orl	%edx, %eax
	je	.L198
	testl	%r12d, %r12d
	je	.L183
	testl	%edx, %edx
	je	.L183
	movq	%rbp, %rdi
	call	bcc_final_target
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	bcc_final_target
	movq	%rax, %rbx
	testq	%rbp, %rbp
	je	.L184
	testq	%rax, %rax
	je	.L184
	movq	%rax, %rsi
	movq	%rbp, %rdi
	call	strcmp@PLT
	movl	%eax, %edx
	movl	$1, %eax
	testl	%edx, %edx
	je	.L170
	movl	$47, %esi
	movq	%rbp, %rdi
	call	strrchr@PLT
	movl	$47, %esi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	strrchr@PLT
	testq	%rax, %rax
	je	.L171
	leaq	1(%rax), %rsi
	testq	%r12, %r12
	je	.L172
.L180:
	leaq	1(%r12), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L173
.L174:
	xorl	%eax, %eax
.L170:
	movq	%rbx, %rdi
	movl	%eax, 12(%rsp)
	call	free@PLT
	movq	%rbp, %rdi
	call	free@PLT
	movl	12(%rsp), %eax
	jmp	.L167
	.p2align 4,,10
	.p2align 3
.L183:
	xorl	%eax, %eax
	jmp	.L167
	.p2align 4,,10
	.p2align 3
.L198:
	movq	160(%rsp), %rcx
	cmpq	%rcx, 16(%rsp)
	jne	.L167
	movq	168(%rsp), %rax
	cmpq	%rax, 24(%rsp)
	sete	%al
	movzbl	%al, %eax
	jmp	.L167
	.p2align 4,,10
	.p2align 3
.L184:
	movl	$-1, %eax
	jmp	.L170
.L173:
	cmpq	%r12, %rbp
	je	.L199
	movb	$0, (%r12)
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	stat@PLT
	movb	$47, (%r12)
.L175:
	testl	%eax, %eax
	jne	.L174
	movl	$47, %esi
	movq	%rbx, %rdi
	call	strrchr@PLT
	movq	%rax, %r12
	testq	%rax, %rax
	je	.L200
	cmpq	%rax, %rbx
	je	.L201
	movb	$0, (%rax)
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	stat@PLT
	movb	$47, (%r12)
.L178:
	testl	%eax, %eax
	jne	.L174
	movq	160(%rsp), %rax
	cmpq	%rax, 16(%rsp)
	jne	.L174
	movq	168(%rsp), %rax
	cmpq	%rax, 24(%rsp)
	sete	%al
	movzbl	%al, %eax
	jmp	.L170
	.p2align 4,,10
	.p2align 3
.L171:
	movq	%rbx, %rsi
	testq	%r12, %r12
	jne	.L180
	xorl	%eax, %eax
	jmp	.L170
.L172:
	movq	%rbp, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L174
	movq	%r13, %rsi
	leaq	.LC32(%rip), %rdi
	call	stat@PLT
	jmp	.L175
.L199:
	movq	%r13, %rsi
	leaq	.LC33(%rip), %rdi
	call	stat@PLT
	jmp	.L175
.L201:
	movq	%r14, %rsi
	leaq	.LC33(%rip), %rdi
	call	stat@PLT
	jmp	.L178
.L200:
	movq	%r14, %rsi
	leaq	.LC32(%rip), %rdi
	call	stat@PLT
	jmp	.L178
.L197:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE71:
	.size	bcc_same_path, .-bcc_same_path
	.section	.rodata.str1.8
	.align 8
.LC34:
	.string	"out of memory comparing output paths"
	.align 8
.LC35:
	.string	"output '%s' conflicts with output '%s'"
	.text
	.p2align 4
	.type	protect_output, @function
protect_output:
.LFB75:
	.cfi_startproc
	cmpq	$0, 8(%rsi)
	je	.L209
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	xorl	%ebx, %ebx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	.p2align 4,,10
	.p2align 3
.L206:
	movq	0(%rbp), %rax
	movq	%r13, %rdi
	movq	(%rax,%rbx,8), %r12
	movq	%r12, %rsi
	call	bcc_same_path
	testl	%eax, %eax
	js	.L212
	jne	.L213
	addq	$1, %rbx
	cmpq	8(%rbp), %rbx
	jb	.L206
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L209:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	ret
.L213:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movq	%r12, %rdx
	movq	%r13, %rsi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L212:
	leaq	.LC34(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE75:
	.size	protect_output, .-protect_output
	.section	.rodata.str1.1
.LC36:
	.string	"rb"
.LC37:
	.string	"cannot read '%s': %s"
.LC38:
	.string	"input too large: '%s'"
.LC39:
	.string	"cannot close '%s': %s"
	.text
	.p2align 4
	.globl	read_file_all
	.type	read_file_all, @function
read_file_all:
.LFB77:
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
	leaq	.LC36(%rip), %rsi
	movq	%rdi, 8(%rsp)
	call	fopen@PLT
	testq	%rax, %rax
	je	.L233
	movl	$8192, %edi
	movq	%rax, %r12
	call	malloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L222
	movl	$8192, %ebx
	xorl	%r15d, %r15d
	movl	$8191, %r13d
	.p2align 4,,10
	.p2align 3
.L216:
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
	jb	.L234
	testq	%rbx, %rbx
	js	.L235
	addq	%rbx, %rbx
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	call	realloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L222
	leaq	-1(%rbx), %r13
	jmp	.L216
	.p2align 4,,10
	.p2align 3
.L234:
	movq	%r12, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	je	.L218
	call	__errno_location@PLT
	movl	(%rax), %edi
	cmpl	$4, %edi
	jne	.L236
	movq	%r12, %rdi
	call	clearerr@PLT
	jmp	.L216
.L218:
	movq	%r12, %rdi
	call	fclose@PLT
	testl	%eax, %eax
	jne	.L237
	movq	(%rsp), %rax
	movb	$0, 0(%rbp,%r15)
	testq	%rax, %rax
	je	.L214
	movq	%r15, (%rax)
.L214:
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
.L222:
	.cfi_restore_state
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L235:
	movq	8(%rsp), %rsi
	leaq	.LC38(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L236:
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC37(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L233:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L237:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC39(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE77:
	.size	read_file_all, .-read_file_all
	.section	.rodata.str1.1
.LC40:
	.string	"Reading %s...\n"
	.text
	.p2align 4
	.type	parse_input, @function
parse_input:
.LFB79:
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
	jne	.L247
.L239:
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
	movq	.LC41(%rip), %rax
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
	jne	.L248
	call	parse_program_ast@PLT
	movq	%rax, %rbx
.L241:
	movq	%r12, %rdi
	call	tok_free@PLT
	movq	%rbp, %rdi
	call	free@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L249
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
.L247:
	.cfi_restore_state
	movq	%rdi, %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC40(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L239
	.p2align 4,,10
	.p2align 3
.L248:
	call	dump_token_stream@PLT
	xorl	%ebx, %ebx
	jmp	.L241
.L249:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE79:
	.size	parse_input, .-parse_input
	.section	.rodata.str1.1
.LC42:
	.string	"a.out"
.LC43:
	.string	"--asm"
.LC44:
	.string	"--keep-c"
.LC45:
	.string	"--emit-c"
.LC46:
	.string	"-Wno-all"
.LC47:
	.string	"-Wno-extra"
.LC48:
	.string	"--byteptr"
.LC49:
	.string	"--wordptr"
.LC50:
	.string	"--word="
.LC51:
	.string	"16"
.LC52:
	.string	"32"
.LC53:
	.string	"host"
	.section	.rodata.str1.8
	.align 8
.LC54:
	.string	"--word must be 16, 32, or host"
	.section	.rodata.str1.1
.LC55:
	.string	"--strict"
.LC56:
	.string	"--pedantic"
.LC57:
	.string	"--dump-tokens"
.LC58:
	.string	"--dump-ast"
.LC59:
	.string	"--dump-c"
.LC60:
	.string	"--no-line"
.LC61:
	.string	"--verbose-errors"
.LC62:
	.string	"-v"
.LC63:
	.string	"--inline-runtime"
.LC64:
	.string	"missing value after -o"
.LC65:
	.string	"-l"
.LC66:
	.string	"missing value after -l"
.LC67:
	.string	"ncurses"
.LC68:
	.string	"ncursesw"
.LC69:
	.string	"curses"
.LC70:
	.string	"panel"
.LC71:
	.string	"panelw"
.LC72:
	.string	"-l%s"
.LC73:
	.string	"-X"
.LC74:
	.string	"missing value after -X"
.LC75:
	.string	"unknown option: %s"
.LC76:
	.string	"usage:\n"
	.section	.rodata.str1.8
	.align 8
.LC77:
	.string	"  %s [options] input.b ... [-o out]\n"
	.section	.rodata.str1.1
.LC78:
	.string	"Multi-file compilation:\n"
	.section	.rodata.str1.8
	.align 8
.LC79:
	.string	"  %s a.b b.b c.b -o prog    compile and link multiple .b files\n"
	.section	.rodata.str1.1
.LC80:
	.string	"options:\n"
	.section	.rodata.str1.8
	.align 8
.LC81:
	.string	"  -S          emit C code to stdout (single file only)\n"
	.align 8
.LC82:
	.string	"  --asm       emit assembly code to stdout (single file only)\n"
	.align 8
.LC83:
	.string	"  -c          compile to object file(s), don't link\n"
	.align 8
.LC84:
	.string	"  -E          emit C code to file (single file only)\n"
	.align 8
.LC85:
	.string	"  --keep-c    keep generated C files\n"
	.align 8
.LC86:
	.string	"  --emit-c    use a.b -> a.b.c naming for C files (implies --keep-c)\n"
	.align 8
.LC87:
	.string	"  -g          include debug information\n"
	.align 8
.LC88:
	.string	"  -l LIB      pass library to linker (can be repeated)\n"
	.align 8
.LC89:
	.string	"  -X FLAG     pass FLAG directly to gcc (can be repeated)\n"
	.align 8
.LC90:
	.string	"  -Wall       enable all warnings (default)\n"
	.align 8
.LC91:
	.string	"  -Wno-all    disable all warnings\n"
	.align 8
.LC92:
	.string	"  -Wextra     enable extra warnings (default)\n"
	.align 8
.LC93:
	.string	"  -Wno-extra  disable extra warnings\n"
	.align 8
.LC94:
	.string	"  -Werror     treat warnings as errors\n"
	.align 8
.LC95:
	.string	"  --byteptr   use byte-addressed pointers\n"
	.align 8
.LC96:
	.string	"  --wordptr   use word-addressed pointers (strict/16-bit default)\n"
	.align 8
.LC97:
	.string	"  --word=N    word size: 16, 32, or host (default: host)\n"
	.align 8
.LC98:
	.string	"              16-bit mode uses translated B addresses and packed words\n"
	.align 8
.LC99:
	.string	"  -v          verbose compilation output\n"
	.align 8
.LC100:
	.string	"  --inline-runtime  embed runtime in each C file (old behavior)\n"
	.section	.rodata.str1.1
.LC101:
	.string	"Strictness:\n"
	.section	.rodata.str1.8
	.align 8
.LC102:
	.string	"  --strict        select the Thompson PDP-11 B72 dialect checks\n"
	.align 8
.LC103:
	.string	"  --pedantic      error on any non-standard syntax (use with --strict)\n"
	.align 8
.LC104:
	.string	"Extensions disabled by --strict:\n"
	.align 8
.LC105:
	.string	"  - Hex literals (0x...)       use octal instead\n"
	.align 8
.LC106:
	.string	"  - Line comments (//)         use /* */ instead\n"
	.align 8
.LC107:
	.string	"  - Backslash escapes (\\n)     use *n instead\n"
	.align 8
.LC108:
	.string	"  - C-style compound (+=)      use =+ instead\n"
	.align 8
.LC109:
	.string	"  - Bracketed auto vectors      use auto v 3; instead\n"
	.align 8
.LC110:
	.string	"  - break/continue/default      ordinary identifiers in B72\n"
	.align 8
.LC111:
	.string	"  - Logical OR (||)            use | or ?: instead\n"
	.align 8
.LC112:
	.string	"  - Long char constants        use one or two chars\n"
	.align 8
.LC113:
	.string	"  --dump-tokens  show tokenized input\n"
	.align 8
.LC114:
	.string	"  --dump-ast     show parsed AST\n"
	.align 8
.LC115:
	.string	"  --dump-c       emit generated C even when compiling\n"
	.align 8
.LC116:
	.string	"  --no-line      disable #line directives\n"
	.align 8
.LC117:
	.string	"  --verbose-errors use verbose error messages instead of 2-letter codes\n"
	.align 8
.LC118:
	.string	"-c with -o requires exactly one input"
	.align 8
.LC119:
	.string	"inputs produce the same object path '%s'; compile them separately with -o"
	.align 8
.LC120:
	.string	"-S, --asm and -E only work with a single input file"
	.section	.rodata.str1.1
.LC121:
	.string	"%s.c"
	.section	.rodata.str1.8
	.align 8
.LC122:
	.string	"conflicting external definition '%s'"
	.align 8
.LC123:
	.string	"duplicate external function '%s'"
	.align 8
.LC124:
	.string	"duplicate external variable '%s'"
	.section	.rodata.str1.1
.LC125:
	.string	"-S"
.LC126:
	.string	"-"
.LC127:
	.string	"Generated C: %s\n"
.LC128:
	.string	"Compiled %s -> %s\n"
.LC129:
	.string	"Linking %zu file(s)...\n"
.LC131:
	.string	"gcc failed (exit %d)\n"
.LC132:
	.string	"Generated C files:\n"
.LC133:
	.string	"  %s\n"
.LC134:
	.string	"Kept: %s\n"
.LC135:
	.string	"cannot write standard output"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB84:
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
	subq	$344, %rsp
	.cfi_def_cfa_offset 400
	movq	(%rsi), %rdi
	movq	%fs:40, %rax
	movq	%rax, 328(%rsp)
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
	movq	$0, 40(%rsp)
	movl	$1, 60(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 84(%rsp)
	movl	$0, 80(%rsp)
	movl	$0, 64(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 144(%rsp)
	movups	%xmm0, g_known_functions(%rip)
	movups	%xmm0, g_known_variables(%rip)
	cmpl	$1, %r12d
	jle	.L361
	xorl	%r8d, %r8d
	movl	$1, 56(%rsp)
	movl	$1, %r15d
	movl	$0, 100(%rsp)
	movl	$1, 96(%rsp)
	movl	$1, 92(%rsp)
	movl	$0, 88(%rsp)
	movl	$0, 72(%rsp)
	movl	$0, 76(%rsp)
	movl	$0, 36(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movl	%r8d, 8(%rsp)
	movl	%esi, 48(%rsp)
	jmp	.L271
	.p2align 4,,10
	.p2align 3
.L502:
	cmpb	$83, 1(%r14)
	jne	.L394
	cmpb	$0, 2(%r14)
	jne	.L394
	movl	$1, 16(%rsp)
.L253:
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L501
.L271:
	movslq	%r15d, %rax
	movq	0(%rbp,%rax,8), %r14
	leaq	0(,%rax,8), %rbx
	movzbl	(%r14), %r13d
	cmpl	$45, %r13d
	je	.L502
.L394:
	leaq	.LC43(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L363
	cmpl	$45, %r13d
	je	.L503
.L396:
	leaq	.LC44(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L500
	leaq	.LC45(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L367
	cmpl	$45, %r13d
	je	.L504
.L397:
	leaq	.LC7(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L369
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L370
	leaq	.LC8(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L371
	leaq	.LC47(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L372
	leaq	.LC9(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L373
	leaq	.LC48(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L374
	leaq	.LC49(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L375
	movl	$7, %edx
	leaq	.LC50(%rip), %rsi
	movq	%r14, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L257
	addq	$7, %r14
	leaq	.LC51(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L376
	leaq	.LC52(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L377
	leaq	.LC53(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	movl	%eax, 24(%rsp)
	testl	%eax, %eax
	je	.L253
	leaq	.LC54(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L363:
	addl	$1, %r15d
	movl	$1, 20(%rsp)
	cmpl	%r15d, %r12d
	jg	.L271
.L501:
	movl	8(%rsp), %r8d
	movl	48(%rsp), %esi
	testl	%r8d, %r8d
	je	.L251
.L272:
	movl	%esi, g_verbose_errors(%rip)
	movq	152(%rsp), %rsi
	movl	$1, g_no_line(%rip)
	testq	%rsi, %rsi
	je	.L505
	movl	20(%rsp), %eax
	movl	16(%rsp), %r15d
	orl	%eax, %r15d
	movl	36(%rsp), %eax
	orl	%r15d, %eax
	jne	.L277
	movl	84(%rsp), %eax
	movl	80(%rsp), %ecx
	xorl	$1, %eax
	andl	%ecx, %eax
	movl	64(%rsp), %ecx
	orl	%ecx, %eax
	jne	.L506
	leaq	176(%rsp), %rdx
	movl	$6, %ecx
	cmpl	$0, 28(%rsp)
	movq	%rdx, %rdi
	rep stosl
	je	.L288
.L283:
	subq	$1, %rsi
	je	.L392
	cmpq	$0, 40(%rsp)
	jne	.L285
.L392:
	leaq	144(%rsp), %rax
	movl	%r15d, 48(%rsp)
	xorl	%r12d, %r12d
	movq	%rdx, %r14
	movq	%rax, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L287:
	movq	40(%rsp), %rdi
	testq	%rdi, %rdi
	je	.L289
	call	sdup@PLT
	movq	%rax, %rbx
.L290:
	movq	184(%rsp), %r13
	testq	%r13, %r13
	je	.L294
	movq	176(%rsp), %r15
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L296:
	movq	(%r15,%rbp,8), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L507
	addq	$1, %rbp
	cmpq	%r13, %rbp
	jne	.L296
.L294:
	movq	8(%rsp), %rsi
	movq	%rbx, %rdi
	addq	$1, %r12
	call	protect_input
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	protect_output
	movq	%rbx, %rsi
	movq	%r14, %rdi
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jb	.L287
	movl	48(%rsp), %r15d
.L288:
	movl	$1, %ebx
.L284:
	cmpq	$0, 40(%rsp)
	je	.L508
.L297:
	testl	%r15d, %r15d
	je	.L298
	cmpq	$1, 152(%rsp)
	ja	.L299
.L300:
	leaq	208(%rsp), %rbp
	xorl	%eax, %eax
	movl	$6, %ecx
	movq	%rbp, %rdi
	rep stosl
	movl	72(%rsp), %eax
	andl	%eax, %ebx
	movl	36(%rsp), %eax
	xorl	$1, %eax
	testb	%al, %bl
	jne	.L509
.L302:
	leaq	240(%rsp), %rdx
	xorl	%eax, %eax
	movl	$6, %ecx
	xorl	%r12d, %r12d
	movq	%rdx, %rdi
	leaq	g_known_variables(%rip), %rbp
	cmpq	$0, 152(%rsp)
	rep stosl
	je	.L310
	movq	%rdx, 48(%rsp)
	jmp	.L306
	.p2align 4,,10
	.p2align 3
.L311:
	movq	48(%rsp), %rdi
	movq	%r15, %rsi
	addq	$1, %r12
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jnb	.L310
.L306:
	movq	144(%rsp), %rax
	movl	32(%rsp), %ecx
	xorl	%edx, %edx
	movl	24(%rsp), %esi
	movq	(%rax,%r12,8), %rdi
	call	parse_input
	cmpq	$1, 152(%rsp)
	movq	%rax, %r15
	jbe	.L311
	cmpq	$0, 8(%rax)
	je	.L311
	xorl	%edx, %edx
	movq	%r12, 64(%rsp)
	movq	%rax, %r14
	movq	%rdx, %r12
	jmp	.L326
	.p2align 4,,10
	.p2align 3
.L312:
	cmpl	$2, %eax
	je	.L510
.L319:
	addq	$1, %r12
	cmpq	8(%r14), %r12
	jnb	.L511
.L326:
	movq	(%r14), %rax
	movq	(%rax,%r12,8), %rdx
	movl	(%rdx), %eax
	cmpl	$1, %eax
	jne	.L312
	movq	8(%rdx), %rax
	movq	8+g_known_variables(%rip), %rcx
	movq	0(%rbp), %r15
	movq	(%rax), %rbx
	testq	%rcx, %rcx
	je	.L313
	movq	%r12, 8(%rsp)
	xorl	%r13d, %r13d
	movq	%r15, %r12
	movq	%rcx, %r15
	jmp	.L315
	.p2align 4,,10
	.p2align 3
.L513:
	addq	$1, %r13
	cmpq	%r13, %r15
	je	.L512
.L315:
	movq	(%r12,%r13,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L513
	movq	%rbx, %rsi
	leaq	.LC122(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L503:
	cmpb	$99, 1(%r14)
	je	.L514
.L395:
	cmpl	$45, %r13d
	jne	.L396
	cmpb	$69, 1(%r14)
	jne	.L396
	cmpb	$0, 2(%r14)
	jne	.L396
	movl	$1, 36(%rsp)
	jmp	.L253
	.p2align 4,,10
	.p2align 3
.L514:
	cmpb	$0, 2(%r14)
	jne	.L395
	movl	$1, 28(%rsp)
	jmp	.L253
.L367:
	movl	$1, 72(%rsp)
.L500:
	movl	$1, 76(%rsp)
	jmp	.L253
.L361:
	xorl	%ebx, %ebx
	xorl	%r11d, %r11d
	movl	$1, 56(%rsp)
	movl	%r11d, 100(%rsp)
	movl	$1, 96(%rsp)
	movl	$1, 92(%rsp)
	movl	%ebx, 88(%rsp)
	movl	%ebx, 72(%rsp)
	movl	%ebx, 76(%rsp)
	movl	%ebx, 36(%rsp)
	movl	%ebx, 28(%rsp)
	movl	%ebx, 20(%rsp)
	movl	%ebx, 16(%rsp)
.L251:
	cmpl	$0, g_strict(%rip)
	jne	.L391
	cmpl	$16, 24(%rsp)
	jne	.L272
.L391:
	xorl	%r10d, %r10d
	movl	%r10d, 56(%rsp)
	jmp	.L272
.L277:
	leaq	176(%rsp), %rdx
	movl	$6, %ecx
	xorl	%eax, %eax
	movl	%r15d, %ebx
	movq	%rdx, %rdi
	xorl	$1, %ebx
	rep stosl
	testl	%ebx, 28(%rsp)
	je	.L284
	cmpl	$0, 36(%rsp)
	jne	.L288
	jmp	.L283
.L504:
	cmpb	$103, 1(%r14)
	jne	.L397
	cmpb	$0, 2(%r14)
	jne	.L397
	movl	$1, 88(%rsp)
	jmp	.L253
	.p2align 4,,10
	.p2align 3
.L512:
	movq	8(%rsp), %r12
.L313:
	movq	8+g_known_functions(%rip), %rcx
	movq	g_known_functions(%rip), %r15
	testq	%rcx, %rcx
	je	.L316
	movq	%r12, 8(%rsp)
	xorl	%r13d, %r13d
	movq	%r15, %r12
	movq	%rcx, %r15
	jmp	.L318
	.p2align 4,,10
	.p2align 3
.L516:
	addq	$1, %r13
	cmpq	%r13, %r15
	je	.L515
.L318:
	movq	(%r12,%r13,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L516
	movq	%rbx, %rsi
	leaq	.LC123(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L515:
	movq	8(%rsp), %r12
.L316:
	movq	%rbx, %rdi
	addq	$1, %r12
	call	sdup@PLT
	leaq	g_known_functions(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	cmpq	8(%r14), %r12
	jb	.L326
.L511:
	movq	64(%rsp), %r12
	movq	%r14, %r15
	jmp	.L311
	.p2align 4,,10
	.p2align 3
.L510:
	movq	8(%rdx), %rax
	movq	8+g_known_functions(%rip), %rdx
	movq	g_known_functions(%rip), %r15
	movq	16(%rax), %r13
	testq	%rdx, %rdx
	je	.L320
	xorl	%ebx, %ebx
	jmp	.L322
	.p2align 4,,10
	.p2align 3
.L517:
	movq	8(%rsp), %rdx
	addq	$1, %rbx
	cmpq	%rbx, %rdx
	je	.L320
.L322:
	movq	(%r15,%rbx,8), %rdi
	movq	%r13, %rsi
	movq	%rdx, 8(%rsp)
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L517
	movq	%r13, %rsi
	leaq	.LC122(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L320:
	movq	8+g_known_variables(%rip), %rdx
	movq	0(%rbp), %r15
	testq	%rdx, %rdx
	je	.L323
	xorl	%ebx, %ebx
	jmp	.L325
	.p2align 4,,10
	.p2align 3
.L518:
	movq	8(%rsp), %rdx
	addq	$1, %rbx
	cmpq	%rbx, %rdx
	je	.L323
.L325:
	movq	(%r15,%rbx,8), %rdi
	movq	%r13, %rsi
	movq	%rdx, 8(%rsp)
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L518
	movq	%r13, %rsi
	leaq	.LC124(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L323:
	movq	%r13, %rdi
	call	sdup@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L319
.L310:
	cmpl	$0, 20(%rsp)
	jne	.L519
	movl	36(%rsp), %eax
	movl	16(%rsp), %ebx
	orl	%ebx, %eax
	je	.L329
	movq	144(%rsp), %rax
	movq	(%rax), %r12
	movq	240(%rsp), %rax
	movq	(%rax), %rbp
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	sem_check_program@PLT
	testl	%ebx, %ebx
	je	.L520
	movq	stdout(%rip), %rdi
	testq	%rdi, %rdi
	je	.L332
	movl	24(%rsp), %r9d
	movl	56(%rsp), %ecx
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movl	$1, %r8d
	call	emit_program_c@PLT
.L348:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebp, %ebp
	call	arena_free@PLT
	xorl	%edx, %edx
	movq	%rdx, g_compilation_arena(%rip)
.L276:
	movq	stdout(%rip), %rdi
	call	ferror@PLT
	movq	stdout(%rip), %rdi
	movl	%eax, %ebx
	call	fflush@PLT
	testl	%ebx, %ebx
	jne	.L393
	cmpl	$-1, %eax
	je	.L393
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L521
	addq	$344, %rsp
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
.L298:
	.cfi_restore_state
	movl	28(%rsp), %eax
	xorl	$1, %eax
	orl	36(%rsp), %eax
	je	.L300
	movq	40(%rsp), %rdi
	leaq	144(%rsp), %r14
	movq	%r14, %rsi
	call	protect_input
	cmpl	$0, 36(%rsp)
	je	.L300
	cmpq	$1, 152(%rsp)
	ja	.L299
	leaq	208(%rsp), %rdi
	movl	$6, %ecx
	movl	%r15d, %eax
	rep stosl
	jmp	.L302
.L329:
	movl	20(%rsp), %eax
	leaq	272(%rsp), %rbp
	movl	$6, %ecx
	xorl	%r13d, %r13d
	movq	%rbp, %rdi
	leaq	.LC128(%rip), %r12
	cmpq	$0, 152(%rsp)
	rep stosl
	je	.L339
	movl	32(%rsp), %r14d
	xchgq	%r13, %rbp
	jmp	.L334
.L338:
	addq	$1, %rbp
	cmpq	152(%rsp), %rbp
	jnb	.L522
.L334:
	movq	144(%rsp), %rax
	movl	72(%rsp), %ecx
	leaq	0(,%rbp,8), %rdx
	movq	(%rax,%rbp,8), %rbx
	xorl	%eax, %eax
	testl	%ecx, %ecx
	je	.L337
	movq	208(%rsp), %rax
	movq	(%rax,%rbp,8), %rax
.L337:
	movq	240(%rsp), %rcx
	subq	$8, %rsp
	.cfi_def_cfa_offset 408
	movq	%rbx, %rsi
	movq	(%rcx,%rdx), %rdi
	movl	68(%rsp), %ecx
	pushq	%rcx
	.cfi_def_cfa_offset 416
	movl	40(%rsp), %ecx
	pushq	%rcx
	.cfi_def_cfa_offset 424
	movl	%r14d, %ecx
	pushq	%rax
	.cfi_def_cfa_offset 432
	movl	116(%rsp), %r9d
	movl	112(%rsp), %r8d
	movl	88(%rsp), %edx
	call	emit_c_file.constprop.0
	addq	$32, %rsp
	.cfi_def_cfa_offset 400
	movq	%r13, %rdi
	movq	%rax, %rsi
	movq	%rax, %r15
	call	vec_push@PLT
	testl	%r14d, %r14d
	je	.L338
	movq	stderr(%rip), %rdi
	movq	%r15, %r8
	movq	%rbx, %rcx
	movq	%r12, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	addq	$1, %rbp
	call	__fprintf_chk@PLT
	cmpq	152(%rsp), %rbp
	jb	.L334
.L522:
	movq	%r13, %rbp
.L339:
	cmpl	$0, 32(%rsp)
	jne	.L523
.L336:
	cmpl	$0, 28(%rsp)
	je	.L524
	cmpq	$0, 280(%rsp)
	je	.L348
	movl	72(%rsp), %ebp
	xorl	%r12d, %r12d
	leaq	112(%rsp), %rbx
	movl	32(%rsp), %r13d
	movl	24(%rsp), %r14d
	leaq	304(%rsp), %r15
	xchgq	%r12, %rbx
	xorl	$1, %ebp
	jmp	.L343
.L525:
	addq	$1, %rbx
	cmpq	280(%rsp), %rbx
	jnb	.L344
.L343:
	movq	272(%rsp), %rax
	movdqa	.LC130(%rip), %xmm1
	movl	$1, %edx
	movq	%r15, %rdi
	leaq	(%rax,%rbx,8), %rax
	movups	%xmm1, 312(%rsp)
	movq	%rax, 304(%rsp)
	movq	176(%rsp), %rax
	movq	(%rax,%rbx,8), %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 408
	pushq	%rbp
	.cfi_def_cfa_offset 416
	pushq	%r13
	.cfi_def_cfa_offset 424
	pushq	%r14
	.cfi_def_cfa_offset 432
	movl	88(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 440
	movl	100(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 448
	pushq	%r12
	.cfi_def_cfa_offset 456
	movl	156(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 464
	movl	160(%rsp), %r9d
	movl	156(%rsp), %r8d
	movl	152(%rsp), %ecx
	call	run_gcc_multi
	addq	$64, %rsp
	.cfi_def_cfa_offset 400
	testl	%eax, %eax
	je	.L525
.L345:
	movq	stderr(%rip), %rdi
	movl	%eax, %ecx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC131(%rip), %rdx
	call	__fprintf_chk@PLT
	cmpl	$0, 76(%rsp)
	je	.L349
.L352:
	movq	g_compilation_arena(%rip), %rdi
	movl	$1, %ebp
	call	arena_free@PLT
	xorl	%eax, %eax
	movq	%rax, g_compilation_arena(%rip)
	jmp	.L276
.L506:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebx, %ebx
	call	arena_mark@PLT
	cmpq	$0, 152(%rsp)
	movq	%rax, %rbp
	movq	%rdx, %r12
	je	.L348
	movl	64(%rsp), %r13d
	movl	32(%rsp), %r14d
	movl	24(%rsp), %r15d
.L279:
	movq	144(%rsp), %rax
	movl	%r14d, %ecx
	movl	%r13d, %edx
	movl	%r15d, %esi
	movq	(%rax,%rbx,8), %rdi
	call	parse_input
	testq	%rax, %rax
	je	.L281
	movq	%rax, %rdi
	call	dump_ast_program@PLT
.L281:
	movq	g_compilation_arena(%rip), %rdi
	movq	%r12, %rdx
	movq	%rbp, %rsi
	addq	$1, %rbx
	call	arena_rewind@PLT
	cmpq	152(%rsp), %rbx
	jb	.L279
	jmp	.L348
.L369:
	movl	$1, 92(%rsp)
	jmp	.L253
.L523:
	movq	280(%rsp), %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC129(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L336
.L524:
	pushq	$0
	.cfi_def_cfa_offset 408
	movl	80(%rsp), %eax
	xorl	%edx, %edx
	movq	%rbp, %rdi
	xorl	$1, %eax
	pushq	%rax
	.cfi_def_cfa_offset 416
	movl	48(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 424
	movl	48(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 432
	movl	88(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 440
	movl	100(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 448
	leaq	160(%rsp), %rax
	pushq	%rax
	.cfi_def_cfa_offset 456
	movl	156(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 464
	movl	160(%rsp), %r9d
	movl	156(%rsp), %r8d
	movl	152(%rsp), %ecx
	movq	104(%rsp), %rsi
	call	run_gcc_multi
	addq	$64, %rsp
	.cfi_def_cfa_offset 400
	testl	%eax, %eax
	jne	.L345
.L344:
	xorl	%ebx, %ebx
	leaq	.LC134(%rip), %r12
	cmpq	$0, 280(%rsp)
	je	.L348
	movl	76(%rsp), %r13d
	movl	32(%rsp), %r14d
	jmp	.L347
.L353:
	testl	%r14d, %r14d
	jne	.L526
.L354:
	movq	%rbp, %rdi
	addq	$1, %rbx
	call	free@PLT
	cmpq	280(%rsp), %rbx
	jnb	.L348
.L347:
	movq	272(%rsp), %rax
	movq	(%rax,%rbx,8), %rbp
	testl	%r13d, %r13d
	jne	.L353
	movq	%rbp, %rdi
	call	unlink@PLT
	jmp	.L354
.L520:
	movq	40(%rsp), %rdi
	leaq	.LC24(%rip), %rsi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L332
	movl	24(%rsp), %r9d
	movl	56(%rsp), %ecx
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
	je	.L357
	testl	%ebp, %ebp
	je	.L348
.L357:
	movq	40(%rsp), %rsi
	leaq	.LC29(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L289:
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
	je	.L292
	cmpq	%rax, %r13
	je	.L292
	subq	%r13, %rbp
.L293:
	leaq	3(%rbp), %rdi
	call	xmalloc@PLT
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	memcpy@PLT
	addq	%rbx, %rbp
	movl	$28462, %r8d
	movw	%r8w, 0(%rbp)
	movb	$0, 2(%rbp)
	jmp	.L290
.L292:
	movq	%r13, %rdi
	call	strlen@PLT
	movq	%rax, %rbp
	jmp	.L293
.L526:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rcx
	movq	%r12, %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L354
.L508:
	leaq	.LC42(%rip), %rax
	movq	%rax, 40(%rsp)
	jmp	.L297
.L509:
	movdqa	176(%rsp), %xmm2
	movq	192(%rsp), %rax
	cmpl	$0, 28(%rsp)
	movq	%rax, 320(%rsp)
	movaps	%xmm2, 304(%rsp)
	je	.L527
.L303:
	cmpq	$0, 152(%rsp)
	je	.L302
	xorl	%r12d, %r12d
	leaq	144(%rsp), %r14
	leaq	304(%rsp), %r15
	leaq	.LC121(%rip), %r13
.L304:
	movq	144(%rsp), %rax
	movq	%r13, %rdi
	movq	(%rax,%r12,8), %rsi
	xorl	%eax, %eax
	addq	$1, %r12
	call	fmt@PLT
	movq	%r14, %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	protect_input
	movq	%r15, %rsi
	movq	%rbx, %rdi
	call	protect_output
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	protect_output
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jb	.L304
	jmp	.L302
.L519:
	pushq	%rdi
	.cfi_def_cfa_offset 408
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	pushq	$0
	.cfi_def_cfa_offset 416
	movl	40(%rsp), %r15d
	pushq	%r15
	.cfi_def_cfa_offset 424
	pushq	$0
	.cfi_def_cfa_offset 432
	movq	176(%rsp), %rax
	movl	64(%rsp), %r14d
	movl	88(%rsp), %r13d
	movq	(%rax), %rsi
	movq	272(%rsp), %rax
	movl	%r13d, %edx
	movl	%r14d, %ecx
	movq	(%rax), %rdi
	call	emit_c_file.constprop.0
	leaq	336(%rsp), %rdi
	movl	$6, %ecx
	addq	$32, %rsp
	.cfi_def_cfa_offset 400
	movq	%rax, %rbx
	xorl	%eax, %eax
	leaq	304(%rsp), %rbp
	rep stosl
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	leaq	112(%rsp), %r12
	call	vec_push@PLT
	leaq	.LC125(%rip), %rdi
	call	sdup@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	pushq	$0
	.cfi_def_cfa_offset 408
	xorl	%edx, %edx
	movq	%rbp, %rdi
	pushq	$1
	.cfi_def_cfa_offset 416
	leaq	.LC126(%rip), %rsi
	pushq	%r14
	.cfi_def_cfa_offset 424
	pushq	%r15
	.cfi_def_cfa_offset 432
	pushq	%r13
	.cfi_def_cfa_offset 440
	pushq	$0
	.cfi_def_cfa_offset 448
	pushq	%r12
	.cfi_def_cfa_offset 456
	movl	156(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 464
	movl	160(%rsp), %r9d
	movl	156(%rsp), %r8d
	movl	152(%rsp), %ecx
	call	run_gcc_multi
	addq	$64, %rsp
	.cfi_def_cfa_offset 400
	movl	%eax, %ebp
	movl	76(%rsp), %eax
	orl	%ebp, %eax
	je	.L327
	movq	stderr(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC127(%rip), %rdx
	call	__fprintf_chk@PLT
.L328:
	movq	%rbx, %rdi
	call	free@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%esi, %esi
	movq	%rsi, g_compilation_arena(%rip)
	jmp	.L276
.L505:
	movq	stderr(%rip), %rdi
	leaq	.LC76(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC17(%rip), %rbx
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC77(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC78(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC79(%rip), %rdx
	movl	$2, %ebp
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	xorl	%eax, %eax
	leaq	.LC90(%rip), %rdx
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
	movq	stderr(%rip), %rdi
	leaq	.LC100(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC104(%rip), %rdx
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
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC113(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC114(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC115(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC116(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC117(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%r9d, %r9d
	movq	%r9, g_compilation_arena(%rip)
	jmp	.L276
.L370:
	xorl	%eax, %eax
	movl	%eax, 92(%rsp)
	jmp	.L253
.L327:
	movq	%rbx, %rdi
	call	unlink@PLT
	jmp	.L328
.L527:
	leaq	304(%rsp), %r15
	movq	40(%rsp), %rsi
	movq	%r15, %rdi
	call	vec_push@PLT
	jmp	.L303
.L371:
	movl	$1, 96(%rsp)
	jmp	.L253
.L349:
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	leaq	.LC132(%rip), %rdx
	leaq	.LC133(%rip), %rbp
	call	__fprintf_chk@PLT
	jmp	.L350
.L351:
	movq	272(%rsp), %rax
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	movl	$2, %esi
	movq	(%rax,%rbx,8), %rcx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__fprintf_chk@PLT
.L350:
	cmpq	280(%rsp), %rbx
	jb	.L351
	jmp	.L352
.L507:
	movq	%rbx, %rsi
	leaq	.LC119(%rip), %rdi
	call	dief@PLT
.L373:
	movl	$1, 100(%rsp)
	jmp	.L253
.L372:
	xorl	%eax, %eax
	movl	%eax, 96(%rsp)
	jmp	.L253
.L521:
	call	__stack_chk_fail@PLT
.L299:
	leaq	.LC120(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L393:
	leaq	.LC135(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L332:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	40(%rsp), %rsi
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L375:
	xorl	%r14d, %r14d
	movl	$1, 8(%rsp)
	movl	%r14d, 56(%rsp)
	jmp	.L253
.L374:
	movl	$1, 8(%rsp)
	movl	$1, 56(%rsp)
	jmp	.L253
.L285:
	leaq	.LC118(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L377:
	movl	$32, 24(%rsp)
	jmp	.L253
.L376:
	movl	$16, 24(%rsp)
	jmp	.L253
.L257:
	leaq	.LC55(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L258
	movl	$1, g_strict(%rip)
	xorl	%eax, %eax
	movl	%eax, g_extensions(%rip)
	jmp	.L253
.L258:
	leaq	.LC56(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L260
	movl	$1, g_pedantic(%rip)
	jmp	.L253
.L260:
	leaq	.LC57(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L378
	leaq	.LC58(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L379
	leaq	.LC59(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L380
	leaq	.LC60(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L253
	leaq	.LC61(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L381
	leaq	.LC62(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L382
	leaq	.LC63(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L383
	leaq	.LC12(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L261
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L528
	movq	8(%rbp,%rbx), %rax
	movq	%rax, 40(%rsp)
	jmp	.L253
.L378:
	movl	$1, 64(%rsp)
	jmp	.L253
.L528:
	leaq	.LC64(%rip), %rdi
	call	dief@PLT
.L261:
	leaq	.LC65(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L263
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L529
	movq	8(%rbp,%rbx), %rbx
	leaq	.LC67(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L265
	leaq	.LC68(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L265
	leaq	.LC69(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L265
	leaq	.LC70(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L265
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L266
.L265:
	movl	$1, g_use_curses(%rip)
.L266:
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 104(%rsp)
	call	malloc@PLT
	movq	104(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r14
	je	.L530
	movq	%rsi, %rcx
	movq	%rax, %rdi
	movq	%rbx, %r9
	movl	$2, %edx
	leaq	.LC72(%rip), %r8
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	leaq	112(%rsp), %rax
	movq	%r14, %rsi
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L253
.L529:
	leaq	.LC66(%rip), %rdi
	call	dief@PLT
.L383:
	xorl	%r13d, %r13d
	movl	%r13d, 60(%rsp)
	jmp	.L253
.L263:
	leaq	.LC73(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L268
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L531
	movq	8(%rbp,%rbx), %rdi
	call	sdup@PLT
	movq	%rax, %rsi
	leaq	112(%rsp), %rax
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L253
.L530:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L531:
	leaq	.LC74(%rip), %rdi
	call	dief@PLT
.L268:
	cmpb	$45, (%r14)
	je	.L532
	leaq	144(%rsp), %rdi
	movq	%r14, %rsi
	call	vec_push@PLT
	jmp	.L253
.L382:
	movl	$1, 32(%rsp)
	jmp	.L253
.L380:
	movl	$1, 84(%rsp)
	jmp	.L253
.L379:
	movl	$1, 80(%rsp)
	jmp	.L253
.L381:
	movl	$1, 48(%rsp)
	jmp	.L253
.L532:
	movq	%r14, %rsi
	leaq	.LC75(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE84:
	.size	main, .-main
	.local	g_libb_dir
	.comm	g_libb_dir,4096,32
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC19:
	.quad	.LC1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC41:
	.long	1
	.long	1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC130:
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
