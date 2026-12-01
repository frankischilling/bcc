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
	.string	"%s%s"
	.text
	.p2align 4
	.type	output_target, @function
output_target:
.LFB72:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$4096, %rsp
	.cfi_def_cfa_offset 4136
	orq	$0, (%rsp)
	subq	$24, %rsp
	.cfi_def_cfa_offset 4160
	movl	$40, %ebp
	leaq	.LC1(%rip), %r13
	movq	%fs:40, %rax
	movq	%rax, 4104(%rsp)
	xorl	%eax, %eax
	movq	%rdi, %rbx
	movq	%rsp, %r12
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L23:
	testq	%rax, %rax
	je	.L20
	subq	%rbx, %rax
	movq	%rbx, %rdi
	xorl	%esi, %esi
	leaq	1(%rax), %rdx
	call	xstrdup_range@PLT
	movq	%r12, %rdx
	movq	%r13, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%rax, %rbx
	subl	$1, %ebp
	je	.L14
.L18:
	movl	$4097, %edx
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	readlink@PLT
	testq	%rax, %rax
	js	.L14
	cmpq	$4097, %rax
	je	.L14
	movl	$47, %esi
	movq	%rbx, %rdi
	movb	$0, (%rsp,%rax)
	call	strrchr@PLT
	cmpb	$47, (%rsp)
	jne	.L23
.L20:
	movq	%r12, %rdi
	call	sdup@PLT
	movq	%rax, %rbx
	subl	$1, %ebp
	jne	.L18
	.p2align 4,,10
	.p2align 3
.L14:
	movq	4104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	addq	$4120, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L24:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE72:
	.size	output_target, .-output_target
	.section	.rodata.str1.1
.LC2:
	.string	"gcc"
.LC3:
	.string	"-std=c99"
.LC4:
	.string	"-I%s"
.LC5:
	.string	"too many GCC arguments"
.LC6:
	.string	"out of memory"
.LC7:
	.string	"-O2"
.LC8:
	.string	"-Wall"
.LC9:
	.string	"-Wextra"
.LC10:
	.string	"-Werror"
.LC11:
	.string	"-g"
.LC12:
	.string	"-c"
.LC13:
	.string	"-o"
	.section	.rodata.str1.8
	.align 8
.LC14:
	.string	"-ffile-prefix-map=%s=bcc-unit-%zu.c"
	.section	.rodata.str1.1
.LC15:
	.string	"-ldl"
.LC16:
	.string	"-lm"
.LC17:
	.string	"Running:"
.LC18:
	.string	"\n"
.LC19:
	.string	" %s"
	.text
	.p2align 4
	.type	run_gcc_multi, @function
run_gcc_multi:
.LFB80:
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
	movq	.LC20(%rip), %xmm1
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
	leaq	.LC3(%rip), %rax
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
	jne	.L98
.L26:
	leaq	96(%rsp), %r12
	movl	$4099, %ecx
	xorl	%eax, %eax
	movl	$2, %edx
	movq	%r12, %rdi
	leaq	g_libb_dir(%rip), %r9
	movl	$4099, %esi
	leaq	.LC4(%rip), %r8
	call	__snprintf_chk@PLT
	movq	8(%rsp), %rax
	leal	1(%rbx), %edi
	movslq	%edi, %rdi
	movq	8(%rax), %rcx
	movabsq	$2305843009213693911, %rax
	cmpq	%rcx, %rax
	jb	.L27
	subq	%rcx, %rax
	xorl	%edx, %edx
	movq	8(%r14), %rsi
	divq	%rdi
	cmpq	%rsi, %rax
	jb	.L27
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
	je	.L99
	movdqa	16(%rsp), %xmm3
	movups	%xmm3, (%rax)
	testl	%ebp, %ebp
	je	.L100
	movl	$3, %eax
	movl	$16, %edx
	movl	$2, %edi
.L30:
	testl	%r13d, %r13d
	je	.L31
	leaq	.LC8(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L31:
	movl	72(%rsp), %r11d
	testl	%r11d, %r11d
	je	.L32
	leaq	.LC9(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L32:
	movl	4272(%rsp), %r10d
	testl	%r10d, %r10d
	je	.L33
	leaq	.LC10(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L33:
	movl	52(%rsp), %r9d
	testl	%r9d, %r9d
	je	.L34
	leaq	.LC11(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L34:
	movl	4288(%rsp), %r8d
	testl	%r8d, %r8d
	je	.L35
	movq	%r12, (%r15,%rdx)
	movq	%rax, %rdi
	leaq	0(,%rax,8), %rdx
	addq	$1, %rax
.L35:
	testl	%ebp, %ebp
	je	.L36
	leaq	.LC12(%rip), %rdi
	movq	%rdi, (%r15,%rdx)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %rdi
	addq	$1, %rax
.L36:
	leaq	2(%rdi), %r13
	movq	40(%rsp), %rdi
	leaq	.LC13(%rip), %r10
	movq	%r10, (%r15,%rdx)
	movq	%rdi, (%r15,%rax,8)
	testq	%rsi, %rsi
	je	.L37
	movl	%ebp, 16(%rsp)
	xorl	%r12d, %r12d
	movl	%ebx, %ebp
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L102:
	addq	$1, %r13
	addq	$1, %r12
	cmpq	8(%r14), %r12
	jnb	.L101
.L40:
	movq	(%r14), %rax
	leaq	0(,%r13,8), %rbx
	movq	(%rax,%r12,8), %rsi
	movq	%rsi, (%r15,%r13,8)
	testl	%ebp, %ebp
	je	.L102
	movq	4328(%rsp), %rdx
	leaq	.LC14(%rip), %rdi
	xorl	%eax, %eax
	addq	$2, %r13
	addq	%r12, %rdx
	addq	$1, %r12
	call	fmt@PLT
	movq	%rax, 8(%r15,%rbx)
	cmpq	8(%r14), %r12
	jb	.L40
.L101:
	movq	8(%rsp), %rax
	movl	16(%rsp), %ebp
	movq	8(%rax), %rcx
.L37:
	movq	32(%rsp), %rax
	testq	%rax, %rax
	je	.L41
	cmpb	$0, 79(%rsp)
	je	.L41
	movq	%rax, (%r15,%r13,8)
	addq	$1, %r13
.L41:
	testq	%rcx, %rcx
	je	.L43
	movq	8(%rsp), %rax
	leaq	(%r15,%r13,8), %rsi
	movq	(%rax), %rdi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L42:
	movq	(%rdi,%rax,8), %rdx
	movq	%rdx, (%rsi,%rax,8)
	addq	$1, %rax
	cmpq	%rcx, %rax
	jne	.L42
	addq	%rax, %r13
.L43:
	testl	%ebp, %ebp
	jne	.L45
	leaq	.LC16(%rip), %rdx
	leaq	.LC15(%rip), %rbx
	movq	%rbx, %xmm0
	movq	%rdx, %xmm4
	leaq	(%r15,%r13,8), %rax
	addq	$2, %r13
	punpcklqdq	%xmm4, %xmm0
	movups	%xmm0, (%rax)
.L45:
	movl	4312(%rsp), %eax
	movq	$0, (%r15,%r13,8)
	testl	%eax, %eax
	jne	.L103
.L46:
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	js	.L97
	je	.L104
	movl	$0, 92(%rsp)
	leaq	92(%rsp), %rbp
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L105:
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L97
.L54:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L105
	movq	%r15, %rdi
	call	free@PLT
	movl	92(%rsp), %eax
	testb	$127, %al
	je	.L106
.L51:
	movl	$1, %eax
.L25:
	movq	4200(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L107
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
.L100:
	.cfi_restore_state
	leaq	.LC7(%rip), %rax
	movl	$24, %edx
	movl	$3, %edi
	movq	%rax, 16(%r15)
	movl	$4, %eax
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L97:
	movq	%r15, %rdi
	call	free@PLT
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L103:
	movq	stderr(%rip), %rdi
	leaq	.LC17(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	8(%r15), %rbx
	leaq	.LC19(%rip), %rbp
	call	__fprintf_chk@PLT
	movq	(%r15), %rcx
	testq	%rcx, %rcx
	je	.L49
	.p2align 4,,10
	.p2align 3
.L48:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	xorl	%eax, %eax
	addq	$8, %rbx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	-8(%rbx), %rcx
	testq	%rcx, %rcx
	jne	.L48
.L49:
	movq	stderr(%rip), %rdi
	leaq	.LC18(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L46
	.p2align 4,,10
	.p2align 3
.L98:
	movl	4304(%rsp), %ecx
	movl	4296(%rsp), %edx
	leaq	g_libb_dir(%rip), %rdi
	movl	4312(%rsp), %esi
	call	compile_libb@PLT
	movq	%rax, 32(%rsp)
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L106:
	movzbl	%ah, %eax
	jmp	.L25
.L27:
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L99:
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L104:
	leaq	.LC2(%rip), %rdi
	movq	%r15, %rsi
	call	execvp@PLT
	movl	$127, %edi
	call	_exit@PLT
.L107:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE80:
	.size	run_gcc_multi, .-run_gcc_multi
	.section	.rodata.str1.1
.LC21:
	.string	"/proc/self/exe"
.LC22:
	.string	"%s/lib"
	.text
	.p2align 4
	.type	init_libb_path, @function
init_libb_path:
.LFB75:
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
	leaq	.LC21(%rip), %rdi
	movq	%rbp, %rsi
	call	readlink@PLT
	testq	%rax, %rax
	jg	.L119
	testq	%rbx, %rbx
	je	.L111
	cmpb	$0, (%rbx)
	jne	.L120
.L111:
	movl	$1768697646, g_libb_dir(%rip)
	movw	$98, 4+g_libb_dir(%rip)
.L108:
	movq	8200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L121
	addq	$8216, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L119:
	.cfi_restore_state
	movb	$0, (%rsp,%rax)
	movq	%rbp, %rdi
.L118:
	call	dirname@PLT
	movl	$4096, %ecx
	movl	$2, %edx
	leaq	.LC22(%rip), %r8
	movq	%rax, %r9
	movl	$4096, %esi
	leaq	g_libb_dir(%rip), %rdi
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	jmp	.L108
.L120:
	leaq	4096(%rsp), %rdi
	movl	$4095, %edx
	movq	%rbx, %rsi
	call	strncpy@PLT
	movb	$0, 8191(%rsp)
	movq	%rax, %rdi
	jmp	.L118
.L121:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE75:
	.size	init_libb_path, .-init_libb_path
	.section	.rodata.str1.1
.LC23:
	.string	"."
	.text
	.p2align 4
	.type	stat_parent, @function
stat_parent:
.LFB71:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	movl	$47, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	strrchr@PLT
	testq	%rax, %rax
	je	.L127
	movq	%rax, %rdx
	movq	%rbx, %rdi
	subq	%rbx, %rdx
	cmpq	%rax, %rbx
	movl	$1, %eax
	cmove	%rax, %rdx
	xorl	%esi, %esi
	call	xstrdup_range@PLT
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	stat@PLT
	.p2align 4,,10
	.p2align 3
.L127:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbp, %rsi
	leaq	.LC23(%rip), %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	stat@PLT
	.cfi_endproc
.LFE71:
	.size	stat_parent, .-stat_parent
	.p2align 4
	.type	same_output, @function
same_output:
.LFB73:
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
	subq	$304, %rsp
	.cfi_def_cfa_offset 352
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L129
.L134:
	movl	$1, %eax
.L128:
	movq	296(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L148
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
	.p2align 4,,10
	.p2align 3
.L129:
	.cfi_restore_state
	movq	%rsp, %r13
	movq	%rbp, %rdi
	leaq	144(%rsp), %r14
	movq	%r13, %rsi
	call	stat@PLT
	movq	%r14, %rsi
	movq	%rbx, %rdi
	movl	%eax, %r12d
	call	stat@PLT
	movl	%r12d, %ecx
	orl	%eax, %ecx
	je	.L147
	testl	%r12d, %r12d
	je	.L133
	testl	%eax, %eax
	je	.L133
	movq	%rbp, %rdi
	call	output_target
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	output_target
	movq	%rbp, %rdi
	movq	%rax, %rsi
	movq	%rax, %rbx
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L134
	movl	$47, %esi
	movq	%rbp, %rdi
	call	strrchr@PLT
	movl	$47, %esi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	strrchr@PLT
	testq	%rax, %rax
	je	.L135
	leaq	1(%rax), %rsi
	movq	%rbp, %rdi
	testq	%r12, %r12
	je	.L136
.L137:
	leaq	1(%r12), %rdi
.L136:
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L133
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	stat_parent
	testl	%eax, %eax
	je	.L149
	.p2align 4,,10
	.p2align 3
.L133:
	xorl	%eax, %eax
	jmp	.L128
	.p2align 4,,10
	.p2align 3
.L149:
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	stat_parent
	testl	%eax, %eax
	jne	.L133
	.p2align 4,,10
	.p2align 3
.L147:
	movq	144(%rsp), %rax
	cmpq	%rax, (%rsp)
	jne	.L133
	movq	152(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	sete	%al
	movzbl	%al, %eax
	jmp	.L128
	.p2align 4,,10
	.p2align 3
.L135:
	movq	%rbx, %rsi
	testq	%r12, %r12
	jne	.L137
	xorl	%eax, %eax
	jmp	.L128
.L148:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE73:
	.size	same_output, .-same_output
	.section	.rodata.str1.8
	.align 8
.LC24:
	.string	"output '%s' conflicts with output '%s'"
	.text
	.p2align 4
	.type	protect_output, @function
protect_output:
.LFB74:
	.cfi_startproc
	cmpq	$0, 8(%rsi)
	je	.L156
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
.L153:
	movq	0(%rbp), %rax
	movq	%r13, %rdi
	movq	(%rax,%rbx,8), %r12
	movq	%r12, %rsi
	call	same_output
	testl	%eax, %eax
	jne	.L159
	addq	$1, %rbx
	cmpq	8(%rbp), %rbx
	jb	.L153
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
.L156:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	ret
.L159:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movq	%r12, %rdx
	movq	%r13, %rsi
	leaq	.LC24(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE74:
	.size	protect_output, .-protect_output
	.section	.rodata.str1.1
.LC25:
	.string	"Semantic analysis...\n"
.LC26:
	.string	"Code generation...\n"
.LC27:
	.string	"w"
.LC28:
	.string	"cannot open '%s': %s"
.LC29:
	.string	"/tmp/bcc_XXXXXX.c"
	.section	.rodata.str1.8
	.align 8
.LC30:
	.string	"cannot create temporary C file: %s"
	.align 8
.LC31:
	.string	"cannot open temporary C stream: %s"
	.section	.rodata.str1.1
.LC32:
	.string	"cannot write '%s'"
.LC33:
	.string	"r"
.LC34:
	.string	"cannot read '%s'"
	.text
	.p2align 4
	.type	emit_c_file.constprop.0, @function
emit_c_file.constprop.0:
.LFB87:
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
	jne	.L187
	testl	%r13d, %r13d
	jne	.L162
.L190:
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	testq	%r15, %r15
	je	.L164
.L191:
	movq	%r15, %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L167
	leaq	.LC27(%rip), %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L188
.L166:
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
	jne	.L175
	cmpl	$-1, %eax
	je	.L175
	testl	%r12d, %r12d
	jne	.L189
.L160:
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
.L187:
	.cfi_restore_state
	call	dump_ast_program@PLT
	testl	%r13d, %r13d
	je	.L190
.L162:
	movq	stderr(%rip), %rdi
	leaq	.LC25(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	sem_check_program@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC26(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	testq	%r15, %r15
	jne	.L191
.L164:
	leaq	.LC29(%rip), %rdi
	call	strdup@PLT
	movq	%rax, %r15
	movq	%rax, %r13
	testq	%rax, %rax
	je	.L167
	movq	%rax, %rdi
	movl	$2, %esi
	call	mkstemps@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	js	.L192
	leaq	.LC27(%rip), %rsi
	movl	%eax, 12(%rsp)
	call	fdopen@PLT
	movl	12(%rsp), %edi
	testq	%rax, %rax
	movq	%rax, %r14
	jne	.L166
	movl	%edi, 8(%rsp)
	call	__errno_location@PLT
	movl	8(%rsp), %edi
	movl	(%rax), %ebx
	call	close@PLT
	movq	%r15, %rdi
	call	unlink@PLT
	movl	%ebx, %edi
	call	strerror@PLT
	leaq	.LC31(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L189:
	leaq	.LC33(%rip), %rsi
	movq	%r13, %rdi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	jne	.L172
	jmp	.L193
	.p2align 4,,10
	.p2align 3
.L173:
	movq	stdout(%rip), %rsi
	call	putc@PLT
.L172:
	movq	%rbx, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	cmpl	$-1, %eax
	jne	.L173
	movq	%rbx, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	jne	.L194
	movq	%rbx, %rdi
	call	fclose@PLT
	jmp	.L160
.L175:
	movq	%r13, %rsi
	leaq	.LC32(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L188:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r15, %rsi
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L167:
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L193:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%r13, %rsi
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L194:
	movq	%r13, %rsi
	leaq	.LC34(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L192:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC30(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE87:
	.size	emit_c_file.constprop.0, .-emit_c_file.constprop.0
	.section	.rodata.str1.1
.LC35:
	.string	"rb"
.LC36:
	.string	"cannot read '%s': %s"
.LC37:
	.string	"input too large: '%s'"
.LC38:
	.string	"cannot close '%s': %s"
	.text
	.p2align 4
	.globl	read_file_all
	.type	read_file_all, @function
read_file_all:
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	%rsi, (%rsp)
	leaq	.LC35(%rip), %rsi
	movq	%rdi, 8(%rsp)
	call	fopen@PLT
	testq	%rax, %rax
	je	.L214
	movl	$8192, %edi
	movq	%rax, %r12
	call	malloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L203
	movl	$8192, %ebx
	xorl	%r15d, %r15d
	movl	$8191, %r13d
	.p2align 4,,10
	.p2align 3
.L197:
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
	jb	.L215
	testq	%rbx, %rbx
	js	.L216
	addq	%rbx, %rbx
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	call	realloc@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L203
	leaq	-1(%rbx), %r13
	jmp	.L197
	.p2align 4,,10
	.p2align 3
.L215:
	movq	%r12, %rdi
	call	ferror@PLT
	testl	%eax, %eax
	je	.L199
	call	__errno_location@PLT
	movl	(%rax), %edi
	cmpl	$4, %edi
	jne	.L217
	movq	%r12, %rdi
	call	clearerr@PLT
	jmp	.L197
.L199:
	movq	%r12, %rdi
	call	fclose@PLT
	testl	%eax, %eax
	jne	.L218
	movq	(%rsp), %rax
	movb	$0, 0(%rbp,%r15)
	testq	%rax, %rax
	je	.L195
	movq	%r15, (%rax)
.L195:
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
.L203:
	.cfi_restore_state
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L216:
	movq	8(%rsp), %rsi
	leaq	.LC37(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L217:
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC36(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L214:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L218:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	8(%rsp), %rsi
	leaq	.LC38(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE76:
	.size	read_file_all, .-read_file_all
	.section	.rodata.str1.1
.LC39:
	.string	"Reading %s...\n"
	.text
	.p2align 4
	.type	parse_input, @function
parse_input:
.LFB78:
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
	jne	.L228
.L220:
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
	movq	.LC40(%rip), %rax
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
	jne	.L229
	call	parse_program_ast@PLT
	movq	%rax, %rbx
.L222:
	movq	%r12, %rdi
	call	tok_free@PLT
	movq	%rbp, %rdi
	call	free@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L230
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
.L228:
	.cfi_restore_state
	movq	%rdi, %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC39(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L220
	.p2align 4,,10
	.p2align 3
.L229:
	call	dump_token_stream@PLT
	xorl	%ebx, %ebx
	jmp	.L222
.L230:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE78:
	.size	parse_input, .-parse_input
	.section	.rodata.str1.1
.LC41:
	.string	"a.out"
.LC42:
	.string	"--asm"
.LC43:
	.string	"--keep-c"
.LC44:
	.string	"--emit-c"
.LC45:
	.string	"-Wno-all"
.LC46:
	.string	"-Wno-extra"
.LC47:
	.string	"--byteptr"
.LC48:
	.string	"--wordptr"
.LC49:
	.string	"--word="
.LC50:
	.string	"16"
.LC51:
	.string	"32"
.LC52:
	.string	"host"
	.section	.rodata.str1.8
	.align 8
.LC53:
	.string	"--word must be 16, 32, or host"
	.section	.rodata.str1.1
.LC54:
	.string	"--strict"
.LC55:
	.string	"--pedantic"
.LC56:
	.string	"--dump-tokens"
.LC57:
	.string	"--dump-ast"
.LC58:
	.string	"--dump-c"
.LC59:
	.string	"--no-line"
.LC60:
	.string	"--verbose-errors"
.LC61:
	.string	"-v"
.LC62:
	.string	"--inline-runtime"
.LC63:
	.string	"missing value after -o"
.LC64:
	.string	"-l"
.LC65:
	.string	"missing value after -l"
.LC66:
	.string	"ncurses"
.LC67:
	.string	"ncursesw"
.LC68:
	.string	"curses"
.LC69:
	.string	"panel"
.LC70:
	.string	"panelw"
.LC71:
	.string	"-l%s"
.LC72:
	.string	"-X"
.LC73:
	.string	"missing value after -X"
.LC74:
	.string	"unknown option: %s"
.LC75:
	.string	"usage:\n"
	.section	.rodata.str1.8
	.align 8
.LC76:
	.string	"  %s [options] input.b ... [-o out]\n"
	.section	.rodata.str1.1
.LC77:
	.string	"Multi-file compilation:\n"
	.section	.rodata.str1.8
	.align 8
.LC78:
	.string	"  %s a.b b.b c.b -o prog    compile and link multiple .b files\n"
	.section	.rodata.str1.1
.LC79:
	.string	"options:\n"
	.section	.rodata.str1.8
	.align 8
.LC80:
	.string	"  -S          emit C code to stdout (single file only)\n"
	.align 8
.LC81:
	.string	"  --asm       emit assembly code to stdout (single file only)\n"
	.align 8
.LC82:
	.string	"  -c          compile to object file(s), don't link\n"
	.align 8
.LC83:
	.string	"  -E          emit C code to file (single file only)\n"
	.align 8
.LC84:
	.string	"  --keep-c    keep generated C files\n"
	.align 8
.LC85:
	.string	"  --emit-c    use a.b -> a.b.c naming for C files (implies --keep-c)\n"
	.align 8
.LC86:
	.string	"  -g          include debug information\n"
	.align 8
.LC87:
	.string	"  -l LIB      pass library to linker (can be repeated)\n"
	.align 8
.LC88:
	.string	"  -X FLAG     pass FLAG directly to gcc (can be repeated)\n"
	.align 8
.LC89:
	.string	"  -Wall       enable all warnings (default)\n"
	.align 8
.LC90:
	.string	"  -Wno-all    disable all warnings\n"
	.align 8
.LC91:
	.string	"  -Wextra     enable extra warnings (default)\n"
	.align 8
.LC92:
	.string	"  -Wno-extra  disable extra warnings\n"
	.align 8
.LC93:
	.string	"  -Werror     treat warnings as errors\n"
	.align 8
.LC94:
	.string	"  --byteptr   use byte-addressed pointers\n"
	.align 8
.LC95:
	.string	"  --wordptr   use word-addressed pointers (strict/16-bit default)\n"
	.align 8
.LC96:
	.string	"  --word=N    word size: 16, 32, or host (default: host)\n"
	.align 8
.LC97:
	.string	"              16-bit mode uses translated B addresses and packed words\n"
	.align 8
.LC98:
	.string	"  -v          verbose compilation output\n"
	.align 8
.LC99:
	.string	"  --inline-runtime  embed runtime in each C file (old behavior)\n"
	.section	.rodata.str1.1
.LC100:
	.string	"Strictness:\n"
	.section	.rodata.str1.8
	.align 8
.LC101:
	.string	"  --strict        select the Thompson PDP-11 B72 dialect checks\n"
	.align 8
.LC102:
	.string	"  --pedantic      error on any non-standard syntax (use with --strict)\n"
	.align 8
.LC103:
	.string	"Extensions disabled by --strict:\n"
	.align 8
.LC104:
	.string	"  - Hex literals (0x...)       use octal instead\n"
	.align 8
.LC105:
	.string	"  - Line comments (//)         use /* */ instead\n"
	.align 8
.LC106:
	.string	"  - Backslash escapes (\\n)     use *n instead\n"
	.align 8
.LC107:
	.string	"  - C-style compound (+=)      use =+ instead\n"
	.align 8
.LC108:
	.string	"  - Bracketed auto vectors      use auto v 3; instead\n"
	.align 8
.LC109:
	.string	"  - break/continue/default      ordinary identifiers in B72\n"
	.align 8
.LC110:
	.string	"  - Logical OR (||)            use | or ?: instead\n"
	.align 8
.LC111:
	.string	"  - Long char constants        use one or two chars\n"
	.align 8
.LC112:
	.string	"  --dump-tokens  show tokenized input\n"
	.align 8
.LC113:
	.string	"  --dump-ast     show parsed AST\n"
	.align 8
.LC114:
	.string	"  --dump-c       emit generated C even when compiling\n"
	.align 8
.LC115:
	.string	"  --no-line      disable #line directives\n"
	.align 8
.LC116:
	.string	"  --verbose-errors use verbose error messages instead of 2-letter codes\n"
	.align 8
.LC117:
	.string	"-c with -o requires exactly one input"
	.align 8
.LC118:
	.string	"inputs produce the same object path '%s'; compile them separately with -o"
	.align 8
.LC119:
	.string	"-S, --asm and -E only work with a single input file"
	.section	.rodata.str1.1
.LC120:
	.string	"%s.c"
	.section	.rodata.str1.8
	.align 8
.LC121:
	.string	"conflicting external definition '%s'"
	.align 8
.LC122:
	.string	"duplicate external function '%s'"
	.align 8
.LC123:
	.string	"duplicate external variable '%s'"
	.section	.rodata.str1.1
.LC124:
	.string	"-S"
.LC125:
	.string	"-"
.LC126:
	.string	"Generated C: %s\n"
.LC127:
	.string	"Compiled %s -> %s\n"
.LC128:
	.string	"Linking %zu file(s)...\n"
.LC130:
	.string	"gcc failed (exit %d)\n"
.LC131:
	.string	"Generated C files:\n"
.LC132:
	.string	"  %s\n"
.LC133:
	.string	"Kept: %s\n"
.LC134:
	.string	"cannot write standard output"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB83:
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
	movq	$0, 80(%rsp)
	movl	$1, 52(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 76(%rsp)
	movl	$0, 72(%rsp)
	movl	$0, 64(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 144(%rsp)
	movups	%xmm0, g_known_functions(%rip)
	movups	%xmm0, g_known_variables(%rip)
	cmpl	$1, %r12d
	jle	.L345
	xorl	%r8d, %r8d
	movl	$1, 48(%rsp)
	movl	$1, %r15d
	movl	$0, 100(%rsp)
	movl	$1, 96(%rsp)
	movl	$1, 92(%rsp)
	movl	$0, 88(%rsp)
	movl	$0, 56(%rsp)
	movl	$0, 60(%rsp)
	movl	$0, 36(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movl	%r8d, 8(%rsp)
	movl	%esi, 40(%rsp)
	jmp	.L252
	.p2align 4,,10
	.p2align 3
.L490:
	cmpb	$83, 1(%r14)
	jne	.L379
	cmpb	$0, 2(%r14)
	jne	.L379
	movl	$1, 16(%rsp)
.L234:
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L489
.L252:
	movslq	%r15d, %rax
	movq	0(%rbp,%rax,8), %r14
	leaq	0(,%rax,8), %rbx
	movzbl	(%r14), %r13d
	cmpl	$45, %r13d
	je	.L490
.L379:
	leaq	.LC42(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L347
	cmpl	$45, %r13d
	je	.L491
.L381:
	leaq	.LC43(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L488
	leaq	.LC44(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L351
	cmpl	$45, %r13d
	je	.L492
.L382:
	leaq	.LC8(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L353
	leaq	.LC45(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L354
	leaq	.LC9(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L355
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L356
	leaq	.LC10(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L357
	leaq	.LC47(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L358
	leaq	.LC48(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L359
	movl	$7, %edx
	leaq	.LC49(%rip), %rsi
	movq	%r14, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L238
	addq	$7, %r14
	leaq	.LC50(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L360
	leaq	.LC51(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L361
	leaq	.LC52(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	movl	%eax, 24(%rsp)
	testl	%eax, %eax
	je	.L234
	leaq	.LC53(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L347:
	addl	$1, %r15d
	movl	$1, 20(%rsp)
	cmpl	%r15d, %r12d
	jg	.L252
.L489:
	movl	8(%rsp), %r8d
	movl	40(%rsp), %esi
	testl	%r8d, %r8d
	je	.L232
.L253:
	movl	%esi, g_verbose_errors(%rip)
	movq	152(%rsp), %rsi
	movl	$1, g_no_line(%rip)
	testq	%rsi, %rsi
	je	.L493
	movl	16(%rsp), %eax
	movl	20(%rsp), %r13d
	orl	%eax, %r13d
	movl	36(%rsp), %eax
	orl	%r13d, %eax
	jne	.L258
	movl	76(%rsp), %eax
	movl	72(%rsp), %ecx
	xorl	$1, %eax
	andl	%ecx, %eax
	movl	64(%rsp), %ecx
	orl	%ecx, %eax
	jne	.L494
	leaq	176(%rsp), %rdx
	movl	$6, %ecx
	cmpl	$0, 28(%rsp)
	movq	%rdx, %rdi
	rep stosl
	je	.L269
.L264:
	cmpq	$0, 80(%rsp)
	je	.L377
	subq	$1, %rsi
	jne	.L266
.L377:
	leaq	144(%rsp), %rax
	movl	%r13d, 64(%rsp)
	movq	80(%rsp), %r14
	xorl	%r12d, %r12d
	movq	%rax, 8(%rsp)
	movq	%rdx, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L268:
	testq	%r14, %r14
	je	.L270
	movq	%r14, %rdi
	call	sdup@PLT
	movq	%rax, %rbx
.L271:
	movq	184(%rsp), %r13
	testq	%r13, %r13
	je	.L275
	movq	176(%rsp), %r15
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L277:
	movq	(%r15,%rbp,8), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L495
	addq	$1, %rbp
	cmpq	%r13, %rbp
	jne	.L277
.L275:
	movq	8(%rsp), %rsi
	movq	%rbx, %rdi
	xorl	%ebp, %ebp
	call	protect_input
	cmpq	$0, 184(%rsp)
	je	.L280
	.p2align 4,,10
	.p2align 3
.L278:
	movq	176(%rsp), %rax
	movq	%rbx, %rdi
	movq	(%rax,%rbp,8), %r13
	movq	%r13, %rsi
	call	same_output
	testl	%eax, %eax
	jne	.L496
	addq	$1, %rbp
	cmpq	184(%rsp), %rbp
	jb	.L278
.L280:
	movq	40(%rsp), %rdi
	movq	%rbx, %rsi
	addq	$1, %r12
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jb	.L268
	movl	64(%rsp), %r13d
.L269:
	movl	$1, %ebx
.L265:
	cmpq	$0, 80(%rsp)
	je	.L497
.L281:
	testl	%r13d, %r13d
	je	.L282
	cmpq	$1, 152(%rsp)
	ja	.L283
.L284:
	leaq	208(%rsp), %rbp
	xorl	%eax, %eax
	movl	$6, %ecx
	movq	%rbp, %rdi
	rep stosl
	movl	56(%rsp), %eax
	andl	%eax, %ebx
	movl	36(%rsp), %eax
	xorl	$1, %eax
	testb	%al, %bl
	jne	.L498
.L286:
	leaq	240(%rsp), %rdx
	xorl	%eax, %eax
	movl	$6, %ecx
	xorl	%r12d, %r12d
	movq	%rdx, %rdi
	leaq	g_known_variables(%rip), %rbp
	cmpq	$0, 152(%rsp)
	rep stosl
	je	.L294
	movq	%rdx, 40(%rsp)
	jmp	.L290
	.p2align 4,,10
	.p2align 3
.L295:
	movq	40(%rsp), %rdi
	movq	%r15, %rsi
	addq	$1, %r12
	call	vec_push@PLT
	cmpq	152(%rsp), %r12
	jnb	.L294
.L290:
	movq	144(%rsp), %rax
	movl	32(%rsp), %ecx
	xorl	%edx, %edx
	movl	24(%rsp), %esi
	movq	(%rax,%r12,8), %rdi
	call	parse_input
	cmpq	$1, 152(%rsp)
	movq	%rax, %r15
	jbe	.L295
	cmpq	$0, 8(%rax)
	je	.L295
	xorl	%edx, %edx
	movq	%r12, 64(%rsp)
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L310
	.p2align 4,,10
	.p2align 3
.L296:
	cmpl	$2, %eax
	je	.L499
.L303:
	addq	$1, %r12
	cmpq	8(%r13), %r12
	jnb	.L500
.L310:
	movq	0(%r13), %rax
	movq	(%rax,%r12,8), %rdx
	movl	(%rdx), %eax
	cmpl	$1, %eax
	jne	.L296
	movq	8(%rdx), %rax
	movq	8+g_known_variables(%rip), %rcx
	movq	0(%rbp), %r15
	movq	(%rax), %rbx
	testq	%rcx, %rcx
	je	.L297
	movq	%r12, 8(%rsp)
	xorl	%r14d, %r14d
	movq	%r15, %r12
	movq	%rcx, %r15
	jmp	.L299
	.p2align 4,,10
	.p2align 3
.L502:
	addq	$1, %r14
	cmpq	%r14, %r15
	je	.L501
.L299:
	movq	(%r12,%r14,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L502
	movq	%rbx, %rsi
	leaq	.LC121(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L491:
	cmpb	$99, 1(%r14)
	je	.L503
.L380:
	cmpl	$45, %r13d
	jne	.L381
	cmpb	$69, 1(%r14)
	jne	.L381
	cmpb	$0, 2(%r14)
	jne	.L381
	movl	$1, 36(%rsp)
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L503:
	cmpb	$0, 2(%r14)
	jne	.L380
	movl	$1, 28(%rsp)
	jmp	.L234
.L351:
	movl	$1, 56(%rsp)
.L488:
	movl	$1, 60(%rsp)
	jmp	.L234
.L345:
	xorl	%ebx, %ebx
	xorl	%r11d, %r11d
	movl	$1, 48(%rsp)
	movl	%r11d, 100(%rsp)
	movl	$1, 96(%rsp)
	movl	$1, 92(%rsp)
	movl	%ebx, 88(%rsp)
	movl	%ebx, 56(%rsp)
	movl	%ebx, 60(%rsp)
	movl	%ebx, 36(%rsp)
	movl	%ebx, 28(%rsp)
	movl	%ebx, 20(%rsp)
	movl	%ebx, 16(%rsp)
.L232:
	cmpl	$0, g_strict(%rip)
	jne	.L376
	cmpl	$16, 24(%rsp)
	jne	.L253
.L376:
	xorl	%r10d, %r10d
	movl	%r10d, 48(%rsp)
	jmp	.L253
.L258:
	leaq	176(%rsp), %rdx
	movl	$6, %ecx
	xorl	%eax, %eax
	movl	%r13d, %ebx
	movq	%rdx, %rdi
	xorl	$1, %ebx
	rep stosl
	testl	%ebx, 28(%rsp)
	je	.L265
	cmpl	$0, 36(%rsp)
	jne	.L269
	jmp	.L264
.L492:
	cmpb	$103, 1(%r14)
	jne	.L382
	cmpb	$0, 2(%r14)
	jne	.L382
	movl	$1, 88(%rsp)
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L501:
	movq	8(%rsp), %r12
.L297:
	movq	8+g_known_functions(%rip), %rcx
	movq	g_known_functions(%rip), %r15
	testq	%rcx, %rcx
	je	.L300
	movq	%r12, 8(%rsp)
	xorl	%r14d, %r14d
	movq	%r15, %r12
	movq	%rcx, %r15
	jmp	.L302
	.p2align 4,,10
	.p2align 3
.L505:
	addq	$1, %r14
	cmpq	%r14, %r15
	je	.L504
.L302:
	movq	(%r12,%r14,8), %rdi
	movq	%rbx, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L505
	movq	%rbx, %rsi
	leaq	.LC122(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L504:
	movq	8(%rsp), %r12
.L300:
	movq	%rbx, %rdi
	addq	$1, %r12
	call	sdup@PLT
	leaq	g_known_functions(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	cmpq	8(%r13), %r12
	jb	.L310
.L500:
	movq	64(%rsp), %r12
	movq	%r13, %r15
	jmp	.L295
	.p2align 4,,10
	.p2align 3
.L499:
	movq	8(%rdx), %rax
	movq	8+g_known_functions(%rip), %rdx
	movq	g_known_functions(%rip), %r8
	movq	16(%rax), %rcx
	testq	%rdx, %rdx
	je	.L304
	xorl	%ebx, %ebx
	movq	%rcx, %r14
	movq	%r8, %r15
	jmp	.L306
	.p2align 4,,10
	.p2align 3
.L507:
	movq	8(%rsp), %rdx
	addq	$1, %rbx
	cmpq	%rbx, %rdx
	je	.L506
.L306:
	movq	(%r15,%rbx,8), %rdi
	movq	%r14, %rsi
	movq	%rdx, 8(%rsp)
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L507
	movq	%r14, %rsi
	leaq	.LC121(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L506:
	movq	%r14, %rcx
.L304:
	movq	8+g_known_variables(%rip), %rdx
	movq	0(%rbp), %r8
	testq	%rdx, %rdx
	je	.L307
	xorl	%ebx, %ebx
	movq	%rcx, %r14
	movq	%r8, %r15
	jmp	.L309
	.p2align 4,,10
	.p2align 3
.L509:
	movq	8(%rsp), %rdx
	addq	$1, %rbx
	cmpq	%rbx, %rdx
	je	.L508
.L309:
	movq	(%r15,%rbx,8), %rdi
	movq	%r14, %rsi
	movq	%rdx, 8(%rsp)
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L509
	movq	%r14, %rsi
	leaq	.LC123(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L508:
	movq	%r14, %rcx
.L307:
	movq	%rcx, %rdi
	call	sdup@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L303
.L294:
	cmpl	$0, 20(%rsp)
	jne	.L510
	movl	36(%rsp), %eax
	movl	16(%rsp), %ebx
	orl	%ebx, %eax
	je	.L313
	movq	144(%rsp), %rax
	movq	(%rax), %r12
	movq	240(%rsp), %rax
	movq	(%rax), %rbp
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	sem_check_program@PLT
	testl	%ebx, %ebx
	je	.L511
	movq	stdout(%rip), %rdi
	testq	%rdi, %rdi
	je	.L316
	movl	24(%rsp), %r9d
	movl	48(%rsp), %ecx
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movl	$1, %r8d
	call	emit_program_c@PLT
.L332:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebp, %ebp
	call	arena_free@PLT
	xorl	%edx, %edx
	movq	%rdx, g_compilation_arena(%rip)
.L257:
	movq	stdout(%rip), %rdi
	call	ferror@PLT
	movq	stdout(%rip), %rdi
	movl	%eax, %ebx
	call	fflush@PLT
	testl	%ebx, %ebx
	jne	.L378
	cmpl	$-1, %eax
	je	.L378
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L512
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
.L282:
	.cfi_restore_state
	movl	28(%rsp), %eax
	xorl	$1, %eax
	orl	36(%rsp), %eax
	je	.L284
	movq	80(%rsp), %rdi
	leaq	144(%rsp), %r14
	movq	%r14, %rsi
	call	protect_input
	cmpl	$0, 36(%rsp)
	je	.L284
	cmpq	$1, 152(%rsp)
	ja	.L283
	leaq	208(%rsp), %rdi
	movl	$6, %ecx
	movl	%r13d, %eax
	rep stosl
	jmp	.L286
.L313:
	movl	20(%rsp), %eax
	leaq	272(%rsp), %rbp
	movl	$6, %ecx
	xorl	%r13d, %r13d
	movq	%rbp, %rdi
	leaq	.LC127(%rip), %r12
	cmpq	$0, 152(%rsp)
	rep stosl
	je	.L323
	movl	32(%rsp), %r14d
	xchgq	%r13, %rbp
	jmp	.L318
	.p2align 4,,10
	.p2align 3
.L322:
	addq	$1, %rbp
	cmpq	152(%rsp), %rbp
	jnb	.L513
.L318:
	movq	144(%rsp), %rax
	movl	56(%rsp), %ecx
	leaq	0(,%rbp,8), %rdx
	movq	(%rax,%rbp,8), %rbx
	xorl	%eax, %eax
	testl	%ecx, %ecx
	je	.L321
	movq	208(%rsp), %rax
	movq	(%rax,%rbp,8), %rax
.L321:
	movq	240(%rsp), %rcx
	subq	$8, %rsp
	.cfi_def_cfa_offset 408
	movq	%rbx, %rsi
	movq	(%rcx,%rdx), %rdi
	movl	60(%rsp), %ecx
	pushq	%rcx
	.cfi_def_cfa_offset 416
	movl	40(%rsp), %ecx
	pushq	%rcx
	.cfi_def_cfa_offset 424
	movl	%r14d, %ecx
	pushq	%rax
	.cfi_def_cfa_offset 432
	movl	108(%rsp), %r9d
	movl	104(%rsp), %r8d
	movl	80(%rsp), %edx
	call	emit_c_file.constprop.0
	addq	$32, %rsp
	.cfi_def_cfa_offset 400
	movq	%r13, %rdi
	movq	%rax, %rsi
	movq	%rax, %r15
	call	vec_push@PLT
	testl	%r14d, %r14d
	je	.L322
	movq	stderr(%rip), %rdi
	movq	%r15, %r8
	movq	%rbx, %rcx
	movq	%r12, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L322
.L513:
	movq	%r13, %rbp
.L323:
	cmpl	$0, 32(%rsp)
	jne	.L514
.L320:
	cmpl	$0, 28(%rsp)
	je	.L515
	cmpq	$0, 280(%rsp)
	je	.L332
	movl	56(%rsp), %ebp
	xorl	%r12d, %r12d
	leaq	112(%rsp), %rbx
	movl	32(%rsp), %r13d
	movl	24(%rsp), %r14d
	leaq	304(%rsp), %r15
	xchgq	%r12, %rbx
	xorl	$1, %ebp
	jmp	.L327
.L516:
	addq	$1, %rbx
	cmpq	280(%rsp), %rbx
	jnb	.L328
.L327:
	movq	272(%rsp), %rax
	movdqa	.LC129(%rip), %xmm1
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
	movl	80(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 440
	movl	92(%rsp), %eax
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
	je	.L516
.L329:
	movq	stderr(%rip), %rdi
	movl	%eax, %ecx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC130(%rip), %rdx
	call	__fprintf_chk@PLT
	cmpl	$0, 60(%rsp)
	je	.L333
.L336:
	movq	g_compilation_arena(%rip), %rdi
	movl	$1, %ebp
	call	arena_free@PLT
	xorl	%eax, %eax
	movq	%rax, g_compilation_arena(%rip)
	jmp	.L257
.L494:
	movq	g_compilation_arena(%rip), %rdi
	xorl	%ebx, %ebx
	call	arena_mark@PLT
	cmpq	$0, 152(%rsp)
	movq	%rax, %rbp
	movq	%rdx, %r12
	je	.L332
	movl	64(%rsp), %r13d
	movl	32(%rsp), %r14d
	movl	24(%rsp), %r15d
.L260:
	movq	144(%rsp), %rax
	movl	%r14d, %ecx
	movl	%r13d, %edx
	movl	%r15d, %esi
	movq	(%rax,%rbx,8), %rdi
	call	parse_input
	testq	%rax, %rax
	je	.L262
	movq	%rax, %rdi
	call	dump_ast_program@PLT
.L262:
	movq	g_compilation_arena(%rip), %rdi
	movq	%r12, %rdx
	movq	%rbp, %rsi
	addq	$1, %rbx
	call	arena_rewind@PLT
	cmpq	152(%rsp), %rbx
	jb	.L260
	jmp	.L332
.L353:
	movl	$1, 92(%rsp)
	jmp	.L234
.L514:
	movq	280(%rsp), %rcx
	movq	stderr(%rip), %rdi
	leaq	.LC128(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L320
.L515:
	pushq	$0
	.cfi_def_cfa_offset 408
	movl	64(%rsp), %eax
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
	movl	80(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 440
	movl	92(%rsp), %eax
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
	movq	144(%rsp), %rsi
	call	run_gcc_multi
	addq	$64, %rsp
	.cfi_def_cfa_offset 400
	testl	%eax, %eax
	jne	.L329
.L328:
	xorl	%ebx, %ebx
	leaq	.LC133(%rip), %r12
	cmpq	$0, 280(%rsp)
	je	.L332
	movl	60(%rsp), %r13d
	movl	32(%rsp), %r14d
	jmp	.L331
.L337:
	testl	%r14d, %r14d
	jne	.L517
.L338:
	movq	%rbp, %rdi
	addq	$1, %rbx
	call	free@PLT
	cmpq	280(%rsp), %rbx
	jnb	.L332
.L331:
	movq	272(%rsp), %rax
	movq	(%rax,%rbx,8), %rbp
	testl	%r13d, %r13d
	jne	.L337
	movq	%rbp, %rdi
	call	unlink@PLT
	jmp	.L338
.L511:
	movq	80(%rsp), %rdi
	leaq	.LC27(%rip), %rsi
	call	fopen@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L316
	movl	24(%rsp), %r9d
	movl	48(%rsp), %ecx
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
	je	.L342
	testl	%ebp, %ebp
	je	.L332
.L342:
	movq	80(%rsp), %rsi
	leaq	.LC32(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.p2align 4,,10
	.p2align 3
.L270:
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
	je	.L273
	cmpq	%rax, %r13
	je	.L273
	subq	%r13, %rbp
.L274:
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
	jmp	.L271
.L273:
	movq	%r13, %rdi
	call	strlen@PLT
	movq	%rax, %rbp
	jmp	.L274
.L517:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rcx
	movq	%r12, %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L338
.L497:
	leaq	.LC41(%rip), %rax
	movq	%rax, 80(%rsp)
	jmp	.L281
.L498:
	movdqa	176(%rsp), %xmm2
	movq	192(%rsp), %rax
	cmpl	$0, 28(%rsp)
	movq	%rax, 320(%rsp)
	movaps	%xmm2, 304(%rsp)
	je	.L518
.L287:
	cmpq	$0, 152(%rsp)
	je	.L286
	xorl	%r12d, %r12d
	leaq	144(%rsp), %r14
	leaq	304(%rsp), %r15
	leaq	.LC120(%rip), %r13
.L288:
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
	jb	.L288
	jmp	.L286
.L510:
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
	movl	80(%rsp), %r13d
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
	leaq	.LC124(%rip), %rdi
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
	leaq	.LC125(%rip), %rsi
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
	movl	60(%rsp), %eax
	orl	%ebp, %eax
	je	.L311
	movq	stderr(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC126(%rip), %rdx
	call	__fprintf_chk@PLT
.L312:
	movq	%rbx, %rdi
	call	free@PLT
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%esi, %esi
	movq	%rsi, g_compilation_arena(%rip)
	jmp	.L257
.L493:
	movq	stderr(%rip), %rdi
	leaq	.LC75(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC18(%rip), %rbx
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC76(%rip), %rdx
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC77(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	0(%rbp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	leaq	.LC78(%rip), %rdx
	movl	$2, %ebp
	call	__fprintf_chk@PLT
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	xorl	%eax, %eax
	leaq	.LC89(%rip), %rdx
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
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	movq	stderr(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC103(%rip), %rdx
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
	movq	%rbx, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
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
	movq	g_compilation_arena(%rip), %rdi
	call	arena_free@PLT
	xorl	%r9d, %r9d
	movq	%r9, g_compilation_arena(%rip)
	jmp	.L257
.L354:
	xorl	%eax, %eax
	movl	%eax, 92(%rsp)
	jmp	.L234
.L311:
	movq	%rbx, %rdi
	call	unlink@PLT
	jmp	.L312
.L518:
	leaq	304(%rsp), %r15
	movq	80(%rsp), %rsi
	movq	%r15, %rdi
	call	vec_push@PLT
	jmp	.L287
.L355:
	movl	$1, 96(%rsp)
	jmp	.L234
.L333:
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	leaq	.LC131(%rip), %rdx
	leaq	.LC132(%rip), %rbp
	call	__fprintf_chk@PLT
	jmp	.L334
.L335:
	movq	272(%rsp), %rax
	movq	stderr(%rip), %rdi
	movq	%rbp, %rdx
	movl	$2, %esi
	movq	(%rax,%rbx,8), %rcx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__fprintf_chk@PLT
.L334:
	cmpq	280(%rsp), %rbx
	jb	.L335
	jmp	.L336
.L357:
	movl	$1, 100(%rsp)
	jmp	.L234
.L356:
	xorl	%eax, %eax
	movl	%eax, 96(%rsp)
	jmp	.L234
.L496:
	movq	%r13, %rdx
	movq	%rbx, %rsi
	leaq	.LC24(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L495:
	movq	%rbx, %rsi
	leaq	.LC118(%rip), %rdi
	call	dief@PLT
.L360:
	movl	$16, 24(%rsp)
	jmp	.L234
.L238:
	leaq	.LC54(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L239
	movl	$1, g_strict(%rip)
	xorl	%eax, %eax
	movl	%eax, g_extensions(%rip)
	jmp	.L234
.L359:
	xorl	%r14d, %r14d
	movl	$1, 8(%rsp)
	movl	%r14d, 48(%rsp)
	jmp	.L234
.L358:
	movl	$1, 8(%rsp)
	movl	$1, 48(%rsp)
	jmp	.L234
.L239:
	leaq	.LC55(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L241
	movl	$1, g_pedantic(%rip)
	jmp	.L234
.L266:
	leaq	.LC117(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L361:
	movl	$32, 24(%rsp)
	jmp	.L234
.L283:
	leaq	.LC119(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L378:
	leaq	.LC134(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L512:
	call	__stack_chk_fail@PLT
.L316:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	80(%rsp), %rsi
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	dief@PLT
.L241:
	leaq	.LC56(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L362
	leaq	.LC57(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L363
	leaq	.LC58(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L364
	leaq	.LC59(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L234
	leaq	.LC60(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L365
	leaq	.LC61(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L366
	leaq	.LC62(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L367
	leaq	.LC13(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L242
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L519
	movq	8(%rbp,%rbx), %rax
	movq	%rax, 80(%rsp)
	jmp	.L234
.L362:
	movl	$1, 64(%rsp)
	jmp	.L234
.L519:
	leaq	.LC63(%rip), %rdi
	call	dief@PLT
.L242:
	leaq	.LC64(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L244
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L520
	movq	8(%rbp,%rbx), %rbx
	leaq	.LC66(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L246
	leaq	.LC67(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L246
	leaq	.LC68(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L246
	leaq	.LC69(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L246
	leaq	.LC70(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L247
.L246:
	movl	$1, g_use_curses(%rip)
.L247:
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	3(%rax), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 104(%rsp)
	call	malloc@PLT
	movq	104(%rsp), %rsi
	testq	%rax, %rax
	movq	%rax, %r14
	je	.L521
	movq	%rsi, %rcx
	movq	%rax, %rdi
	movq	%rbx, %r9
	movl	$2, %edx
	leaq	.LC71(%rip), %r8
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	leaq	112(%rsp), %rax
	movq	%r14, %rsi
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L234
.L520:
	leaq	.LC65(%rip), %rdi
	call	dief@PLT
.L367:
	xorl	%r13d, %r13d
	movl	%r13d, 52(%rsp)
	jmp	.L234
.L244:
	leaq	.LC72(%rip), %rsi
	movq	%r14, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L249
	addl	$1, %r15d
	cmpl	%r15d, %r12d
	jle	.L522
	movq	8(%rbp,%rbx), %rdi
	call	sdup@PLT
	movq	%rax, %rsi
	leaq	112(%rsp), %rax
	movq	%rax, %rdi
	call	vec_push@PLT
	jmp	.L234
.L521:
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L522:
	leaq	.LC73(%rip), %rdi
	call	dief@PLT
.L249:
	cmpb	$45, (%r14)
	je	.L523
	leaq	144(%rsp), %rdi
	movq	%r14, %rsi
	call	vec_push@PLT
	jmp	.L234
.L366:
	movl	$1, 32(%rsp)
	jmp	.L234
.L364:
	movl	$1, 76(%rsp)
	jmp	.L234
.L363:
	movl	$1, 72(%rsp)
	jmp	.L234
.L365:
	movl	$1, 40(%rsp)
	jmp	.L234
.L523:
	movq	%r14, %rsi
	leaq	.LC74(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE83:
	.size	main, .-main
	.local	g_libb_dir
	.comm	g_libb_dir,4096,32
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC20:
	.quad	.LC2
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC40:
	.long	1
	.long	1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC129:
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
