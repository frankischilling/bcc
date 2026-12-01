	.file	"emitter.c"
	.text
	.p2align 4
	.type	loop_has_continue, @function
loop_has_continue:
.LFB81:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L13
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	.L5(%rip), %rdx
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
.L3:
	cmpl	$13, (%rbx)
	ja	.L16
	movl	(%rbx), %eax
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L5:
	.long	.L16-.L5
	.long	.L10-.L5
	.long	.L16-.L5
	.long	.L9-.L5
	.long	.L16-.L5
	.long	.L16-.L5
	.long	.L16-.L5
	.long	.L16-.L5
	.long	.L16-.L5
	.long	.L17-.L5
	.long	.L16-.L5
	.long	.L7-.L5
	.long	.L7-.L5
	.long	.L4-.L5
	.text
	.p2align 4,,10
	.p2align 3
.L7:
	movq	24(%rbx), %rbx
.L12:
	testq	%rbx, %rbx
	jne	.L3
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%eax, %eax
.L1:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	.cfi_restore_state
	movq	24(%rbx), %rdi
	call	loop_has_continue
	movl	%eax, %edx
	movl	$1, %eax
	testl	%edx, %edx
	jne	.L1
	movq	32(%rbx), %rdi
	call	loop_has_continue
	testl	%eax, %eax
	setne	%al
	movzbl	%al, %eax
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L10:
	movq	24(%rbx), %rbp
	testq	%rbp, %rbp
	je	.L16
	movq	16(%rbx), %r12
	xorl	%ebx, %ebx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L25:
	addq	$1, %rbx
	cmpq	%rbp, %rbx
	je	.L1
.L11:
	movq	(%r12,%rbx,8), %rdi
	call	loop_has_continue
	testl	%eax, %eax
	je	.L25
.L17:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	$1, %eax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	.cfi_restore_state
	movq	40(%rbx), %rbx
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L13:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	xorl	%eax, %eax
	ret
	.cfi_endproc
.LFE81:
	.size	loop_has_continue, .-loop_has_continue
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"static word __b_str%zu[] = {"
.LC1:
	.string	"0x%0*lx"
.LC2:
	.string	"};\n"
	.text
	.p2align 4
	.type	emit_string_pool, @function
emit_string_pool:
.LFB50:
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	cmpq	$0, 8+string_pool(%rip)
	movq	%rdi, (%rsp)
	je	.L26
	xorl	%r15d, %r15d
	.p2align 4,,10
	.p2align 3
.L37:
	leaq	string_pool(%rip), %rax
	movq	(%rsp), %rdi
	movq	%r15, %rcx
	movl	$2, %esi
	movq	(%rax), %rax
	cmpl	$16, current_word_bits(%rip)
	movl	$8, %r11d
	movq	(%rax,%r15,8), %rax
	movq	16(%rax), %r14
	movq	8(%rax), %rbp
	movl	$2, %eax
	cmovne	%r11, %rax
	xorl	%ebx, %ebx
	movq	%rax, %r12
	addq	%r14, %rax
	setc	%bl
	xorl	%edx, %edx
	divq	%r12
	leaq	.LC0(%rip), %rdx
	movq	%rax, 16(%rsp)
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	testq	%rbx, %rbx
	jne	.L31
	leal	(%r12,%r12), %esi
	xorl	%r13d, %r13d
	movq	%r15, 24(%rsp)
	movq	%rbp, %r15
	movl	%esi, 12(%rsp)
	movq	%r13, %rbp
	movq	%r14, %r13
	movq	16(%rsp), %r14
	movq	%r12, %rbx
	.p2align 4,,10
	.p2align 3
.L32:
	movq	%rbx, %rdx
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	subq	%r12, %rdx
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L47:
	movzbl	(%r15,%rdx), %eax
.L34:
	movzbl	%al, %eax
	addq	$1, %rdx
	salq	%cl, %rax
	addl	$8, %ecx
	orq	%rax, %r8
	cmpq	%rbx, %rdx
	je	.L46
.L35:
	cmpq	%r13, %rdx
	jb	.L47
	sete	%al
	sall	$2, %eax
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L46:
	testq	%rbp, %rbp
	je	.L36
	movq	(%rsp), %rsi
	movl	$44, %edi
	movq	%r8, 16(%rsp)
	call	fputc@PLT
	movq	16(%rsp), %r8
.L36:
	movl	12(%rsp), %ecx
	movq	(%rsp), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC1(%rip), %rdx
	addq	$1, %rbp
	addq	%r12, %rbx
	call	__fprintf_chk@PLT
	cmpq	%r14, %rbp
	jb	.L32
	movq	24(%rsp), %r15
.L31:
	movq	(%rsp), %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	addq	$1, %r15
	leaq	.LC2(%rip), %rdx
	call	__fprintf_chk@PLT
	cmpq	8+string_pool(%rip), %r15
	jb	.L37
.L26:
	addq	$40, %rsp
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
	.cfi_endproc
.LFE50:
	.size	emit_string_pool, .-emit_string_pool
	.p2align 4
	.type	source_function, @function
source_function:
.LFB56:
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
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	current_program(%rip), %rax
	testq	%rax, %rax
	je	.L49
	movq	8(%rax), %r12
	testq	%r12, %r12
	je	.L49
	movq	(%rax), %r13
	xorl	%ebx, %ebx
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L53:
	addq	$1, %rbx
	cmpq	%r12, %rbx
	je	.L49
.L54:
	movq	0(%r13,%rbx,8), %rax
	cmpl	$1, (%rax)
	jne	.L53
	movq	8(%rax), %rax
	movq	%rbp, %rsi
	movq	(%rax), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L53
.L57:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	$1, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L49:
	.cfi_restore_state
	movq	8+g_known_functions(%rip), %r12
	movq	g_known_functions(%rip), %r13
	xorl	%ebx, %ebx
	testq	%r12, %r12
	jne	.L55
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L66:
	addq	$1, %rbx
	cmpq	%r12, %rbx
	je	.L65
.L55:
	movq	0(%r13,%rbx,8), %rdi
	movq	%rbp, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L66
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L65:
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE56:
	.size	source_function, .-source_function
	.p2align 4
	.type	collect_cases, @function
collect_cases:
.LFB79:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L89
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	.L72(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
.L69:
	cmpl	$13, (%rbx)
	ja	.L67
	movl	(%rbx), %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L72:
	.long	.L67-.L72
	.long	.L76-.L72
	.long	.L67-.L72
	.long	.L75-.L72
	.long	.L74-.L72
	.long	.L67-.L72
	.long	.L67-.L72
	.long	.L67-.L72
	.long	.L67-.L72
	.long	.L67-.L72
	.long	.L67-.L72
	.long	.L74-.L72
	.long	.L67-.L72
	.long	.L71-.L72
	.text
	.p2align 4,,10
	.p2align 3
.L76:
	xorl	%ebp, %ebp
	cmpq	$0, 24(%rbx)
	je	.L67
.L77:
	movq	16(%rbx), %rax
	movq	%r12, %rsi
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_cases
	cmpq	24(%rbx), %rbp
	jb	.L77
.L67:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L74:
	.cfi_restore_state
	movq	24(%rbx), %rbx
.L78:
	testq	%rbx, %rbx
	jne	.L69
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L71:
	.cfi_restore_state
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	vec_push@PLT
	movq	40(%rbx), %rbx
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L75:
	movq	24(%rbx), %rdi
	movq	%r12, %rsi
	call	collect_cases
	movq	32(%rbx), %rbx
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L89:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	ret
	.cfi_endproc
.LFE79:
	.size	collect_cases, .-collect_cases
	.p2align 4
	.type	collect_function_labels, @function
collect_function_labels:
.LFB77:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L116
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.L98(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
.L95:
	cmpl	$13, (%rbx)
	ja	.L93
	movl	(%rbx), %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L98:
	.long	.L93-.L98
	.long	.L103-.L98
	.long	.L93-.L98
	.long	.L102-.L98
	.long	.L99-.L98
	.long	.L93-.L98
	.long	.L93-.L98
	.long	.L93-.L98
	.long	.L93-.L98
	.long	.L93-.L98
	.long	.L93-.L98
	.long	.L100-.L98
	.long	.L99-.L98
	.long	.L97-.L98
	.text
	.p2align 4,,10
	.p2align 3
.L103:
	xorl	%ebp, %ebp
	cmpq	$0, 24(%rbx)
	je	.L93
.L104:
	movq	16(%rbx), %rax
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_function_labels
	cmpq	24(%rbx), %rbp
	jb	.L104
.L93:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L99:
	.cfi_restore_state
	movq	24(%rbx), %rbx
.L105:
	testq	%rbx, %rbx
	jne	.L95
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L100:
	.cfi_restore_state
	movq	16(%rbx), %rsi
	leaq	function_labels(%rip), %rdi
	call	vec_push@PLT
	movq	24(%rbx), %rbx
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L97:
	movq	40(%rbx), %rbx
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L102:
	movq	24(%rbx), %rdi
	call	collect_function_labels
	movq	32(%rbx), %rbx
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L116:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	ret
	.cfi_endproc
.LFE77:
	.size	collect_function_labels, .-collect_function_labels
	.p2align 4
	.type	collect_function_autos, @function
collect_function_autos:
.LFB93:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L148
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	.L125(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
.L122:
	cmpl	$13, (%rbx)
	ja	.L120
	movl	(%rbx), %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L125:
	.long	.L120-.L125
	.long	.L131-.L125
	.long	.L130-.L125
	.long	.L129-.L125
	.long	.L127-.L125
	.long	.L120-.L125
	.long	.L120-.L125
	.long	.L120-.L125
	.long	.L120-.L125
	.long	.L120-.L125
	.long	.L120-.L125
	.long	.L127-.L125
	.long	.L127-.L125
	.long	.L124-.L125
	.text
	.p2align 4,,10
	.p2align 3
.L130:
	xorl	%ebp, %ebp
	cmpq	$0, 24(%rbx)
	je	.L120
	.p2align 4,,10
	.p2align 3
.L132:
	movq	16(%rbx), %rax
	movq	%r12, %rdi
	movq	(%rax,%rbp,8), %rsi
	addq	$1, %rbp
	call	vec_push@PLT
	cmpq	24(%rbx), %rbp
	jb	.L132
.L120:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L127:
	.cfi_restore_state
	movq	24(%rbx), %rbx
.L134:
	testq	%rbx, %rbx
	jne	.L122
	jmp	.L120
	.p2align 4,,10
	.p2align 3
.L124:
	movq	40(%rbx), %rbx
	jmp	.L134
	.p2align 4,,10
	.p2align 3
.L129:
	movq	24(%rbx), %rdi
	movq	%r12, %rsi
	call	collect_function_autos
	movq	32(%rbx), %rbx
	jmp	.L134
	.p2align 4,,10
	.p2align 3
.L131:
	xorl	%ebp, %ebp
	cmpq	$0, 24(%rbx)
	je	.L120
.L133:
	movq	16(%rbx), %rax
	movq	%r12, %rsi
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_function_autos
	cmpq	24(%rbx), %rbp
	jb	.L133
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L148:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	ret
	.cfi_endproc
.LFE93:
	.size	collect_function_autos, .-collect_function_autos
	.p2align 4
	.type	global_data_kind, @function
global_data_kind:
.LFB58:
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
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	movq	8+g_known_variables(%rip), %rax
	testq	%rax, %rax
	je	.L167
	movq	g_known_variables(%rip), %rbx
	xorl	%ebp, %ebp
	movl	$1, %r13d
	leaq	(%rbx,%rax,8), %r14
	.p2align 4,,10
	.p2align 3
.L154:
	movq	(%rbx), %rdi
	movq	%r12, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	cmove	%r13d, %ebp
	addq	$8, %rbx
	cmpq	%r14, %rbx
	jne	.L154
.L152:
	movq	current_program(%rip), %r13
	testq	%r13, %r13
	je	.L155
	movq	8(%r13), %r14
	xorl	%ebx, %ebx
	jmp	.L156
	.p2align 4,,10
	.p2align 3
.L157:
	addq	$1, %rbx
.L156:
	cmpq	%rbx, %r14
	je	.L155
	movq	0(%r13), %rax
	movq	(%rax,%rbx,8), %rax
	cmpl	$2, (%rax)
	jne	.L157
	movq	8(%rax), %rax
	movq	%r12, %rsi
	movq	16(%rax), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L157
.L158:
	movl	$1, %ebp
	jmp	.L151
	.p2align 4,,10
	.p2align 3
.L155:
	movq	%r12, %rdi
	call	source_function
	testl	%eax, %eax
	je	.L160
.L162:
	xorl	%ebp, %ebp
.L151:
	addq	$8, %rsp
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
	.p2align 4,,10
	.p2align 3
.L160:
	.cfi_restore_state
	movq	%r12, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	je	.L170
	testb	$1, %bpl
	je	.L162
.L170:
	movq	current_program(%rip), %r13
	testq	%r13, %r13
	je	.L151
	movq	8(%r13), %r14
	xorl	%ebx, %ebx
	jmp	.L164
	.p2align 4,,10
	.p2align 3
.L165:
	addq	$1, %rbx
.L164:
	cmpq	%rbx, %r14
	je	.L151
	movq	0(%r13), %rax
	movq	(%rax,%rbx,8), %rax
	cmpl	$3, (%rax)
	jne	.L165
	movq	8(%rax), %r15
	movq	%r12, %rsi
	movq	16(%r15), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L165
	movl	8(%r15), %eax
	movl	$2, %ebp
	testl	%eax, %eax
	jne	.L151
	jmp	.L158
.L167:
	xorl	%ebp, %ebp
	jmp	.L152
	.cfi_endproc
.LFE58:
	.size	global_data_kind, .-global_data_kind
	.section	.rodata.str1.1
.LC3:
	.string	"argv"
	.text
	.p2align 4
	.type	predefined_argv, @function
predefined_argv:
.LFB57:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC3(%rip), %rsi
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
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	xorl	%ebx, %ebx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L215
.L185:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%ebx, %eax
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
.L215:
	.cfi_restore_state
	movq	%rbp, %rdi
	movl	%eax, %ebx
	call	source_function
	testl	%eax, %eax
	jne	.L185
	movq	8+g_known_variables(%rip), %r13
	testq	%r13, %r13
	je	.L187
	movq	g_known_variables(%rip), %r14
	xorl	%r12d, %r12d
	.p2align 4,,10
	.p2align 3
.L188:
	movq	(%r14,%r12,8), %rdi
	movq	%rbp, %rsi
	call	strcmp@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L185
	addq	$1, %r12
	cmpq	%r13, %r12
	jne	.L188
.L187:
	movq	current_program(%rip), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L195
	movq	8(%rax), %rax
	xorl	%r12d, %r12d
	movq	%rax, (%rsp)
	.p2align 4,,10
	.p2align 3
.L189:
	cmpq	%r12, (%rsp)
	je	.L195
	movq	8(%rsp), %rax
	movq	(%rax), %rax
	movq	(%rax,%r12,8), %rax
	movl	(%rax), %edx
	cmpl	$2, %edx
	je	.L216
	testl	%edx, %edx
	jne	.L191
	movq	8(%rax), %rax
	movq	24(%rax), %r13
	testq	%r13, %r13
	je	.L191
	movq	16(%rax), %r14
	xorl	%r15d, %r15d
	.p2align 4,,10
	.p2align 3
.L192:
	movq	(%r14,%r15,8), %rax
	movq	%rbp, %rsi
	movq	(%rax), %rdi
	call	strcmp@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L185
	addq	$1, %r15
	cmpq	%r13, %r15
	jne	.L192
.L191:
	addq	$1, %r12
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L216:
	movq	8(%rax), %rax
	movq	%rbp, %rsi
	movq	16(%rax), %rdi
	call	strcmp@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L185
	addq	$1, %r12
	jmp	.L189
.L195:
	movl	$1, %ebx
	jmp	.L185
	.cfi_endproc
.LFE57:
	.size	predefined_argv, .-predefined_argv
	.p2align 4
	.type	get_string_id, @function
get_string_id:
.LFB49:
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
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	8+string_pool(%rip), %rcx
	testq	%rcx, %rcx
	je	.L218
	movq	string_pool(%rip), %rsi
	xorl	%eax, %eax
	jmp	.L221
	.p2align 4,,10
	.p2align 3
.L219:
	addq	$1, %rax
	cmpq	%rcx, %rax
	je	.L218
.L221:
	movq	(%rsi,%rax,8), %rdx
	cmpq	%rbx, (%rdx)
	jne	.L219
	movl	24(%rdx), %eax
	addq	$8, %rsp
	.cfi_remember_state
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
	.p2align 4,,10
	.p2align 3
.L218:
	.cfi_restore_state
	leaq	1(%rbp), %r13
	movl	$32, %edi
	call	xmalloc@PLT
	movq	%r13, %rdi
	movq	%rax, %r12
	call	xmalloc@PLT
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	%rbx, (%r12)
	movq	%r12, %rsi
	leaq	string_pool(%rip), %rdi
	movq	%rax, 8(%r12)
	movq	8+string_pool(%rip), %rax
	movq	%rbp, 16(%r12)
	movl	%eax, 24(%r12)
	call	vec_push@PLT
	movl	24(%r12), %eax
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
	.cfi_endproc
.LFE49:
	.size	get_string_id, .-get_string_id
	.p2align 4
	.type	collect_strings_expr, @function
collect_strings_expr:
.LFB68:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L265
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
	leaq	.L232(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
.L229:
	cmpl	$10, (%rbx)
	ja	.L227
	movl	(%rbx), %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L232:
	.long	.L227-.L232
	.long	.L240-.L232
	.long	.L227-.L232
	.long	.L239-.L232
	.long	.L231-.L232
	.long	.L269-.L232
	.long	.L269-.L232
	.long	.L268-.L232
	.long	.L268-.L232
	.long	.L233-.L232
	.long	.L231-.L232
	.text
	.p2align 4,,10
	.p2align 3
.L231:
	movq	48(%rbx), %rdi
	call	collect_strings_expr
.L269:
	movq	56(%rbx), %rbx
.L248:
	testq	%rbx, %rbx
	jne	.L229
.L227:
	addq	$8, %rsp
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
.L233:
	.cfi_restore_state
	movq	48(%rbx), %rdi
	call	collect_strings_expr
.L268:
	movq	56(%rbx), %rdi
	call	collect_strings_expr
	movq	64(%rbx), %rbx
	jmp	.L248
	.p2align 4,,10
	.p2align 3
.L239:
	movl	g_strict(%rip), %edx
	movq	48(%rbx), %rdi
	testl	%edx, %edx
	jne	.L271
.L241:
	call	collect_strings_expr
	cmpq	$0, 64(%rbx)
	je	.L227
	xorl	%ebp, %ebp
.L247:
	movq	56(%rbx), %rax
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_strings_expr
	cmpq	64(%rbx), %rbp
	jb	.L247
	addq	$8, %rsp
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
.L240:
	.cfi_restore_state
	movq	40(%rbx), %rsi
	movq	48(%rbx), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	jmp	get_string_id
	.p2align 4,,10
	.p2align 3
.L271:
	.cfi_restore_state
	movl	28(%rbx), %eax
	testl	%eax, %eax
	jne	.L241
	cmpl	$2, (%rdi)
	jne	.L241
	movq	48(%rdi), %r13
	movq	%r13, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	je	.L242
.L270:
	movq	48(%rbx), %rdi
	jmp	.L241
	.p2align 4,,10
	.p2align 3
.L265:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
.L242:
	.cfi_def_cfa_offset 64
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%r13, %rdi
	call	source_function
	movl	%eax, %r12d
	testl	%eax, %eax
	jne	.L270
	movq	8+external_calls(%rip), %rax
	testq	%rax, %rax
	je	.L244
	movq	external_calls(%rip), %rbp
	movl	$1, %r14d
	leaq	0(%rbp,%rax,8), %r15
.L246:
	movq	0(%rbp), %rdi
	movq	%r13, %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	cmove	%r14d, %r12d
	addq	$8, %rbp
	cmpq	%r15, %rbp
	jne	.L246
	testl	%r12d, %r12d
	jne	.L270
.L244:
	movq	%r13, %rdi
	call	sdup@PLT
	leaq	external_calls(%rip), %rdi
	movq	%rax, %rsi
	call	vec_push@PLT
	jmp	.L270
	.cfi_endproc
.LFE68:
	.size	collect_strings_expr, .-collect_strings_expr
	.p2align 4
	.type	collect_strings_init, @function
collect_strings_init:
.LFB69:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L281
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	(%rdi), %eax
	testl	%eax, %eax
	je	.L284
	cmpl	$1, %eax
	je	.L285
.L272:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L284:
	.cfi_restore_state
	movq	16(%rdi), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
	jmp	collect_strings_expr
	.p2align 4,,10
	.p2align 3
.L285:
	.cfi_restore_state
	cmpq	$0, 24(%rdi)
	je	.L272
	xorl	%ebp, %ebp
.L275:
	movq	16(%rbx), %rax
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_strings_init
	cmpq	24(%rbx), %rbp
	jb	.L275
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L281:
	.cfi_restore 3
	.cfi_restore 6
	ret
	.cfi_endproc
.LFE69:
	.size	collect_strings_init, .-collect_strings_init
	.p2align 4
	.type	collect_strings_stmt, @function
collect_strings_stmt:
.LFB70:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L310
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.L291(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
.L288:
	cmpl	$13, (%rbx)
	ja	.L286
	movl	(%rbx), %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L291:
	.long	.L286-.L291
	.long	.L299-.L291
	.long	.L286-.L291
	.long	.L298-.L291
	.long	.L292-.L291
	.long	.L295-.L291
	.long	.L295-.L291
	.long	.L286-.L291
	.long	.L286-.L291
	.long	.L286-.L291
	.long	.L295-.L291
	.long	.L293-.L291
	.long	.L292-.L291
	.long	.L290-.L291
	.text
	.p2align 4,,10
	.p2align 3
.L295:
	movq	16(%rbx), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
	jmp	collect_strings_expr
	.p2align 4,,10
	.p2align 3
.L299:
	.cfi_restore_state
	cmpq	$0, 24(%rbx)
	je	.L286
	xorl	%ebp, %ebp
.L300:
	movq	16(%rbx), %rax
	movq	(%rax,%rbp,8), %rdi
	addq	$1, %rbp
	call	collect_strings_stmt
	cmpq	24(%rbx), %rbp
	jb	.L300
.L286:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L292:
	.cfi_restore_state
	movq	16(%rbx), %rdi
	call	collect_strings_expr
	movq	24(%rbx), %rbx
.L301:
	testq	%rbx, %rbx
	jne	.L288
	jmp	.L286
	.p2align 4,,10
	.p2align 3
.L290:
	movq	40(%rbx), %rbx
	jmp	.L301
	.p2align 4,,10
	.p2align 3
.L298:
	movq	16(%rbx), %rdi
	call	collect_strings_expr
	movq	24(%rbx), %rdi
	call	collect_strings_stmt
	movq	32(%rbx), %rbx
	jmp	.L301
	.p2align 4,,10
	.p2align 3
.L293:
	movq	24(%rbx), %rbx
	jmp	.L301
	.p2align 4,,10
	.p2align 3
.L310:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	ret
	.cfi_endproc
.LFE70:
	.size	collect_strings_stmt, .-collect_strings_stmt
	.p2align 4
	.type	collect_strings_program, @function
collect_strings_program:
.LFB71:
	.cfi_startproc
	cmpq	$0, 8(%rdi)
	je	.L323
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	xorl	%ebx, %ebx
	jmp	.L320
	.p2align 4,,10
	.p2align 3
.L316:
	addq	$1, %rbx
	cmpq	8(%rbp), %rbx
	jnb	.L326
.L320:
	movq	0(%rbp), %rax
	movq	(%rax,%rbx,8), %rdx
	movl	(%rdx), %eax
	cmpl	$1, %eax
	je	.L327
	cmpl	$2, %eax
	je	.L328
	testl	%eax, %eax
	jne	.L316
	movq	8(%rdx), %rdi
	addq	$1, %rbx
	call	collect_strings_stmt
	cmpq	8(%rbp), %rbx
	jb	.L320
.L326:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L327:
	.cfi_restore_state
	movq	8(%rdx), %rax
	movq	32(%rax), %rdi
	call	collect_strings_stmt
	jmp	.L316
	.p2align 4,,10
	.p2align 3
.L328:
	movq	8(%rdx), %r12
	movq	56(%r12), %rdi
	call	collect_strings_init
	movq	32(%r12), %rdi
	testq	%rdi, %rdi
	je	.L316
	call	collect_strings_expr
	jmp	.L316
	.p2align 4,,10
	.p2align 3
.L323:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	ret
	.cfi_endproc
.LFE71:
	.size	collect_strings_program, .-collect_strings_program
	.section	.rodata.str1.1
.LC4:
	.string	"auto"
.LC5:
	.string	"__empty"
.LC6:
	.string	"__bcc_bs_"
.LC7:
	.string	"identifier is too long"
.LC8:
	.string	"%02x"
.LC9:
	.string	"%02X"
.LC10:
	.string	"_%02X"
.LC11:
	.string	"__bcc_"
.LC12:
	.string	"__bcc_user_%c_%s"
.LC13:
	.string	"%s_%d"
.LC14:
	.string	"__bcc_keyword_%s"
	.text
	.p2align 4
	.type	get_mangled_name, @function
get_mangled_name:
.LFB59:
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	testq	%rdi, %rdi
	je	.L374
	movq	8+name_map(%rip), %r13
	movq	%rdi, %rbp
	testq	%r13, %r13
	je	.L331
	movq	name_map(%rip), %r14
	xorl	%ebx, %ebx
	jmp	.L333
	.p2align 4,,10
	.p2align 3
.L332:
	addq	$1, %rbx
	cmpq	%r13, %rbx
	je	.L331
.L333:
	movq	(%r14,%rbx,8), %r12
	movq	%rbp, %rsi
	movq	(%r12), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L332
	movq	8(%r12), %r13
.L329:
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
.L331:
	.cfi_restore_state
	cmpb	$0, 0(%rbp)
	je	.L404
	movq	%rbp, %rdi
	call	strlen@PLT
	movl	$8, %esi
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	strchr@PLT
	testq	%rax, %rax
	je	.L405
.L336:
	movabsq	$9223372036854775802, %rax
	cmpq	%rbx, %rax
	jb	.L406
	leaq	10(%rbx,%rbx), %r13
	movq	%r13, %rdi
	call	xmalloc@PLT
	movq	%rax, %r14
	movabsq	$8314312742553149279, %rax
	movq	%rax, (%r14)
	movb	$95, 8(%r14)
	testq	%rbx, %rbx
	je	.L335
	leaq	-1(%r14,%r13), %r15
	movq	%rbp, %r12
	leaq	9(%r14), %rbx
	leaq	.LC8(%rip), %r13
	.p2align 4,,10
	.p2align 3
.L340:
	movzbl	(%r12), %r8d
	movq	%rbx, %rdi
	movq	%r13, %rcx
	movl	$2, %esi
	movq	$-1, %rdx
	xorl	%eax, %eax
	addq	$2, %rbx
	addq	$1, %r12
	call	__sprintf_chk@PLT
	cmpq	%rbx, %r15
	jne	.L340
.L335:
	movl	g_strict(%rip), %edx
	testl	%edx, %edx
	jne	.L359
	movq	%rbp, %rdi
	call	source_function
	testl	%eax, %eax
	je	.L407
.L359:
	movq	%r14, %rdi
	call	strlen@PLT
	leaq	14(%rax), %rdi
	call	xmalloc@PLT
	movl	$98, %r8d
	movq	%rax, %r13
	movl	g_strict(%rip), %eax
	testl	%eax, %eax
	je	.L408
.L358:
	xorl	%eax, %eax
	movq	%r14, %r9
	leaq	.LC12(%rip), %rcx
	movq	%r13, %rdi
	movq	$-1, %rdx
	movl	$2, %esi
	call	__sprintf_chk@PLT
	cmpq	$0, g_compilation_arena(%rip)
	je	.L409
.L360:
	leaq	8+c_keywords(%rip), %rbx
	leaq	.LC4(%rip), %rsi
	jmp	.L363
	.p2align 4,,10
	.p2align 3
.L410:
	movq	(%rbx), %rsi
	addq	$8, %rbx
	testq	%rsi, %rsi
	je	.L364
.L363:
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L410
	movq	%r13, %rdi
	call	strlen@PLT
	leaq	15(%rax), %rdi
	call	xmalloc@PLT
	movq	%r13, %r8
	movl	$2, %esi
	leaq	.LC14(%rip), %rcx
	movq	%rax, %rdi
	movq	%rax, %rbx
	movq	$-1, %rdx
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	cmpq	$0, g_compilation_arena(%rip)
	je	.L411
.L373:
	movq	%rbx, %r13
	.p2align 4,,10
	.p2align 3
.L364:
	movq	8+name_map(%rip), %r12
	leaq	name_map(%rip), %rax
	movq	%rax, (%rsp)
	testq	%r12, %r12
	je	.L365
	movq	name_map(%rip), %r14
	xorl	%ebx, %ebx
	jmp	.L367
	.p2align 4,,10
	.p2align 3
.L413:
	addq	$1, %rbx
	cmpq	%rbx, %r12
	je	.L412
.L367:
	movq	(%r14,%rbx,8), %rax
	movq	%r13, %rsi
	movq	8(%rax), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L413
	movq	%r13, %rdi
	call	strlen@PLT
	leaq	16(%rax), %rdi
	call	xmalloc@PLT
	movl	$2, %r9d
	movq	%rax, %r12
	leaq	name_map(%rip), %rax
	movq	%rax, (%rsp)
	.p2align 4,,10
	.p2align 3
.L369:
	leal	1(%r9), %eax
	movq	%r13, %r8
	movl	$2, %esi
	movq	%r12, %rdi
	movl	%eax, 12(%rsp)
	leaq	.LC13(%rip), %rcx
	movq	$-1, %rdx
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	movq	8+name_map(%rip), %rbx
	testq	%rbx, %rbx
	je	.L368
	movq	(%rsp), %rax
	xorl	%r15d, %r15d
	movq	(%rax), %r14
	jmp	.L370
	.p2align 4,,10
	.p2align 3
.L414:
	addq	$1, %r15
	cmpq	%r15, %rbx
	je	.L368
.L370:
	movq	(%r14,%r15,8), %rax
	movq	%r12, %rsi
	movq	8(%rax), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L414
	movl	12(%rsp), %r9d
	jmp	.L369
	.p2align 4,,10
	.p2align 3
.L412:
	leaq	name_map(%rip), %rax
	movq	%rax, (%rsp)
.L365:
	movl	$16, %edi
	call	xmalloc@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	sdup@PLT
	movq	%r13, 8(%rbx)
	movq	(%rsp), %rdi
	movq	%rbx, %rsi
	movq	%rax, (%rbx)
	call	vec_push@PLT
	jmp	.L329
.L405:
	movl	$9, %edx
	leaq	.LC6(%rip), %rsi
	movq	%rbp, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	je	.L336
	leaq	16(,%rbx,4), %rdi
	call	xmalloc@PLT
	movq	%rax, %r14
	movzbl	0(%rbp), %eax
	leal	-65(%rax), %edx
	cmpb	$57, %dl
	ja	.L341
	movabsq	$288230372997595135, %rcx
	btq	%rdx, %rcx
	jnc	.L341
	movb	%al, (%r14)
	leaq	1(%r14), %r15
.L345:
	leaq	1(%rbp), %r12
	leaq	0(%rbp,%rbx), %r9
	movabsq	$288230372997595135, %r13
	cmpq	$1, %rbx
	ja	.L355
	jmp	.L347
	.p2align 4,,10
	.p2align 3
.L348:
	leal	-65(%r8), %eax
	cmpb	$57, %al
	ja	.L351
	btq	%rax, %r13
	jnc	.L351
.L349:
	movb	%r8b, (%r15)
	addq	$1, %r15
.L354:
	addq	$1, %r12
	cmpq	%r12, %r9
	je	.L347
.L355:
	movzbl	(%r12), %r8d
	cmpb	$57, %r8b
	jg	.L348
	cmpb	$47, %r8b
	jg	.L349
	cmpb	$46, %r8b
	jne	.L351
	movb	$95, (%r15)
	addq	$1, %r15
	jmp	.L354
.L407:
	movq	%rbp, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	jne	.L359
	movl	$6, %edx
	leaq	.LC11(%rip), %rsi
	movq	%rbp, %rdi
	movq	%r14, %r13
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L360
	jmp	.L359
	.p2align 4,,10
	.p2align 3
.L404:
	leaq	.LC5(%rip), %rdi
	call	sdup@PLT
	movq	%rax, %r14
	jmp	.L335
	.p2align 4,,10
	.p2align 3
.L368:
	cmpq	$0, g_compilation_arena(%rip)
	je	.L415
.L371:
	movq	%r12, %r13
	jmp	.L365
	.p2align 4,,10
	.p2align 3
.L408:
	movq	%rbp, %rdi
	call	source_function
	movl	$102, %r8d
	testl	%eax, %eax
	jne	.L358
	movq	%rbp, %rdi
	call	b_library_function@PLT
	cmpl	$1, %eax
	sbbl	%r8d, %r8d
	andl	$6, %r8d
	addl	$114, %r8d
	jmp	.L358
.L374:
	xorl	%r13d, %r13d
	jmp	.L329
.L409:
	movq	%r14, %rdi
	call	free@PLT
	jmp	.L360
.L351:
	movq	%r15, %rdi
	leaq	.LC10(%rip), %rcx
	xorl	%eax, %eax
	movq	%r9, (%rsp)
	movq	$-1, %rdx
	movl	$2, %esi
	addq	$3, %r15
	call	__sprintf_chk@PLT
	movq	(%rsp), %r9
	jmp	.L354
.L415:
	movq	%r13, %rdi
	call	free@PLT
	jmp	.L371
.L347:
	movb	$0, (%r15)
	jmp	.L335
.L411:
	movq	%r13, %rdi
	call	free@PLT
	jmp	.L373
.L341:
	movb	$95, (%r14)
	movzbl	0(%rbp), %r8d
	cmpb	$46, %r8b
	jne	.L416
	movb	$95, 1(%r14)
	leaq	2(%r14), %r15
	jmp	.L345
.L416:
	leaq	1(%r14), %rdi
	movl	$2, %esi
	leaq	3(%r14), %r15
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rcx
	movq	$-1, %rdx
	call	__sprintf_chk@PLT
	jmp	.L345
.L406:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
	.cfi_endproc
.LFE59:
	.size	get_mangled_name, .-get_mangled_name
	.section	.rodata.str1.1
.LC15:
	.string	"main"
.LC16:
	.string	"__b_user_main"
.LC17:
	.string	"__bcc_body_"
	.text
	.p2align 4
	.type	emit_function_body_name, @function
emit_function_body_name:
.LFB62:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	leaq	.LC15(%rip), %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movq	%rbp, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	strcmp@PLT
	movq	%rbx, %rcx
	testl	%eax, %eax
	jne	.L418
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	$13, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 16
	leaq	.LC16(%rip), %rdi
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L418:
	.cfi_restore_state
	movl	$1, %esi
	movl	$11, %edx
	leaq	.LC17(%rip), %rdi
	call	fwrite@PLT
	movq	%rbp, %rdi
	call	get_mangled_name
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rsi
	movq	%rax, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fputs@PLT
	.cfi_endproc
.LFE62:
	.size	emit_function_body_name, .-emit_function_body_name
	.section	.rodata.str1.1
.LC18:
	.string	"extern word "
.LC19:
	.string	"[];\n"
.LC20:
	.string	"word "
.LC21:
	.string	"[1];\n"
.LC22:
	.string	"static word "
.LC23:
	.string	"void"
.LC24:
	.string	");\n"
	.text
	.p2align 4
	.type	emit_function_prototypes, @function
emit_function_prototypes:
.LFB99:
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
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	cmpq	$0, 8+external_calls(%rip)
	je	.L421
	xorl	%ebp, %ebp
	leaq	.LC18(%rip), %r15
	leaq	external_calls(%rip), %r14
	leaq	.LC19(%rip), %r13
	.p2align 4,,10
	.p2align 3
.L423:
	movq	%r15, %rdi
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movq	(%r14), %rax
	movq	(%rax,%rbp,8), %rdi
	testq	%rdi, %rdi
	je	.L422
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L422:
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addq	$1, %rbp
	cmpq	8+external_calls(%rip), %rbp
	jb	.L423
.L421:
	cmpq	$0, 8+g_known_functions(%rip)
	je	.L432
	movl	$0, 12(%rsp)
	movq	$0, (%rsp)
	.p2align 4,,10
	.p2align 3
.L430:
	leaq	g_known_functions(%rip), %rax
	movq	(%rsp), %rdx
	movq	8(%r12), %r13
	movq	(%rax), %rax
	movq	(%r12), %r14
	movq	(%rax,%rdx,8), %rbp
	testq	%r13, %r13
	je	.L425
	xorl	%r15d, %r15d
	jmp	.L428
	.p2align 4,,10
	.p2align 3
.L426:
	addq	$1, %r15
	cmpq	%r15, %r13
	je	.L425
.L428:
	movq	(%r14,%r15,8), %rax
	cmpl	$1, (%rax)
	jne	.L426
	movq	8(%rax), %rax
	movq	%rbp, %rsi
	movq	(%rax), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L426
.L427:
	addq	$1, (%rsp)
	movq	(%rsp), %rax
	cmpq	8+g_known_functions(%rip), %rax
	jb	.L430
	movl	12(%rsp), %eax
	testl	%eax, %eax
	je	.L432
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
.L432:
	cmpq	$0, 8(%r12)
	je	.L420
	xorl	%r13d, %r13d
	leaq	.LC20(%rip), %r15
	leaq	.LC21(%rip), %r14
	jmp	.L436
	.p2align 4,,10
	.p2align 3
.L434:
	addq	$1, %r13
	cmpq	8(%r12), %r13
	jnb	.L420
.L436:
	movq	(%r12), %rax
	movq	(%rax,%r13,8), %rax
	cmpl	$1, (%rax)
	jne	.L434
	movq	8(%rax), %rbp
	movq	%r15, %rdi
	movq	%rbx, %rcx
	movl	$5, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movq	0(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L435
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L435:
	movq	%rbx, %rcx
	movl	$5, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	addq	$1, %r13
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC22(%rip), %rdi
	call	fwrite@PLT
	movq	0(%rbp), %rsi
	movq	%rbx, %rdi
	call	emit_function_body_name
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC23(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC24(%rip), %rdi
	call	fwrite@PLT
	cmpq	8(%r12), %r13
	jb	.L436
.L420:
	addq	$24, %rsp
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
.L425:
	.cfi_restore_state
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC18(%rip), %rdi
	call	fwrite@PLT
	testq	%rbp, %rbp
	je	.L429
	movq	%rbp, %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L429:
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC19(%rip), %rdi
	call	fwrite@PLT
	movl	$1, 12(%rsp)
	jmp	.L427
	.cfi_endproc
.LFE99:
	.size	emit_function_prototypes, .-emit_function_prototypes
	.section	.rodata.str1.1
.LC25:
	.string	"b_%s"
	.text
	.p2align 4
	.type	emit_function_name, @function
emit_function_name:
.LFB64:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	leaq	.LC15(%rip), %rsi
	movq	%rbx, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L461
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rcx
	movl	$13, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 16
	leaq	.LC16(%rip), %rdi
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L461:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	je	.L462
	movq	%rbx, %rdi
	call	source_function
	testl	%eax, %eax
	je	.L467
.L462:
	movq	%rbx, %rdi
	call	get_mangled_name
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fputs@PLT
	.p2align 4,,10
	.p2align 3
.L467:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rcx
	movq	%rbp, %rdi
	movl	$2, %esi
	popq	%rbx
	.cfi_def_cfa_offset 16
	leaq	.LC25(%rip), %rdx
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	__fprintf_chk@PLT
	.cfi_endproc
.LFE64:
	.size	emit_function_name, .-emit_function_name
	.p2align 4
	.type	edge_words_total.part.0.isra.0, @function
edge_words_total.part.0.isra.0:
.LFB116:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movl	$1, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	testq	%rsi, %rsi
	cmovne	%rsi, %r13
	je	.L472
	movq	%rdi, %r12
	movq	%rsi, %rbp
	xorl	%ebx, %ebx
.L471:
	movq	(%r12,%rbx,8), %rax
	testq	%rax, %rax
	je	.L470
	cmpl	$1, (%rax)
	je	.L478
.L470:
	addq	$1, %rbx
	cmpq	%rbp, %rbx
	jne	.L471
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%r13, %rax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L478:
	.cfi_restore_state
	movq	24(%rax), %rsi
	movq	16(%rax), %rdi
	call	edge_words_total.part.0.isra.0
	addq	%rax, %r13
	jmp	.L470
	.p2align 4,,10
	.p2align 3
.L472:
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	movl	$1, %r13d
	popq	%rbx
	.cfi_def_cfa_offset 32
	movq	%r13, %rax
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE116:
	.size	edge_words_total.part.0.isra.0, .-edge_words_total.part.0.isra.0
	.section	.rodata.str1.1
.LC26:
	.string	"  "
	.text
	.p2align 4
	.globl	emit_indent
	.type	emit_indent, @function
emit_indent:
.LFB73:
	.cfi_startproc
	endbr64
	testl	%esi, %esi
	jle	.L484
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	.LC26(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	xorl	%ebx, %ebx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	.p2align 4,,10
	.p2align 3
.L481:
	movq	%r12, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %ebp
	jne	.L481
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
	.p2align 4,,10
	.p2align 3
.L484:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	ret
	.cfi_endproc
.LFE73:
	.size	emit_indent, .-emit_indent
	.section	.rodata.str1.1
.LC27:
	.string	"#line %d \"%s\"\n"
	.text
	.p2align 4
	.globl	emit_line_directive
	.type	emit_line_directive, @function
emit_line_directive:
.LFB74:
	.cfi_startproc
	endbr64
	movl	g_no_line(%rip), %eax
	testl	%eax, %eax
	jne	.L487
	testq	%rdx, %rdx
	jne	.L495
.L487:
	ret
	.p2align 4,,10
	.p2align 3
.L495:
	movq	%rdx, %r8
	movl	%esi, %ecx
	leaq	.LC27(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	jmp	__fprintf_chk@PLT
	.cfi_endproc
.LFE74:
	.size	emit_line_directive, .-emit_line_directive
	.section	.rodata.str1.1
.LC28:
	.string	"\\n"
.LC29:
	.string	"\\t"
.LC30:
	.string	"\\%03o"
	.text
	.p2align 4
	.globl	emit_c_string
	.type	emit_c_string, @function
emit_c_string:
.LFB75:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	leaq	.LC28(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	leaq	.LC30(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rsi, %rbp
	movq	%rdi, %rsi
	movl	$34, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	call	fputc@PLT
	movzbl	0(%rbp), %ebx
	testb	%bl, %bl
	jne	.L497
	jmp	.L504
	.p2align 4,,10
	.p2align 3
.L512:
	movq	%r13, %rdx
	movl	$2, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
.L500:
	movzbl	1(%rbp), %ebx
	addq	$1, %rbp
	testb	%bl, %bl
	je	.L504
.L497:
	cmpb	$92, %bl
	je	.L505
	cmpb	$34, %bl
	je	.L505
	cmpb	$10, %bl
	je	.L510
	cmpb	$9, %bl
	je	.L511
	movzbl	%bl, %ecx
	cmpb	$31, %bl
	jbe	.L512
	movq	%r12, %rsi
	movl	%ecx, %edi
	addq	$1, %rbp
	call	fputc@PLT
	movzbl	0(%rbp), %ebx
	testb	%bl, %bl
	jne	.L497
.L504:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%r12, %rsi
	popq	%rbp
	.cfi_def_cfa_offset 32
	movl	$34, %edi
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	jmp	fputc@PLT
	.p2align 4,,10
	.p2align 3
.L505:
	.cfi_restore_state
	movq	%r12, %rsi
	movl	$92, %edi
	call	fputc@PLT
	movzbl	%bl, %edi
	movq	%r12, %rsi
	call	fputc@PLT
	jmp	.L500
	.p2align 4,,10
	.p2align 3
.L510:
	movq	%r12, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	call	fwrite@PLT
	jmp	.L500
	.p2align 4,,10
	.p2align 3
.L511:
	movq	%r12, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC29(%rip), %rdi
	call	fwrite@PLT
	jmp	.L500
	.cfi_endproc
.LFE75:
	.size	emit_c_string, .-emit_c_string
	.section	.rodata.str1.1
.LC31:
	.string	"B_ADDR(*__bcc_binding_cell("
.LC32:
	.string	"))"
.LC33:
	.string	"B_ADDR("
.LC34:
	.string	"b_argv_vector"
.LC35:
	.string	"__b_external_%s"
.LC36:
	.string	"[0]"
	.text
	.p2align 4
	.type	emit_ival_expr.part.0, @function
emit_ival_expr.part.0:
.LFB111:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	48(%rsi), %rdi
	movq	%rsi, %rbx
	call	b_library_function@PLT
	testl	%eax, %eax
	je	.L514
	movq	48(%rbx), %rdi
	call	predefined_argv
	testl	%eax, %eax
	je	.L531
.L514:
	leaq	.LC33(%rip), %rdi
	movq	%rbp, %rcx
	movl	$7, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movq	48(%rbx), %r12
	movq	%r12, %rdi
	call	predefined_argv
	testl	%eax, %eax
	jne	.L532
	movq	%r12, %rdi
	call	global_data_kind
	cmpl	$2, %eax
	je	.L533
	movq	48(%rbx), %r12
	testq	%r12, %r12
	je	.L518
	movq	%r12, %rdi
	call	get_mangled_name
	movq	%rbp, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movq	48(%rbx), %r12
.L518:
	movq	%r12, %rdi
	call	source_function
	testl	%eax, %eax
	je	.L519
.L520:
	movq	%rbp, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	call	fwrite@PLT
	jmp	.L516
	.p2align 4,,10
	.p2align 3
.L532:
	movq	%rbp, %rcx
	movl	$13, %edx
	movl	$1, %esi
	leaq	.LC34(%rip), %rdi
	call	fwrite@PLT
.L516:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rsi
	movl	$41, %edi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	fputc@PLT
	.p2align 4,,10
	.p2align 3
.L531:
	.cfi_restore_state
	movq	%rbp, %rcx
	movl	$27, %edx
	movl	$1, %esi
	leaq	.LC31(%rip), %rdi
	call	fwrite@PLT
	movq	48(%rbx), %rsi
	movq	%rbp, %rdi
	call	emit_c_string
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rcx
	movl	$2, %edx
	popq	%rbp
	.cfi_def_cfa_offset 16
	movl	$1, %esi
	leaq	.LC32(%rip), %rdi
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L519:
	.cfi_restore_state
	movq	%r12, %rdi
	call	global_data_kind
	cmpl	$1, %eax
	jne	.L516
	jmp	.L520
	.p2align 4,,10
	.p2align 3
.L533:
	movq	48(%rbx), %rdi
	call	get_mangled_name
	leaq	.LC35(%rip), %rdx
	movl	$2, %esi
	movq	%rbp, %rdi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L516
	.cfi_endproc
.LFE111:
	.size	emit_ival_expr.part.0, .-emit_ival_expr.part.0
	.section	.rodata.str1.1
.LC37:
	.string	"b_preinc(&("
.LC38:
	.string	"b_predec(&("
.LC39:
	.string	"b_postinc(&("
.LC40:
	.string	"b_postdec(&("
.LC41:
	.string	"WAND"
.LC42:
	.string	"WOR"
.LC43:
	.string	"WADD"
.LC44:
	.string	"WSUB"
.LC45:
	.string	"WMUL"
.LC46:
	.string	"WSHR"
.LC47:
	.string	"WSHL"
.LC48:
	.string	"WMOD"
.LC49:
	.string	"WDIV"
.LC50:
	.string	"="
.LC51:
	.string	"add_assign"
.LC52:
	.string	"or_assign"
.LC53:
	.string	"and_assign"
.LC54:
	.string	"rsh_assign"
.LC55:
	.string	"lsh_assign"
.LC56:
	.string	"mod_assign"
.LC57:
	.string	"div_assign"
.LC58:
	.string	"mul_assign"
.LC59:
	.string	"sub_assign"
.LC60:
	.string	"WVAL((word)%ld)"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC61:
	.string	"B_PTR_N(__b_str%d, sizeof(__b_str%d))"
	.section	.rodata.str1.1
.LC62:
	.string	"__b_label_value_%d"
.LC63:
	.string	"__bcc_parameters[%zu]"
.LC64:
	.string	"(*__bcc_binding_cell("
.LC65:
	.string	"B_FUNCTION("
	.section	.rodata.str1.8
	.align 8
.LC66:
	.string	"({ word *__bcc_binding_%u = __bcc_binding_cell("
	.section	.rodata.str1.1
.LC67:
	.string	"); "
.LC68:
	.string	"; })"
.LC69:
	.string	"printf"
.LC70:
	.string	"malloc"
.LC71:
	.string	"calloc"
.LC72:
	.string	"realloc"
.LC73:
	.string	"dprintf"
.LC74:
	.string	"B_PTR("
.LC75:
	.string	"-+ #0"
.LC76:
	.string	"strlen"
.LC77:
	.string	"atoi"
.LC78:
	.string	"mkstemps"
.LC79:
	.string	"memset"
.LC80:
	.string	"memmove"
.LC81:
	.string	"tcgetattr"
.LC82:
	.string	"tcsetattr"
.LC83:
	.string	"ioctl"
.LC84:
	.string	"memcpy"
.LC85:
	.string	"__b_cstr("
.LC86:
	.string	"B_CPTR("
	.section	.rodata.str1.8
	.align 8
.LC87:
	.string	"(size_t)(sizeof(word) * (uword)("
	.section	.rodata.str1.1
.LC88:
	.string	", "
.LC89:
	.string	"B_INDEX("
.LC90:
	.string	"B_DEREF("
.LC91:
	.string	"B_INDEX_ADDR("
.LC92:
	.string	"WNEG("
.LC93:
	.string	"({ word __b_left_%u = "
.LC94:
	.string	"; word __b_right_%u = "
	.section	.rodata.str1.8
	.align 8
.LC95:
	.string	"; (word)%s(__b_left_%u, __b_right_%u); })"
	.section	.rodata.str1.1
.LC96:
	.string	" %s "
.LC97:
	.string	"%s("
.LC98:
	.string	"({ word *__b_dest_%u = &("
.LC99:
	.string	"); word __b_rhs_%u = ("
	.section	.rodata.str1.8
	.align 8
.LC100:
	.string	"); *__b_dest_%u = (*__b_dest_%u %s __b_rhs_%u); })"
	.align 8
.LC101:
	.string	"*__b_dest_%u %s __b_rhs_%u; })"
	.align 8
.LC102:
	.string	"b_%s(__b_dest_%u, __b_rhs_%u); })"
	.section	.rodata.str1.1
.LC103:
	.string	" ? "
.LC104:
	.string	" : "
.LC105:
	.string	"snprintf"
.LC106:
	.string	"sprintf"
.LC107:
	.string	"fprintf"
	.text
	.p2align 4
	.globl	emit_expr
	.type	emit_expr, @function
emit_expr:
.LFB85:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15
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
	movq	%rdx, %rbp
	leaq	.L537(%rip), %rdx
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
.L664:
	cmpl	$10, (%r15)
	ja	.L534
	movl	(%r15), %eax
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L537:
	.long	.L547-.L537
	.long	.L546-.L537
	.long	.L545-.L537
	.long	.L544-.L537
	.long	.L543-.L537
	.long	.L542-.L537
	.long	.L541-.L537
	.long	.L540-.L537
	.long	.L539-.L537
	.long	.L538-.L537
	.long	.L536-.L537
	.text
	.p2align 4,,10
	.p2align 3
.L538:
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movq	48(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC103(%rip), %rdi
	call	fwrite@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC104(%rip), %rdi
.L939:
	call	fwrite@PLT
	movq	64(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
.L907:
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rsi
	movl	$41, %edi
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
	jmp	fputc@PLT
	.p2align 4,,10
	.p2align 3
.L536:
	.cfi_restore_state
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
.L941:
	movq	48(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
.L940:
	call	fwrite@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	jmp	.L907
	.p2align 4,,10
	.p2align 3
.L547:
	movq	48(%r15), %rcx
	leaq	.LC60(%rip), %rdx
.L928:
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rdi
	movl	$2, %esi
	xorl	%eax, %eax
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
	jmp	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L546:
	.cfi_restore_state
	movq	40(%r15), %rsi
	movq	48(%r15), %rdi
	call	get_string_id
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rdi
	leaq	.LC61(%rip), %rdx
	popq	%rbx
	.cfi_def_cfa_offset 48
	movl	%eax, %ecx
	popq	%rbp
	.cfi_def_cfa_offset 40
	movl	%eax, %r8d
	popq	%r12
	.cfi_def_cfa_offset 32
	movl	$2, %esi
	popq	%r13
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	jmp	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L545:
	.cfi_restore_state
	movq	8+function_labels(%rip), %r13
	movq	48(%r15), %r12
	testq	%r13, %r13
	je	.L548
	movq	function_labels(%rip), %r14
	xorl	%ebp, %ebp
	jmp	.L551
	.p2align 4,,10
	.p2align 3
.L549:
	addq	$1, %rbp
	cmpq	%r13, %rbp
	je	.L548
.L551:
	movq	(%r14,%rbp,8), %rsi
	movq	%r12, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L549
	movl	%ebp, %ecx
	addl	$1, %ecx
	je	.L548
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rdi
	leaq	.LC62(%rip), %rdx
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	movl	$2, %esi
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
	jmp	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L544:
	.cfi_restore_state
	movq	48(%r15), %rax
	movl	28(%r15), %edx
	cmpl	$2, (%rax)
	je	.L944
	testl	%edx, %edx
	jne	.L566
	movq	48(%rax), %r14
.L927:
	xorl	%r13d, %r13d
.L570:
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_function_name
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movq	64(%r15), %rcx
	testq	%rcx, %rcx
	je	.L907
	movq	$0, 16(%rsp)
	xorl	%r14d, %r14d
	movb	$0, 39(%rsp)
.L919:
	movq	$0, 8(%rsp)
.L584:
	movq	%rbp, (%rsp)
	xorl	%r12d, %r12d
	movl	%r14d, 24(%rsp)
	movq	%rcx, %r14
.L658:
	testq	%r13, %r13
	je	.L723
	movl	g_strict(%rip), %ebp
	testl	%ebp, %ebp
	je	.L945
.L723:
	xorl	%ebp, %ebp
.L609:
	movq	56(%r15), %rax
	movq	(%rsp), %rdx
	movq	%rbx, %rdi
	movq	(%rax,%r12,8), %rsi
	call	emit_expr
.L655:
	testl	%ebp, %ebp
	jne	.L946
.L656:
	addq	$1, %r12
	cmpq	%r14, %r12
	jnb	.L657
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
	call	fwrite@PLT
	jmp	.L658
	.p2align 4,,10
	.p2align 3
.L543:
	movq	%rbx, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC89(%rip), %rdi
	call	fwrite@PLT
	jmp	.L941
	.p2align 4,,10
	.p2align 3
.L542:
	movl	48(%r15), %r12d
	cmpl	$32, %r12d
	je	.L947
	cmpl	$53, %r12d
	jne	.L661
	movq	56(%r15), %r12
	movl	(%r12), %eax
	cmpl	$5, %eax
	jne	.L662
	cmpl	$32, 48(%r12)
	jne	.L663
	movq	56(%r12), %r15
	jmp	.L664
	.p2align 4,,10
	.p2align 3
.L541:
	cmpl	$36, 48(%r15)
	movq	56(%r15), %r12
	movl	$12, %edx
	movq	%rbx, %rcx
	leaq	.LC39(%rip), %rax
	leaq	.LC40(%rip), %rdi
	movl	$1, %esi
	cmove	%rax, %rdi
	call	fwrite@PLT
	movq	%rbp, %rdx
	movq	%r12, %rsi
.L931:
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC32(%rip), %rdi
.L929:
	addq	$72, %rsp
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L540:
	.cfi_restore_state
	movl	48(%r15), %r12d
	leal	-53(%r12), %eax
	cmpl	$1, %eax
	jbe	.L948
	leal	-28(%r12), %eax
	cmpl	$6, %eax
	ja	.L671
	leaq	.L673(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L673:
	.long	.L730-.L673
	.long	.L678-.L673
	.long	.L677-.L673
	.long	.L676-.L673
	.long	.L675-.L673
	.long	.L674-.L673
	.long	.L672-.L673
	.text
	.p2align 4,,10
	.p2align 3
.L539:
	movl	48(%r15), %r9d
	movl	expression_id(%rip), %ecx
	movq	56(%r15), %r13
	movq	64(%r15), %r14
	leal	-47(%r9), %eax
	leal	1(%rcx), %r12d
	cmpl	$5, %eax
	jbe	.L949
	movl	%r12d, %ecx
	leaq	.LC98(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	movl	%r9d, (%rsp)
	movl	%r12d, expression_id(%rip)
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	emit_expr
	movl	%r12d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC99(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC67(%rip), %rdi
	call	fwrite@PLT
	movl	(%rsp), %r9d
	leal	-38(%r9), %eax
	cmpl	$8, %eax
	ja	.L681
	leaq	.L683(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L683:
	.long	.L691-.L683
	.long	.L690-.L683
	.long	.L689-.L683
	.long	.L688-.L683
	.long	.L687-.L683
	.long	.L686-.L683
	.long	.L685-.L683
	.long	.L731-.L683
	.long	.L682-.L683
	.text
	.p2align 4,,10
	.p2align 3
.L949:
	leaq	CSWTCH.190(%rip), %rdx
	movl	%r12d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	movl	(%rdx,%rax,4), %r15d
	leaq	.LC98(%rip), %rdx
	xorl	%eax, %eax
	movl	%r12d, expression_id(%rip)
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	emit_expr
	movl	%r12d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC99(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_expr
	movl	%r15d, %edi
	call	tk_name@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 136
	movq	%rbx, %rdi
	movl	%r12d, %r8d
	pushq	%r12
	.cfi_def_cfa_offset 144
	movq	%rax, %r9
	movl	$2, %esi
	movl	%r12d, %ecx
	leaq	.LC100(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	popq	%rsi
	.cfi_def_cfa_offset 136
	popq	%rdi
	.cfi_def_cfa_offset 128
.L534:
	addq	$72, %rsp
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
.L548:
	.cfi_restore_state
	movq	32(%r15), %rcx
	testq	%rcx, %rcx
	jne	.L950
	movl	20(%r15), %eax
	testl	%eax, %eax
	jne	.L951
	movl	16(%r15), %eax
	testl	%eax, %eax
	jne	.L952
	movl	24(%r15), %eax
	cmpl	$2, %eax
	je	.L953
	testq	%r12, %r12
	je	.L559
	movq	%r12, %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movl	24(%r15), %eax
.L559:
	cmpl	$1, %eax
	jne	.L534
.L556:
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	jmp	.L929
	.p2align 4,,10
	.p2align 3
.L945:
	movq	%r13, %rdi
	call	source_function
	movl	%eax, 32(%rsp)
	testl	%eax, %eax
	jne	.L609
	movl	current_byteptr(%rip), %eax
	movl	%eax, 40(%rsp)
	movq	16(%rsp), %rax
	cmpq	%rax, %r12
	jne	.L741
	cmpb	$0, 39(%rsp)
	je	.L741
.L610:
	movl	40(%rsp), %r10d
	testl	%r10d, %r10d
	je	.L613
.L614:
	movq	%rbx, %rcx
	movl	$9, %edx
	movl	$1, %esi
	leaq	.LC85(%rip), %rdi
	call	fwrite@PLT
.L654:
	movl	$1, %ebp
	jmp	.L609
.L561:
	xorl	%r14d, %r14d
	testl	%edx, %edx
	je	.L565
	.p2align 4,,10
	.p2align 3
.L566:
	xorl	%r12d, %r12d
.L563:
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r12, %rcx
	movq	%rbp, %rdx
	movq	%r15, %rsi
	movq	%rbx, %rdi
	xorl	%r8d, %r8d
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
	jmp	emit_b_call
	.p2align 4,,10
	.p2align 3
.L950:
	.cfi_restore_state
	subq	$1, %rcx
	leaq	.LC63(%rip), %rdx
	jmp	.L928
	.p2align 4,,10
	.p2align 3
.L678:
	leaq	.LC46(%rip), %rcx
	.p2align 4,,10
	.p2align 3
.L679:
	leaq	.LC97(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
	jmp	.L939
	.p2align 4,,10
	.p2align 3
.L730:
	leaq	.LC47(%rip), %rcx
	jmp	.L679
	.p2align 4,,10
	.p2align 3
.L672:
	leaq	.LC48(%rip), %rcx
	jmp	.L679
	.p2align 4,,10
	.p2align 3
.L674:
	leaq	.LC49(%rip), %rcx
	jmp	.L679
	.p2align 4,,10
	.p2align 3
.L675:
	leaq	.LC45(%rip), %rcx
	jmp	.L679
	.p2align 4,,10
	.p2align 3
.L676:
	leaq	.LC44(%rip), %rcx
	jmp	.L679
	.p2align 4,,10
	.p2align 3
.L677:
	leaq	.LC43(%rip), %rcx
	jmp	.L679
.L731:
	leaq	.LC53(%rip), %rcx
	.p2align 4,,10
	.p2align 3
.L684:
	movl	%r12d, %r9d
	movl	%r12d, %r8d
	leaq	.LC102(%rip), %rdx
.L930:
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rdi
	movl	$2, %esi
	xorl	%eax, %eax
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
	jmp	__fprintf_chk@PLT
.L682:
	.cfi_restore_state
	leaq	.LC52(%rip), %rcx
	jmp	.L684
.L691:
	leaq	.LC51(%rip), %rcx
	jmp	.L684
.L687:
	leaq	.LC56(%rip), %rcx
	jmp	.L684
.L688:
	leaq	.LC57(%rip), %rcx
	jmp	.L684
.L689:
	leaq	.LC58(%rip), %rcx
	jmp	.L684
.L690:
	leaq	.LC59(%rip), %rcx
	jmp	.L684
.L685:
	leaq	.LC54(%rip), %rcx
	jmp	.L684
.L686:
	leaq	.LC55(%rip), %rcx
	jmp	.L684
	.p2align 4,,10
	.p2align 3
.L946:
	movq	%rbx, %rsi
	movl	$41, %edi
	call	fputc@PLT
	jmp	.L656
	.p2align 4,,10
	.p2align 3
.L657:
	movl	24(%rsp), %r14d
	movq	%rbx, %rsi
	movl	$41, %edi
	call	fputc@PLT
	testl	%r14d, %r14d
	je	.L659
	movq	%rbx, %rsi
	movl	$41, %edi
	call	fputc@PLT
.L659:
	movq	8(%rsp), %rax
	testq	%rax, %rax
	je	.L534
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rax, %rdi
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
	jmp	free@PLT
	.p2align 4,,10
	.p2align 3
.L944:
	.cfi_restore_state
	movq	48(%rax), %r12
	testq	%r12, %r12
	je	.L561
	testl	%edx, %edx
	jne	.L566
	movq	%r12, %rdi
	call	source_function
	testl	%eax, %eax
	jne	.L563
	movl	g_strict(%rip), %eax
	movq	%r12, %r14
	testl	%eax, %eax
	jne	.L954
	.p2align 4,,10
	.p2align 3
.L565:
	movq	%r14, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	jne	.L955
.L569:
	movq	48(%r15), %rax
	cmpl	$2, (%rax)
	movq	48(%rax), %r13
	jne	.L710
	leaq	.LC69(%rip), %rsi
	movq	%r13, %rdi
	movl	g_strict(%rip), %r14d
	call	strcmp@PLT
	movl	%eax, %r12d
	testl	%r14d, %r14d
	je	.L571
	movq	%r13, %r14
	testl	%eax, %eax
	jne	.L570
	movq	%r13, %rdi
	call	source_function
	movq	%r13, %rsi
	movq	$0, 16(%rsp)
	testl	%eax, %eax
	sete	%r12b
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L573:
	movq	%rbx, %rdi
	call	emit_function_name
	movl	$40, %edi
	movq	%rbx, %rsi
	call	fputc@PLT
	movq	64(%r15), %rcx
	movq	16(%rsp), %rdi
	cmpq	%rcx, %rdi
	setb	%al
	andb	%r12b, %al
	movb	%al, 39(%rsp)
	je	.L581
	movq	56(%r15), %rax
	movq	(%rax,%rdi,8), %rax
	testq	%rax, %rax
	je	.L919
	cmpl	$1, (%rax)
	jne	.L919
	movq	%rcx, %rdi
	movl	$4, %esi
	movq	%rcx, (%rsp)
	movq	48(%rax), %r12
	call	calloc@PLT
	movq	(%rsp), %rcx
	testq	%rax, %rax
	movq	%rax, 8(%rsp)
	je	.L919
	movq	16(%rsp), %rax
	movzbl	(%r12), %r8d
	leaq	1(%rax), %rsi
	testb	%r8b, %r8b
	je	.L584
	movl	%r14d, 32(%rsp)
	xorl	%eax, %eax
	movq	%r13, 24(%rsp)
	movq	%rbx, 40(%rsp)
	movq	%rsi, %rbx
	movq	%rbp, 48(%rsp)
	movq	%r12, %rbp
	movq	%rcx, %r12
	.p2align 4,,10
	.p2align 3
.L607:
	leaq	1(%rax), %r9
	movzbl	1(%rbp,%rax), %r14d
	movq	%r9, %r13
	cmpb	$37, %r8b
	jne	.L587
	cmpb	$37, %r14b
	je	.L717
	testb	%r14b, %r14b
	jne	.L588
	jmp	.L918
	.p2align 4,,10
	.p2align 3
.L591:
	addq	$1, %r13
	movzbl	0(%rbp,%r13), %r14d
	testb	%r14b, %r14b
	je	.L590
.L588:
	movsbl	%r14b, %esi
	leaq	.LC75(%rip), %rdi
	call	strchr@PLT
	testq	%rax, %rax
	jne	.L591
	cmpb	$42, %r14b
	jne	.L590
	cmpq	%r12, %rbx
	movzbl	1(%rbp,%r13), %ecx
	leaq	1(%r13), %rax
	adcq	$0, %rbx
.L595:
	cmpb	$46, %cl
	je	.L956
.L598:
	cmpb	$104, %cl
	jne	.L596
	cmpb	$104, 1(%rbp,%rax)
	leaq	1(%rax), %r9
	je	.L720
.L603:
	addq	$1, %rbx
.L587:
	movzbl	0(%rbp,%r9), %r8d
	movq	%r9, %rax
	testb	%r8b, %r8b
	jne	.L607
.L915:
	movl	32(%rsp), %r14d
	movq	24(%rsp), %r13
	movq	%r12, %rcx
	movq	40(%rsp), %rbx
	movq	48(%rsp), %rbp
	jmp	.L584
	.p2align 4,,10
	.p2align 3
.L948:
	movl	expression_id(%rip), %eax
	leaq	.LC93(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	leal	1(%rax), %r13d
	xorl	%eax, %eax
	movl	%r13d, %ecx
	movl	%r13d, expression_id(%rip)
	call	__fprintf_chk@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movl	%r13d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC94(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	64(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	cmpl	$53, %r12d
	movl	%r13d, %r9d
	movl	%r13d, %r8d
	leaq	.LC42(%rip), %rcx
	leaq	.LC41(%rip), %rax
	cmove	%rax, %rcx
	leaq	.LC95(%rip), %rdx
	jmp	.L930
	.p2align 4,,10
	.p2align 3
.L951:
	movq	%rbx, %rcx
	movl	$13, %edx
	movl	$1, %esi
	leaq	.LC34(%rip), %rdi
	jmp	.L929
	.p2align 4,,10
	.p2align 3
.L741:
	movq	8(%rsp), %rax
	testq	%rax, %rax
	je	.L612
	movl	(%rax,%r12,4), %ebp
	testl	%ebp, %ebp
	jne	.L610
.L612:
	leaq	.LC76(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L935
	leaq	.LC77(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L935
	leaq	.LC78(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L617
	testq	%r12, %r12
	jne	.L617
	leaq	.LC79(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L699
	leaq	.LC84(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L699
	leaq	.LC72(%rip), %rdx
	movq	%r13, %rdi
	movl	$1, %ebp
	movq	%rdx, %rsi
	movq	%rdx, 48(%rsp)
	call	strcmp@PLT
	leaq	.LC72(%rip), %rdx
	testl	%eax, %eax
	jne	.L639
.L705:
	cmpl	$0, 40(%rsp)
	jne	.L621
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L647
.L621:
	movq	%rbx, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC86(%rip), %rdi
	call	fwrite@PLT
	jmp	.L654
	.p2align 4,,10
	.p2align 3
.L717:
	leaq	2(%rax), %r9
	jmp	.L587
.L596:
	cmpb	$108, %cl
	jne	.L605
	cmpb	$108, 1(%rbp,%rax)
	leaq	1(%rax), %r9
	jne	.L603
.L720:
	leaq	2(%rax), %r9
	jmp	.L603
.L671:
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movl	%r12d, %edi
	call	tk_name@PLT
	movq	%rbx, %rdi
	movl	$2, %esi
	leaq	.LC96(%rip), %rdx
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	64(%r15), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	jmp	.L907
.L613:
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L743
	testq	%r12, %r12
	je	.L693
.L743:
	movl	$1, 40(%rsp)
	xorl	%ebp, %ebp
	leaq	.LC72(%rip), %rdx
.L638:
	movq	%rdx, %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	leaq	.LC71(%rip), %rcx
	testl	%eax, %eax
	jne	.L649
	cmpq	$1, %r12
	je	.L943
.L650:
	movl	40(%rsp), %r9d
	testl	%r9d, %r9d
	jne	.L614
.L646:
	testl	%ebp, %ebp
	jne	.L621
	jmp	.L609
	.p2align 4,,10
	.p2align 3
.L952:
	movq	%r12, %rdi
	call	source_function
	testl	%eax, %eax
	jne	.L957
	movq	%r12, %rdi
	call	b_library_function@PLT
	movq	%rbx, %rcx
	testl	%eax, %eax
	je	.L557
	movl	$21, %edx
	movl	$1, %esi
	leaq	.LC64(%rip), %rdi
	call	fwrite@PLT
	movq	48(%r15), %rsi
	movq	%rbx, %rdi
	call	emit_c_string
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC32(%rip), %rdi
	jmp	.L929
.L590:
	movzbl	0(%rbp,%r13), %ecx
	testb	%cl, %cl
	movb	%cl, (%rsp)
	je	.L918
	call	__ctype_b_loc@PLT
	movzbl	(%rsp), %ecx
	movq	(%rax), %rax
	jmp	.L593
	.p2align 4,,10
	.p2align 3
.L597:
	addq	$1, %r13
	movzbl	0(%rbp,%r13), %ecx
	testb	%cl, %cl
	je	.L915
.L593:
	testb	$8, 1(%rax,%rcx,2)
	jne	.L597
	movzbl	0(%rbp,%r13), %ecx
	movq	%r13, %rax
	jmp	.L595
.L571:
	movq	%r13, %rdi
	call	source_function
	testl	%eax, %eax
	jne	.L711
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L575
	leaq	.LC71(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L575
	leaq	.LC72(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L575
	testl	%r12d, %r12d
	je	.L958
	leaq	.LC107(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	movl	%eax, %r14d
	testl	%eax, %eax
	je	.L740
	xorl	%r14d, %r14d
.L708:
	leaq	.LC73(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L580
.L736:
	movq	$1, 16(%rsp)
	movl	$1, %r12d
.L702:
	testl	%r14d, %r14d
	je	.L959
.L578:
	movl	$1, %esi
	movq	%rbx, %rcx
	movl	$6, %edx
	movl	$1, %r14d
	leaq	.LC74(%rip), %rdi
	call	fwrite@PLT
	movq	48(%r15), %rax
	movq	48(%rax), %rsi
	jmp	.L573
.L681:
	leaq	.LC50(%rip), %r8
	cmpl	$21, %r9d
	je	.L692
	movl	%r9d, %edi
	call	tk_name@PLT
	movq	%rax, %r8
.L692:
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%r12d, %r9d
	movl	%r12d, %ecx
	movq	%rbx, %rdi
	leaq	.LC101(%rip), %rdx
	popq	%rbx
	.cfi_def_cfa_offset 48
	movl	$2, %esi
	popq	%rbp
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	jmp	__fprintf_chk@PLT
.L935:
	.cfi_restore_state
	testq	%r12, %r12
	je	.L610
.L617:
	leaq	.LC80(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L622
	cmpq	$1, %r12
	jbe	.L960
.L624:
	leaq	.LC82(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	movl	%eax, %ebp
	testl	%eax, %eax
	jne	.L627
	cmpq	$2, %r12
	je	.L629
.L623:
	leaq	.LC79(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L631
	testq	%r12, %r12
	je	.L699
.L631:
	leaq	.LC84(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L636
	cmpq	$1, %r12
	jbe	.L699
.L637:
	cmpl	$0, 40(%rsp)
	jne	.L646
.L920:
	leaq	.LC72(%rip), %rdx
	jmp	.L638
	.p2align 4,,10
	.p2align 3
.L956:
	movzbl	1(%rbp,%rax), %edx
	leaq	1(%rax), %r13
	cmpb	$42, %dl
	jne	.L961
	cmpq	%r12, %rbx
	adcq	$0, %rbx
	addq	$2, %rax
	movzbl	0(%rbp,%rax), %ecx
	jmp	.L598
.L642:
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	movq	%rcx, 56(%rsp)
	movq	%rdx, 48(%rsp)
	call	strcmp@PLT
	movq	48(%rsp), %rdx
	movq	56(%rsp), %rcx
	testl	%eax, %eax
	movl	%eax, %ebp
	je	.L733
	movq	%rdx, %rsi
	movq	%r13, %rdi
	movq	%rcx, 48(%rsp)
	call	strcmp@PLT
	movl	%eax, %ebp
	testl	%eax, %eax
	je	.L609
	movq	48(%rsp), %rcx
	xorl	%ebp, %ebp
.L649:
	movq	%rcx, %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	cmpq	$1, %r12
	jne	.L650
	testl	%eax, %eax
	jne	.L650
.L943:
	movl	40(%rsp), %r8d
	testl	%r8d, %r8d
	jne	.L652
.L937:
	testl	%ebp, %ebp
	jne	.L647
.L733:
	movl	$0, 32(%rsp)
.L648:
	movq	%rbx, %rcx
	movl	$32, %edx
	movl	$1, %esi
	leaq	.LC87(%rip), %rdi
	call	fwrite@PLT
	movq	56(%r15), %rax
	movq	(%rsp), %rdx
	movq	%rbx, %rdi
	movq	(%rax,%r12,8), %rsi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC32(%rip), %rdi
	call	fwrite@PLT
	movl	32(%rsp), %eax
	orl	%eax, %ebp
	jmp	.L655
.L605:
	testb	%cl, %cl
	je	.L915
	leaq	1(%rax), %r9
	cmpb	$115, %cl
	jne	.L603
	cmpq	%r12, %rbx
	jnb	.L603
	movq	8(%rsp), %rax
	movl	$1, (%rax,%rbx,4)
	jmp	.L603
.L955:
	movq	%r14, %rdi
	call	source_function
	testl	%eax, %eax
	jne	.L569
	movl	expression_id(%rip), %eax
	leaq	.LC66(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	leal	1(%rax), %r13d
	xorl	%eax, %eax
	movl	%r13d, %ecx
	movl	%r13d, expression_id(%rip)
	call	__fprintf_chk@PLT
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	emit_c_string
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC67(%rip), %rdi
	call	fwrite@PLT
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	movq	%r15, %rsi
	movq	%rbx, %rdi
	movl	%r13d, %r8d
	call	emit_b_call
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC68(%rip), %rdi
	jmp	.L929
.L557:
	movl	$11, %edx
	movl	$1, %esi
	leaq	.LC65(%rip), %rdi
	call	fwrite@PLT
	movq	48(%r15), %rsi
	movq	%rbx, %rdi
	call	emit_function_name
	jmp	.L907
.L953:
	movq	%r12, %rdi
	call	get_mangled_name
	leaq	.LC35(%rip), %rdx
	movq	%rax, %rcx
	jmp	.L928
.L711:
	movq	$0, 16(%rsp)
	movq	%r13, %rsi
	xorl	%r12d, %r12d
	jmp	.L573
.L575:
	testl	%r12d, %r12d
	je	.L962
	leaq	.LC107(%rip), %rsi
	movq	%r13, %rdi
	movl	$1, %r12d
	movl	$1, %r14d
	call	strcmp@PLT
	movq	$1, 16(%rsp)
	testl	%eax, %eax
	je	.L578
	jmp	.L708
.L957:
	testq	%r12, %r12
	je	.L556
	movq	%r12, %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	jmp	.L556
.L580:
	leaq	.LC106(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L736
	leaq	.LC105(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	cmpl	$1, %eax
	setb	%r12b
	sbbq	%rax, %rax
	andl	$2, %eax
	movq	%rax, 16(%rsp)
	jmp	.L702
.L961:
	testb	%dl, %dl
	movb	%dl, (%rsp)
	je	.L915
	call	__ctype_b_loc@PLT
	movzbl	(%rsp), %edx
	movq	(%rax), %rax
	jmp	.L600
	.p2align 4,,10
	.p2align 3
.L602:
	addq	$1, %r13
	movzbl	0(%rbp,%r13), %edx
	testb	%dl, %dl
	je	.L915
.L600:
	testb	$8, 1(%rax,%rdx,2)
	jne	.L602
.L918:
	movzbl	0(%rbp,%r13), %ecx
	movq	%r13, %rax
	jmp	.L598
.L663:
	movq	%rbx, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC33(%rip), %rdi
	call	fwrite@PLT
	movq	%rbp, %rdx
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	emit_expr
	jmp	.L907
.L622:
	leaq	.LC81(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	cmpq	$1, %r12
	jne	.L624
	testl	%eax, %eax
	jne	.L624
.L629:
	leaq	.LC84(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L963
	movl	40(%rsp), %eax
	movl	$1, %ebp
	testl	%eax, %eax
	je	.L920
	jmp	.L621
.L947:
	movq	%rbx, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC90(%rip), %rdi
	jmp	.L940
.L662:
	cmpl	$4, %eax
	jne	.L663
	movq	%rbx, %rcx
	movl	$13, %edx
	movl	$1, %esi
	leaq	.LC91(%rip), %rdi
	call	fwrite@PLT
	movq	48(%r12), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
	call	fwrite@PLT
	movq	56(%r12), %rsi
	movq	%rbp, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	jmp	.L907
.L661:
	leal	-36(%r12), %eax
	cmpl	$1, %eax
	jbe	.L964
	cmpl	$31, %r12d
	je	.L965
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movl	%r12d, %edi
	call	tk_name@PLT
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	jmp	.L931
.L627:
	leaq	.LC83(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	cmpq	$2, %r12
	jne	.L742
	testl	%eax, %eax
	je	.L629
.L742:
	xorl	%ebp, %ebp
	jmp	.L623
.L647:
	movq	%rbx, %rcx
	movl	$7, %edx
	movl	$1, %esi
	movl	$1, %ebp
	leaq	.LC86(%rip), %rdi
	call	fwrite@PLT
	jmp	.L648
.L954:
	movq	%r12, %rdi
	call	b_library_function@PLT
	testl	%eax, %eax
	je	.L563
	cmpl	$0, 28(%r15)
	jne	.L566
	movq	48(%r15), %rax
	cmpl	$2, (%rax)
	movq	48(%rax), %r14
	jne	.L927
	jmp	.L565
.L699:
	movl	40(%rsp), %r11d
	testl	%r11d, %r11d
	jne	.L621
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L745
	testq	%r12, %r12
	je	.L647
.L745:
	xorl	%edx, %edx
	movl	$1, %ebp
	movl	%edx, 40(%rsp)
	leaq	.LC72(%rip), %rdx
	jmp	.L638
.L962:
	xorl	%eax, %eax
	movl	$1, %r12d
	movq	%rax, 16(%rsp)
	jmp	.L578
.L963:
	leaq	.LC72(%rip), %rdx
	movq	%r13, %rdi
	movq	%rdx, %rsi
	movq	%rdx, 48(%rsp)
	call	strcmp@PLT
	leaq	.LC72(%rip), %rdx
	testl	%eax, %eax
	jne	.L966
	cmpl	$0, 40(%rsp)
	jne	.L621
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	movq	%rdx, 48(%rsp)
	call	strcmp@PLT
	movq	48(%rsp), %rdx
	testl	%eax, %eax
	jne	.L746
	testq	%r12, %r12
	je	.L647
.L746:
	movl	$1, %ebp
	jmp	.L638
.L636:
	leaq	.LC72(%rip), %rdx
	movq	%r13, %rdi
	movq	%rdx, %rsi
	movq	%rdx, 48(%rsp)
	call	strcmp@PLT
	leaq	.LC72(%rip), %rdx
	testl	%eax, %eax
	jne	.L639
	testq	%r12, %r12
	je	.L705
	jmp	.L637
.L693:
	movq	%rbx, %rcx
	movl	$9, %edx
	movl	$1, %esi
	xorl	%ebp, %ebp
	leaq	.LC85(%rip), %rdi
	call	fwrite@PLT
	movl	$1, 32(%rsp)
	jmp	.L648
.L960:
	movl	$1, %ebp
	jmp	.L623
.L652:
	movq	%rbx, %rcx
	movl	$9, %edx
	movl	$1, %esi
	leaq	.LC85(%rip), %rdi
	call	fwrite@PLT
	movl	$1, 32(%rsp)
	jmp	.L648
.L639:
	leaq	.LC71(%rip), %rcx
	movq	%r13, %rdi
	movq	%rdx, 56(%rsp)
	movq	%rcx, %rsi
	movq	%rcx, 48(%rsp)
	call	strcmp@PLT
	testq	%r12, %r12
	movq	56(%rsp), %rdx
	jne	.L641
	testl	%eax, %eax
	jne	.L641
	cmpl	$0, 40(%rsp)
	leaq	.LC71(%rip), %rcx
	je	.L642
	movq	56(%r15), %rax
	movq	(%rsp), %rdx
	movq	%rbx, %rdi
	movq	(%rax), %rsi
	call	emit_expr
	jmp	.L656
.L965:
	movq	%rbx, %rcx
	movl	$5, %edx
	movl	$1, %esi
	leaq	.LC92(%rip), %rdi
	jmp	.L940
.L964:
	cmpl	$36, %r12d
	leaq	.LC37(%rip), %rax
	movl	$11, %edx
	movq	%rbx, %rcx
	leaq	.LC38(%rip), %rdi
	movl	$1, %esi
	cmove	%rax, %rdi
	call	fwrite@PLT
	movq	56(%r15), %rsi
	movq	%rbp, %rdx
	jmp	.L931
.L966:
	cmpl	$0, 40(%rsp)
	movl	$1, %ebp
	jne	.L621
.L645:
	leaq	.LC70(%rip), %rsi
	movq	%r13, %rdi
	movq	%rdx, 40(%rsp)
	call	strcmp@PLT
	movq	40(%rsp), %rdx
	testl	%eax, %eax
	jne	.L744
	testq	%r12, %r12
	je	.L937
.L744:
	xorl	%ecx, %ecx
	movl	%ecx, 40(%rsp)
	jmp	.L638
.L641:
	cmpl	$0, 40(%rsp)
	je	.L645
	jmp	.L646
.L958:
	xorl	%eax, %eax
	movq	%r13, %rsi
	movl	$1, %r12d
	movq	%rax, 16(%rsp)
	jmp	.L573
.L710:
	movq	%r13, %r14
	jmp	.L927
.L740:
	movq	$1, 16(%rsp)
	movq	%r13, %rsi
	movl	$1, %r12d
	jmp	.L573
.L581:
	testq	%rcx, %rcx
	je	.L967
	movb	%r12b, 39(%rsp)
	xorl	%r12d, %r12d
	movq	%r12, 8(%rsp)
	jmp	.L584
	.p2align 4,,10
	.p2align 3
.L967:
	movq	%rbx, %rsi
	movl	$41, %edi
	call	fputc@PLT
	testl	%r14d, %r14d
	jne	.L907
	jmp	.L534
.L959:
	movq	%r13, %rsi
	jmp	.L573
	.cfi_endproc
.LFE85:
	.size	emit_expr, .-emit_expr
	.section	.rodata.str1.1
.LC108:
	.string	"({ word __bcc_callee_%u = "
.LC109:
	.string	"*__bcc_binding_%u"
.LC110:
	.string	"; word __bcc_args_%u[%zu] = {"
	.section	.rodata.str1.8
	.align 8
.LC111:
	.ascii	"}; word __bcc_builtin_result_%u; __b"
	.string	"cc_try_builtin(__bcc_callee_%u, %zu, __bcc_args_%u, &__bcc_builtin_result_%u) ? __bcc_builtin_result_%u : __bcc_is_source_function(__bcc_callee_%u) ? __bcc_invoke_source(__bcc_callee_%u, %zu, __bcc_args_%u) : ((word (*)())B_FUNCTION_CPTR(__bcc_callee_%u))("
	.section	.rodata.str1.1
.LC112:
	.string	"__bcc_args_%u[%zu]"
.LC113:
	.string	"); })"
	.text
	.p2align 4
	.type	emit_b_call, @function
emit_b_call:
.LFB84:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rcx, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdx, %r14
	leaq	.LC108(%rip), %rdx
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rsi, %r13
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	expression_id(%rip), %eax
	movq	64(%rsi), %r12
	movl	$2, %esi
	movl	%r8d, 12(%rsp)
	leal	1(%rax), %ebp
	xorl	%eax, %eax
	movl	%ebp, %ecx
	movl	%ebp, expression_id(%rip)
	call	__fprintf_chk@PLT
	movl	12(%rsp), %r8d
	testl	%r8d, %r8d
	jne	.L979
	testq	%r15, %r15
	je	.L971
	movq	%r15, %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	call	fwrite@PLT
.L970:
	testq	%r12, %r12
	movl	$1, %r8d
	movl	%ebp, %ecx
	movl	$2, %esi
	cmovne	%r12, %r8
	leaq	.LC110(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	xorl	%r15d, %r15d
	call	__fprintf_chk@PLT
	testq	%r12, %r12
	jne	.L972
	jmp	.L980
	.p2align 4,,10
	.p2align 3
.L981:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
	call	fwrite@PLT
.L972:
	movq	56(%r13), %rax
	movq	%r14, %rdx
	movq	%rbx, %rdi
	movq	(%rax,%r15,8), %rsi
	addq	$1, %r15
	call	emit_expr
	cmpq	%r15, %r12
	jne	.L981
	pushq	%rbp
	.cfi_def_cfa_offset 88
	movq	%r12, %r9
	movl	%ebp, %r8d
	movl	%ebp, %ecx
	pushq	%rbp
	.cfi_def_cfa_offset 96
	leaq	.LC111(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	pushq	%r12
	.cfi_def_cfa_offset 104
	xorl	%eax, %eax
	xorl	%r13d, %r13d
	leaq	.LC112(%rip), %r14
	pushq	%rbp
	.cfi_def_cfa_offset 112
	leaq	.LC88(%rip), %r15
	pushq	%rbp
	.cfi_def_cfa_offset 120
	pushq	%rbp
	.cfi_def_cfa_offset 128
	pushq	%rbp
	.cfi_def_cfa_offset 136
	pushq	%rbp
	.cfi_def_cfa_offset 144
	call	__fprintf_chk@PLT
	addq	$64, %rsp
	.cfi_def_cfa_offset 80
	jmp	.L975
	.p2align 4,,10
	.p2align 3
.L982:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r15, %rdi
	call	fwrite@PLT
.L975:
	movq	%r13, %r8
	movl	%ebp, %ecx
	movq	%r14, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	addq	$1, %r13
	call	__fprintf_chk@PLT
	cmpq	%r13, %r12
	jne	.L982
.L973:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rcx
	movl	$5, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC113(%rip), %rdi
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L971:
	.cfi_restore_state
	movq	48(%r13), %rsi
	movq	%r14, %rdx
	movq	%rbx, %rdi
	call	emit_expr
	jmp	.L970
	.p2align 4,,10
	.p2align 3
.L980:
	movq	%rbx, %rsi
	movl	$48, %edi
	call	fputc@PLT
	pushq	%rbp
	.cfi_def_cfa_offset 88
	xorl	%r9d, %r9d
	movl	%ebp, %r8d
	pushq	%rbp
	.cfi_def_cfa_offset 96
	movl	%ebp, %ecx
	leaq	.LC111(%rip), %rdx
	movl	$2, %esi
	pushq	$0
	.cfi_def_cfa_offset 104
	movq	%rbx, %rdi
	xorl	%eax, %eax
	pushq	%rbp
	.cfi_def_cfa_offset 112
	pushq	%rbp
	.cfi_def_cfa_offset 120
	pushq	%rbp
	.cfi_def_cfa_offset 128
	pushq	%rbp
	.cfi_def_cfa_offset 136
	pushq	%rbp
	.cfi_def_cfa_offset 144
	call	__fprintf_chk@PLT
	addq	$64, %rsp
	.cfi_def_cfa_offset 80
	jmp	.L973
	.p2align 4,,10
	.p2align 3
.L979:
	movl	%r8d, %ecx
	leaq	.LC109(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L970
	.cfi_endproc
.LFE84:
	.size	emit_b_call, .-emit_b_call
	.section	.rodata.str1.1
.LC114:
	.string	"word __%s_store[("
.LC115:
	.string	")];\n"
.LC116:
	.string	"word %s = 0;\n"
	.section	.rodata.str1.8
	.align 8
.LC117:
	.string	"(void)B_LOCAL_PTR_N(&%s, sizeof(%s));\n"
	.text
	.p2align 4
	.type	emit_auto_storage, @function
emit_auto_storage:
.LFB94:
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
	movl	%edx, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	(%rsi), %rdi
	movq	%rcx, 8(%rsp)
	call	get_mangled_name
	cmpq	$0, 8(%rbx)
	movq	%rax, %r15
	je	.L984
	xorl	%r12d, %r12d
	leaq	.LC26(%rip), %r14
	testl	%r13d, %r13d
	jle	.L986
	.p2align 4,,10
	.p2align 3
.L985:
	movq	%rbp, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r13d
	jne	.L985
.L986:
	movq	%r15, %rcx
	leaq	.LC114(%rip), %rdx
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	8(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%rbp, %rdi
	call	emit_expr
	movq	%rbp, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC115(%rip), %rdi
	call	fwrite@PLT
.L984:
	testl	%r13d, %r13d
	jle	.L987
	xorl	%ebx, %ebx
	leaq	.LC26(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L988:
	movq	%rbp, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	call	fwrite@PLT
	movl	%ebx, %r12d
	leal	1(%rbx), %ebx
	cmpl	%ebx, %r13d
	jne	.L988
	xorl	%eax, %eax
	movq	%r15, %rcx
	leaq	.LC116(%rip), %rdx
	movq	%rbp, %rdi
	movl	$2, %esi
	call	__fprintf_chk@PLT
	cmpl	$16, current_word_bits(%rip)
	je	.L1000
.L983:
	addq	$24, %rsp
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
.L1000:
	.cfi_restore_state
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L989:
	movq	%rbp, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	call	fwrite@PLT
	movl	%ebx, %eax
	addl	$1, %ebx
	cmpl	%eax, %r12d
	jne	.L989
.L991:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %r8
	movq	%r15, %rcx
	movq	%rbp, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC117(%rip), %rdx
	popq	%rbp
	.cfi_def_cfa_offset 40
	movl	$2, %esi
	popq	%r12
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	jmp	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L987:
	.cfi_restore_state
	xorl	%eax, %eax
	movq	%r15, %rcx
	leaq	.LC116(%rip), %rdx
	movq	%rbp, %rdi
	movl	$2, %esi
	call	__fprintf_chk@PLT
	cmpl	$16, current_word_bits(%rip)
	jne	.L983
	jmp	.L991
	.cfi_endproc
.LFE94:
	.size	emit_auto_storage, .-emit_auto_storage
	.p2align 4
	.globl	emit_ival_expr
	.type	emit_ival_expr, @function
emit_ival_expr:
.LFB86:
	.cfi_startproc
	endbr64
	cmpl	$2, (%rsi)
	je	.L1003
	jmp	emit_expr
	.p2align 4,,10
	.p2align 3
.L1003:
	jmp	emit_ival_expr.part.0
	.cfi_endproc
.LFE86:
	.size	emit_ival_expr, .-emit_ival_expr
	.p2align 4
	.globl	init_list_length
	.type	init_list_length, @function
init_list_length:
.LFB87:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	testq	%rdi, %rdi
	je	.L1004
	cmpl	$1, (%rdi)
	je	.L1008
.L1004:
	ret
	.p2align 4,,10
	.p2align 3
.L1008:
	movq	24(%rdi), %rax
	ret
	.cfi_endproc
.LFE87:
	.size	init_list_length, .-init_list_length
	.p2align 4
	.globl	try_eval_const_expr
	.type	try_eval_const_expr, @function
try_eval_const_expr:
.LFB88:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	testq	%rdi, %rdi
	je	.L1046
	movl	(%rdi), %eax
	movq	%rdi, %rbx
	movq	%rsi, %rbp
	cmpl	$7, %eax
	je	.L1011
	ja	.L1012
	testl	%eax, %eax
	je	.L1013
	cmpl	$5, %eax
	jne	.L1046
	movq	56(%rdi), %rdi
	leaq	16(%rsp), %rsi
	movq	$0, 16(%rsp)
	call	try_eval_const_expr
	testl	%eax, %eax
	je	.L1009
	movl	48(%rbx), %eax
	cmpl	$31, %eax
	je	.L1017
	cmpl	$35, %eax
	je	.L1018
	.p2align 4,,10
	.p2align 3
.L1046:
	xorl	%eax, %eax
.L1009:
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L1069
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1012:
	.cfi_restore_state
	cmpl	$10, %eax
	jne	.L1046
	movq	48(%rdi), %rdi
	leaq	16(%rsp), %rsi
	movq	$0, 16(%rsp)
	call	try_eval_const_expr
	testl	%eax, %eax
	je	.L1009
	movq	56(%rbx), %rdi
	movq	%rbp, %rsi
	call	try_eval_const_expr
	jmp	.L1009
	.p2align 4,,10
	.p2align 3
.L1013:
	movq	48(%rdi), %rax
	movq	%rax, (%rsi)
	movl	$1, %eax
	jmp	.L1009
	.p2align 4,,10
	.p2align 3
.L1011:
	movq	56(%rdi), %rdi
	leaq	8(%rsp), %rsi
	movq	$0, 8(%rsp)
	movq	$0, 16(%rsp)
	call	try_eval_const_expr
	testl	%eax, %eax
	je	.L1046
	movq	64(%rbx), %rdi
	leaq	16(%rsp), %rsi
	call	try_eval_const_expr
	testl	%eax, %eax
	je	.L1046
	movl	48(%rbx), %eax
	subl	$22, %eax
	cmpl	$33, %eax
	ja	.L1046
	leaq	.L1024(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L1024:
	.long	.L1037-.L1024
	.long	.L1036-.L1024
	.long	.L1035-.L1024
	.long	.L1034-.L1024
	.long	.L1033-.L1024
	.long	.L1032-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1031-.L1024
	.long	.L1030-.L1024
	.long	.L1029-.L1024
	.long	.L1028-.L1024
	.long	.L1027-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1046-.L1024
	.long	.L1026-.L1024
	.long	.L1025-.L1024
	.long	.L1023-.L1024
	.text
	.p2align 4,,10
	.p2align 3
.L1018:
	xorl	%eax, %eax
	cmpq	$0, 16(%rsp)
	sete	%al
	movq	%rax, 0(%rbp)
.L1039:
	movl	$1, %eax
	jmp	.L1009
.L1023:
	movq	8(%rsp), %rax
	orq	16(%rsp), %rax
	setne	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1025:
	movq	8(%rsp), %rax
	orq	16(%rsp), %rax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1026:
	movq	8(%rsp), %rax
	andq	16(%rsp), %rax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1027:
	movq	16(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L1046
	movq	8(%rsp), %rax
	cmpq	$-1, %rcx
	jne	.L1050
	movabsq	$-9223372036854775808, %rdx
	cmpq	%rdx, %rax
	je	.L1048
.L1050:
	cqto
	idivq	%rcx
.L1042:
	movq	%rdx, 0(%rbp)
	jmp	.L1039
.L1028:
	movq	16(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L1046
	movq	8(%rsp), %rdx
	cmpq	$-1, %rcx
	jne	.L1049
	movabsq	$-9223372036854775808, %rax
	cmpq	%rax, %rdx
	je	.L1068
.L1049:
	movq	%rdx, %rax
	cqto
	idivq	%rcx
.L1068:
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1029:
	movq	8(%rsp), %rax
	imulq	16(%rsp), %rax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1030:
	movq	8(%rsp), %rax
	subq	16(%rsp), %rax
	jmp	.L1068
.L1031:
	movq	16(%rsp), %rax
	addq	8(%rsp), %rax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1032:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	setge	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1033:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	setg	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1034:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	setle	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1035:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	setl	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1036:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	setne	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1037:
	movq	16(%rsp), %rax
	cmpq	%rax, 8(%rsp)
	sete	%al
	movzbl	%al, %eax
	movq	%rax, 0(%rbp)
	jmp	.L1039
	.p2align 4,,10
	.p2align 3
.L1017:
	movq	16(%rsp), %rax
	negq	%rax
	movq	%rax, 0(%rbp)
	jmp	.L1039
.L1069:
	call	__stack_chk_fail@PLT
.L1048:
	xorl	%edx, %edx
	jmp	.L1042
	.cfi_endproc
.LFE88:
	.size	try_eval_const_expr, .-try_eval_const_expr
	.p2align 4
	.globl	nested_base_len
	.type	nested_base_len, @function
nested_base_len:
.LFB89:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	testq	%rdi, %rdi
	je	.L1070
	cmpl	$1, (%rdi)
	je	.L1074
.L1070:
	ret
	.p2align 4,,10
	.p2align 3
.L1074:
	movq	24(%rdi), %rax
	movl	$1, %edx
	testq	%rax, %rax
	cmove	%rdx, %rax
	ret
	.cfi_endproc
.LFE89:
	.size	nested_base_len, .-nested_base_len
	.p2align 4
	.globl	edge_words_total
	.type	edge_words_total, @function
edge_words_total:
.LFB90:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	je	.L1075
	cmpl	$1, (%rdi)
	je	.L1080
.L1075:
	xorl	%eax, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L1080:
	movq	24(%rdi), %rsi
	movq	16(%rdi), %rdi
	jmp	edge_words_total.part.0.isra.0
	.cfi_endproc
.LFE90:
	.size	edge_words_total, .-edge_words_total
	.p2align 4
	.globl	edge_tail_words_top
	.type	edge_tail_words_top, @function
edge_tail_words_top:
.LFB91:
	.cfi_startproc
	endbr64
	xorl	%r9d, %r9d
	testq	%rdi, %rdi
	je	.L1093
	cmpl	$1, (%rdi)
	jne	.L1093
	movq	24(%rdi), %rcx
	movq	16(%rdi), %r8
	testq	%rcx, %rcx
	je	.L1093
	xorl	%edx, %edx
	jmp	.L1094
	.p2align 4,,10
	.p2align 3
.L1096:
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	je	.L1093
.L1094:
	movq	(%r8,%rdx,8), %rax
	testq	%rax, %rax
	je	.L1096
	cmpl	$1, (%rax)
	jne	.L1096
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
.L1097:
	movq	24(%rax), %rsi
	movq	16(%rax), %rdi
	call	edge_words_total.part.0.isra.0
	addq	%rax, %r9
.L1083:
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	je	.L1100
	movq	(%r8,%rdx,8), %rax
	testq	%rax, %rax
	je	.L1083
	cmpl	$1, (%rax)
	jne	.L1083
	jmp	.L1097
	.p2align 4,,10
	.p2align 3
.L1093:
	.cfi_def_cfa_offset 8
	movq	%r9, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L1100:
	.cfi_def_cfa_offset 16
	movq	%r9, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE91:
	.size	edge_tail_words_top, .-edge_tail_words_top
	.section	.rodata.str1.1
.LC118:
	.string	"%s[%zu] = "
.LC119:
	.string	";\n"
.LC120:
	.string	"%s[%zu] = B_ADDR(%s[%zu]);\n"
	.text
	.p2align 4
	.globl	emit_edge_list_init
	.type	emit_edge_list_init, @function
emit_edge_list_init:
.LFB92:
	.cfi_startproc
	endbr64
	testq	%rcx, %rcx
	je	.L1134
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rcx, %r15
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	cmpl	$1, (%rcx)
	jne	.L1102
	cmpq	$0, 24(%rcx)
	je	.L1102
	movq	%rsi, (%rsp)
	movq	%rdi, %rbx
	movq	%rdx, %r12
	movl	%r9d, %ebp
	movq	%r8, 8(%rsp)
	xorl	%r13d, %r13d
.L1115:
	movq	16(%r15), %rax
	movq	(%rax,%r13,8), %r10
	testq	%r10, %r10
	je	.L1110
	movl	(%r10), %eax
	testl	%eax, %eax
	je	.L1137
	cmpl	$1, %eax
	je	.L1138
.L1110:
	addq	$1, %r13
	addq	$1, %r12
	cmpq	24(%r15), %r13
	jb	.L1115
	movq	8(%rsp), %r8
.L1102:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r8, %rax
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
.L1137:
	.cfi_restore_state
	xorl	%r14d, %r14d
	testl	%ebp, %ebp
	jle	.L1108
	movq	%r12, 16(%rsp)
	movl	%r14d, %r12d
	movq	%r10, %r14
	.p2align 4,,10
	.p2align 3
.L1105:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	addl	$1, %r12d
	leaq	.LC26(%rip), %rdi
	call	fwrite@PLT
	cmpl	%r12d, %ebp
	jne	.L1105
	movq	16(%rsp), %r12
	movq	%r14, %r10
.L1108:
	movq	(%rsp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r12, %r8
	leaq	.LC118(%rip), %rdx
	movq	%rbx, %rdi
	movq	%r10, 16(%rsp)
	call	__fprintf_chk@PLT
	movq	16(%rsp), %r10
	movq	16(%r10), %rsi
	cmpl	$2, (%rsi)
	je	.L1139
	movq	96(%rsp), %rdx
	movq	%rbx, %rdi
	call	emit_expr
.L1109:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1110
	.p2align 4,,10
	.p2align 3
.L1134:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	movq	%r8, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L1138:
	.cfi_def_cfa_offset 96
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	24(%r10), %rax
	movl	$1, %edx
	testq	%rax, %rax
	cmovne	%rax, %rdx
	xorl	%r14d, %r14d
	movq	%rdx, 16(%rsp)
	testl	%ebp, %ebp
	jle	.L1114
	movq	%r12, 24(%rsp)
	movl	%r14d, %r12d
	movq	%r10, %r14
	.p2align 4,,10
	.p2align 3
.L1111:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	addl	$1, %r12d
	leaq	.LC26(%rip), %rdi
	call	fwrite@PLT
	cmpl	%r12d, %ebp
	jne	.L1111
	movq	24(%rsp), %r12
	movq	%r14, %r10
.L1114:
	movq	%r10, 24(%rsp)
	subq	$8, %rsp
	.cfi_def_cfa_offset 104
	movq	%r12, %r8
	movq	%rbx, %rdi
	movq	16(%rsp), %r14
	leaq	.LC120(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 112
	movq	16(%rsp), %r9
	movq	%r9, %rcx
	call	__fprintf_chk@PLT
	popq	%rax
	.cfi_def_cfa_offset 104
	pushq	104(%rsp)
	.cfi_def_cfa_offset 112
	movq	%r14, %rdx
	movq	40(%rsp), %r10
	movl	%ebp, %r9d
	movq	%rbx, %rdi
	movq	32(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	%r10, %rcx
	movq	%r10, 32(%rsp)
	leaq	(%r14,%rax), %r8
	call	emit_edge_list_init
	popq	%rcx
	.cfi_def_cfa_offset 104
	popq	%rsi
	.cfi_def_cfa_offset 96
	movq	16(%rsp), %r10
	movq	%rax, %rdx
	cmpl	$1, (%r10)
	jne	.L1112
	movq	24(%r10), %rsi
	movq	16(%r10), %rdi
	call	edge_words_total.part.0.isra.0
	addq	%rax, 8(%rsp)
.L1112:
	movq	8(%rsp), %rax
	cmpq	%rdx, %rax
	cmovnb	%rax, %rdx
	movq	%rdx, 8(%rsp)
	jmp	.L1110
	.p2align 4,,10
	.p2align 3
.L1139:
	movq	%rbx, %rdi
	call	emit_ival_expr.part.0
	jmp	.L1109
	.cfi_endproc
.LFE92:
	.size	emit_edge_list_init, .-emit_edge_list_init
	.section	.rodata.str1.8
	.align 8
.LC121:
	.string	"static void __attribute__((constructor(101))) __b_register_globals(void) {\n"
	.section	.rodata.str1.1
.LC122:
	.string	"}\n"
	.section	.rodata.str1.8
	.align 8
.LC123:
	.string	"    (void)B_PTR_N(%s, sizeof(%s));\n"
	.align 8
.LC124:
	.string	"    (void)B_PTR_N(__%s_store, sizeof(__%s_store));\n"
	.align 8
.LC125:
	.string	"static void __attribute__((constructor(102))) __bcc_bind_functions(void) {\n"
	.align 8
.LC126:
	.string	"static void __b_initialize_globals(void) {\n"
	.section	.rodata.str1.1
.LC127:
	.string	"    "
.LC128:
	.string	" = B_FUNCTION("
	.section	.rodata.str1.8
	.align 8
.LC129:
	.string	"    static struct __bcc_source_function __bcc_function_%zu = {(void*)"
	.align 8
.LC130:
	.string	", 0, 0};\n    __bcc_register_function(&__bcc_function_%zu);\n"
	.align 8
.LC131:
	.string	"    static struct __bcc_library_binding __bcc_binding_%zu = {"
	.align 8
.LC132:
	.string	", 0, 0};\n    __bcc_register_binding(&__bcc_binding_%zu);\n"
	.align 8
.LC133:
	.string	"    static struct __bcc_library_binding __bcc_data_%zu = {"
	.align 8
.LC134:
	.string	", 0, 0};\n    __bcc_register_binding(&__bcc_data_%zu);\n"
	.align 8
.LC135:
	.string	"}\nstatic struct __bcc_initializer __bcc_module = {__b_initialize_globals, 0, 0};\nstatic void __attribute__((constructor(102))) __bcc_register_module(void) {\n    __bcc_register_initializer(&__bcc_module);\n}\n\n"
	.align 8
.LC136:
	.string	"    %s[0] = B_PTR_N(__%s_store, sizeof(__%s_store));\n"
	.section	.rodata.str1.1
.LC137:
	.string	"__%s_store"
.LC138:
	.string	"    %s[0] = "
	.text
	.p2align 4
	.type	emit_global_initializers, @function
emit_global_initializers:
.LFB101:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC122(%rip), %rax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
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
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	cmpl	$16, current_word_bits(%rip)
	movq	%rdx, 8(%rsp)
	movq	%rax, (%rsp)
	je	.L1205
.L1141:
	movq	%rbx, %rcx
	movl	$75, %edx
	movl	$1, %esi
	xorl	%ebp, %ebp
	leaq	.LC125(%rip), %rdi
	leaq	.LC127(%rip), %r15
	call	fwrite@PLT
	cmpq	$0, 8(%r14)
	leaq	.LC128(%rip), %r13
	jne	.L1148
	jmp	.L1154
	.p2align 4,,10
	.p2align 3
.L1151:
	movq	8(%r14), %rax
	addq	$1, %rbp
	cmpq	%rax, %rbp
	jnb	.L1206
.L1148:
	movq	(%r14), %rax
	movq	(%rax,%rbp,8), %r12
	cmpl	$1, (%r12)
	jne	.L1151
	movq	%r15, %rdi
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movq	8(%r12), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.L1152
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L1152:
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$14, %edx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	8(%r12), %rax
	movq	%rbx, %rdi
	movq	(%rax), %rsi
	call	emit_function_body_name
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC24(%rip), %rdi
	call	fwrite@PLT
	movq	%rbp, %rcx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC129(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	8(%r12), %rax
	movq	%rbx, %rdi
	movq	(%rax), %rsi
	call	emit_function_body_name
	movq	%rbp, %rcx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC130(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rcx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC131(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	8(%r12), %rax
	movq	%rbx, %rdi
	movq	(%rax), %rsi
	call	emit_c_string
	leaq	.LC88(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	call	fwrite@PLT
	movq	8(%r12), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.L1153
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L1153:
	movq	%rbp, %rcx
	leaq	.LC132(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	addq	$1, %rbp
	call	__fprintf_chk@PLT
	movq	8(%r14), %rax
	cmpq	%rax, %rbp
	jb	.L1148
.L1206:
	testq	%rax, %rax
	je	.L1154
	xorl	%r15d, %r15d
	leaq	.LC88(%rip), %r13
	leaq	.LC134(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L1157:
	movq	(%r14), %rax
	movq	(%rax,%r15,8), %rax
	cmpl	$2, (%rax)
	jne	.L1155
	movq	8(%rax), %rax
	movl	4(%rax), %edi
	testl	%edi, %edi
	jne	.L1155
	movq	16(%rax), %rbp
	movq	%r15, %rcx
	leaq	.LC133(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	emit_c_string
	movq	%rbx, %rcx
	movl	$2, %edx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	testq	%rbp, %rbp
	je	.L1156
	movq	%rbp, %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
.L1156:
	movq	%r15, %rcx
	movq	%r12, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
.L1155:
	addq	$1, %r15
	cmpq	8(%r14), %r15
	jb	.L1157
.L1154:
	movq	(%rsp), %rdi
	movq	%rbx, %rcx
	movl	$2, %edx
	xorl	%ebp, %ebp
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$43, %edx
	movl	$1, %esi
	leaq	.LC126(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 8(%r14)
	jne	.L1149
	jmp	.L1150
	.p2align 4,,10
	.p2align 3
.L1159:
	addq	$1, %rbp
	cmpq	8(%r14), %rbp
	jnb	.L1150
.L1149:
	movq	(%r14), %rax
	movq	(%rax,%rbp,8), %rax
	cmpl	$2, (%rax)
	jne	.L1159
	movq	8(%rax), %r12
	movq	16(%r12), %rdi
	call	get_mangled_name
	cmpl	$2, 24(%r12)
	movq	56(%r12), %r13
	movq	%rax, %r15
	je	.L1207
	testq	%r13, %r13
	je	.L1159
	movl	0(%r13), %eax
	cmpl	$1, %eax
	je	.L1208
	testl	%eax, %eax
	jne	.L1159
	movl	$2, %esi
	movq	%r15, %rcx
	leaq	.LC138(%rip), %rdx
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	movq	16(%r13), %rsi
	cmpl	$2, (%rsi)
	je	.L1209
	movq	8(%rsp), %rdx
	movq	%rbx, %rdi
	call	emit_expr
.L1167:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	addq	$1, %rbp
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	cmpq	8(%r14), %rbp
	jb	.L1149
.L1150:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rcx
	movl	$207, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC135(%rip), %rdi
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L1207:
	.cfi_restore_state
	movq	%rax, %r9
	movq	%rax, %r8
	movq	%rax, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC136(%rip), %rdx
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	testq	%r13, %r13
	je	.L1159
	cmpl	$1, 0(%r13)
	jne	.L1159
	movq	%r15, %rsi
	leaq	.LC137(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	xorl	%r8d, %r8d
	movq	%rax, %rsi
	movq	56(%r12), %rax
	testq	%rax, %rax
	je	.L1162
	cmpl	$1, (%rax)
	je	.L1210
.L1162:
	cmpq	$0, 32(%r12)
	movq	48(%r12), %rax
	je	.L1163
	cmpq	%rax, %r8
	movq	%r8, %rdx
	cmovb	%rax, %r8
	testq	%rax, %rax
	cmovle	%rdx, %r8
.L1163:
	subq	$8, %rsp
	.cfi_def_cfa_offset 88
	movq	%r13, %rcx
	movl	$1, %r9d
	pushq	16(%rsp)
	.cfi_def_cfa_offset 96
	xorl	%edx, %edx
	movq	%rbx, %rdi
	call	emit_edge_list_init
	popq	%rcx
	.cfi_def_cfa_offset 88
	popq	%rsi
	.cfi_def_cfa_offset 80
	jmp	.L1159
	.p2align 4,,10
	.p2align 3
.L1208:
	subq	$8, %rsp
	.cfi_def_cfa_offset 88
	movq	24(%r13), %r8
	xorl	%edx, %edx
	movl	$1, %r9d
	pushq	16(%rsp)
	.cfi_def_cfa_offset 96
	movq	%r13, %rcx
	movq	%r15, %rsi
	movq	%rbx, %rdi
	call	emit_edge_list_init
	popq	%rax
	.cfi_def_cfa_offset 88
	popq	%rdx
	.cfi_def_cfa_offset 80
	jmp	.L1159
	.p2align 4,,10
	.p2align 3
.L1205:
	movq	%rdi, %rcx
	movl	$75, %edx
	movl	$1, %esi
	xorl	%ebp, %ebp
	leaq	.LC121(%rip), %rdi
	leaq	.LC123(%rip), %r12
	call	fwrite@PLT
	cmpq	$0, 8(%r14)
	jne	.L1142
	.p2align 4,,10
	.p2align 3
.L1147:
	leaq	.LC122(%rip), %rax
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rax, %rdi
	movq	%rax, (%rsp)
	call	fwrite@PLT
	jmp	.L1141
	.p2align 4,,10
	.p2align 3
.L1213:
	movq	8(%rdx), %r15
	movq	16(%r15), %rdi
	call	get_mangled_name
	movq	%r12, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	%rax, %r8
	movq	%rax, %rcx
	movq	%rax, %r13
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	cmpl	$2, 24(%r15)
	je	.L1211
.L1144:
	addq	$1, %rbp
	cmpq	8(%r14), %rbp
	jnb	.L1147
.L1142:
	movq	(%r14), %rax
	movq	(%rax,%rbp,8), %rdx
	movl	(%rdx), %eax
	cmpl	$1, %eax
	je	.L1212
	cmpl	$2, %eax
	jne	.L1144
	jmp	.L1213
	.p2align 4,,10
	.p2align 3
.L1211:
	movq	%r13, %r8
	movq	%r13, %rcx
	leaq	.LC124(%rip), %rdx
	movq	%rbx, %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L1144
	.p2align 4,,10
	.p2align 3
.L1212:
	movq	8(%rdx), %rax
	movq	(%rax), %rdi
	call	get_mangled_name
	movq	%r12, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	%rax, %rcx
	movq	%rax, %r8
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L1144
	.p2align 4,,10
	.p2align 3
.L1209:
	movq	%rbx, %rdi
	call	emit_ival_expr.part.0
	jmp	.L1167
.L1210:
	movq	24(%rax), %r8
	jmp	.L1162
	.cfi_endproc
.LFE101:
	.size	emit_global_initializers, .-emit_global_initializers
	.section	.rodata.str1.1
.LC139:
	.string	"<"
.LC140:
	.string	"<="
.LC141:
	.string	">"
.LC142:
	.string	">="
.LC143:
	.string	"??"
.LC144:
	.string	"{ word __bcc_target = "
.LC145:
	.string	"break;\n"
.LC146:
	.string	"return"
.LC147:
	.string	"{\n"
.LC148:
	.string	"return "
	.section	.rodata.str1.8
	.align 8
.LC149:
	.string	"%s = B_LOCAL_PTR_N(__%s_store, sizeof(__%s_store));\n"
	.section	.rodata.str1.1
.LC150:
	.string	" else {\n"
.LC151:
	.string	" 0"
.LC152:
	.string	"goto %s;\n"
.LC153:
	.string	"continue outside loop"
	.section	.rodata.str1.8
	.align 8
.LC154:
	.string	"if (__bcc_target == __bcc_label_target_%zu) goto __b_label_%zu;\n"
	.align 8
.LC155:
	.string	"fputs(\"bcc: invalid label value\\n\", stderr); abort();\n"
	.section	.rodata.str1.1
.LC156:
	.string	"__bsw%d_case%zu"
.LC157:
	.string	"for(;;) {\n"
.LC158:
	.string	"word __sw = "
.LC159:
	.string	"__bsw%d_end"
.LC160:
	.string	"goto __bsw%d_dispatch;\n"
.LC161:
	.string	"goto __bsw%d_end;\n"
.LC162:
	.string	"duplicate default in switch"
.LC163:
	.string	"if ("
.LC164:
	.string	"__sw %s (word)%ld"
	.section	.rodata.str1.8
	.align 8
.LC165:
	.string	"(__sw >= (word)%ld && __sw <= (word)%ld)"
	.section	.rodata.str1.1
.LC166:
	.string	"__sw == (word)%ld"
.LC167:
	.string	") goto "
.LC168:
	.string	"__bsw%d_end:\n"
.LC169:
	.string	"__b_label_%d:\n"
.LC170:
	.string	"__bsw%d_dispatch:\n"
.LC171:
	.string	") {\n"
	.text
	.p2align 4
	.globl	emit_stmt
	.type	emit_stmt, @function
emit_stmt:
.LFB95:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	%edx, %r15d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.L1218(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%ecx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$248, %rsp
	.cfi_def_cfa_offset 304
	movq	%r8, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 232(%rsp)
	movq	%r8, %rax
	testq	%rax, %rax
	setne	%r12b
.L1347:
	movl	g_no_line(%rip), %eax
	testl	%eax, %eax
	jne	.L1215
	testb	%r12b, %r12b
	jne	.L1522
.L1215:
	cmpl	$12, (%rbx)
	ja	.L1214
	movl	(%rbx), %eax
	movslq	0(%r13,%rax,4), %rax
	addq	%r13, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L1218:
	.long	.L1229-.L1218
	.long	.L1228-.L1218
	.long	.L1227-.L1218
	.long	.L1226-.L1218
	.long	.L1225-.L1218
	.long	.L1224-.L1218
	.long	.L1223-.L1218
	.long	.L1214-.L1218
	.long	.L1222-.L1218
	.long	.L1221-.L1218
	.long	.L1220-.L1218
	.long	.L1219-.L1218
	.long	.L1217-.L1218
	.text
	.p2align 4,,10
	.p2align 3
.L1522:
	movl	4(%rbx), %ecx
	movq	8(%rsp), %r8
	movl	$2, %esi
	movq	%r14, %rdi
	leaq	.LC27(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L1215
.L1217:
	movl	g_switch_id(%rip), %eax
	xorl	%ebp, %ebp
	addl	$1, %eax
	movl	%eax, 48(%rsp)
	movl	%eax, g_switch_id(%rip)
	xorl	%eax, %eax
	call	vec_new@PLT
	movq	%rax, %r12
	xorl	%eax, %eax
	call	vec_new@PLT
	movq	24(%rbx), %rdi
	movq	%r12, %rsi
	movq	%rax, 16(%rsp)
	call	collect_cases
	leaq	96(%rsp), %rax
	cmpq	$0, 8(%r12)
	movq	%rax, 24(%rsp)
	je	.L1303
	movl	%r15d, 52(%rsp)
	movq	24(%rsp), %r13
	movq	%r14, 32(%rsp)
	movq	%rbp, %r14
	movq	16(%rsp), %rbp
	movq	%rbx, 40(%rsp)
	movl	48(%rsp), %ebx
	.p2align 4,,10
	.p2align 3
.L1300:
	movl	$16, %edi
	call	xmalloc@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 312
	movl	%ebx, %r9d
	movq	%r13, %rdi
	movq	%rax, %r15
	movq	(%r12), %rax
	movl	$128, %ecx
	leaq	.LC156(%rip), %r8
	movl	$2, %edx
	movl	$128, %esi
	movq	(%rax,%r14,8), %rax
	movq	%rax, (%r15)
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 320
	addq	$1, %r14
	call	__snprintf_chk@PLT
	movq	%r13, %rdi
	call	strlen@PLT
	movq	g_compilation_arena(%rip), %rdi
	xorl	%edx, %edx
	movq	%r13, %rsi
	movq	%rax, %rcx
	call	arena_xstrdup_range@PLT
	movq	%rbp, %rdi
	movq	%r15, %rsi
	movq	%rax, 8(%r15)
	call	vec_push@PLT
	popq	%rdi
	.cfi_def_cfa_offset 312
	popq	%r8
	.cfi_def_cfa_offset 304
	cmpq	8(%r12), %r14
	jb	.L1300
	movq	32(%rsp), %r14
	movq	40(%rsp), %rbx
	movl	52(%rsp), %r15d
.L1303:
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1523
	.p2align 4,,10
	.p2align 3
.L1301:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebp, %r15d
	jne	.L1301
	movq	%r14, %rcx
	movl	$10, %edx
	movl	$1, %esi
	leaq	.LC157(%rip), %rdi
	call	fwrite@PLT
	leal	1(%r15), %eax
	movl	%eax, 52(%rsp)
.L1304:
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L1307:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	movl	%ebp, %eax
	addl	$1, %ebp
	cmpl	%eax, %r15d
	jne	.L1307
	movq	%r14, %rcx
	movl	$12, %edx
	movl	$1, %esi
	xorl	%ebp, %ebp
	leaq	.LC158(%rip), %rdi
	call	fwrite@PLT
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	leaq	.LC119(%rip), %rax
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rax, %rdi
	movq	%rax, 40(%rsp)
	call	fwrite@PLT
	movl	48(%rsp), %r9d
	movq	24(%rsp), %rdi
	leaq	.LC159(%rip), %r8
	movl	$64, %ecx
	movl	$2, %edx
	movl	$64, %esi
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L1308:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	movl	%ebp, %eax
	addl	$1, %ebp
	cmpl	%eax, %r15d
	jne	.L1308
	movl	48(%rsp), %ecx
	leaq	.LC160(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movq	24(%rbx), %rsi
	movq	24(%rsp), %rax
	xorl	%ebx, %ebx
	movq	8(%rsp), %r8
	movq	16(%rsp), %rcx
	movq	%r14, %rdi
	movl	$1, 64(%rsp)
	movq	%rax, 72(%rsp)
	movq	g_ctrl(%rip), %rax
	movl	52(%rsp), %edx
	movq	%rax, 80(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, g_ctrl(%rip)
	call	emit_stmt_switchctx
	movq	80(%rsp), %rax
	movq	%rax, g_ctrl(%rip)
	.p2align 4,,10
	.p2align 3
.L1309:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	movl	%ebx, %eax
	addl	$1, %ebx
	cmpl	%eax, %r15d
	jne	.L1309
	leaq	.LC161(%rip), %rax
	movl	48(%rsp), %ecx
	movq	%r14, %rdi
	xorl	%ebx, %ebx
	movq	%rax, 56(%rsp)
	movq	%rax, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L1310:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	movl	%ebx, %eax
	addl	$1, %ebx
	cmpl	%eax, %r15d
	jne	.L1310
	movl	48(%rsp), %ecx
	xorl	%eax, %eax
	leaq	.LC170(%rip), %rdx
	movq	%r14, %rdi
	movl	$2, %esi
	call	__fprintf_chk@PLT
	cmpq	$0, 8(%r12)
	je	.L1524
.L1355:
	movq	$0, 24(%rsp)
	xorl	%ebx, %ebx
	movl	%r15d, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L1325:
	movq	(%r12), %rax
	movq	(%rax,%rbx,8), %r15
	movq	16(%rsp), %rax
	movq	8(%rax), %rcx
	movq	(%rax), %rsi
	testq	%rcx, %rcx
	je	.L1383
	xorl	%eax, %eax
	jmp	.L1314
	.p2align 4,,10
	.p2align 3
.L1313:
	addq	$1, %rax
	cmpq	%rax, %rcx
	je	.L1383
.L1314:
	movq	(%rsi,%rax,8), %rdx
	cmpq	(%rdx), %r15
	jne	.L1313
	movq	8(%rdx), %rax
	cmpl	$61, 20(%r15)
	movq	%rax, 8(%rsp)
	jne	.L1315
.L1535:
	cmpq	$0, 24(%rsp)
	jne	.L1525
	movq	8(%rsp), %rax
	movq	%rax, 24(%rsp)
.L1316:
	addq	$1, %rbx
	cmpq	8(%r12), %rbx
	jb	.L1325
	movl	32(%rsp), %r15d
	leaq	.LC26(%rip), %r13
	leal	2(%r15), %ebx
	testl	%ebx, %ebx
	jle	.L1329
.L1327:
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L1330:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebx, %ebp
	jne	.L1330
.L1329:
	movq	24(%rsp), %rax
	testq	%rax, %rax
	je	.L1331
	movq	%rax, %rcx
	leaq	.LC152(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
.L1332:
	movl	52(%rsp), %eax
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	testl	%eax, %eax
	jle	.L1333
	.p2align 4,,10
	.p2align 3
.L1334:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	movl	%ebp, %eax
	addl	$1, %ebp
	cmpl	%eax, %r15d
	jne	.L1334
.L1333:
	movl	48(%rsp), %ecx
	leaq	.LC168(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	call	__fprintf_chk@PLT
	testl	%ebx, %ebx
	jle	.L1526
	.p2align 4,,10
	.p2align 3
.L1335:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebp, %ebx
	jne	.L1335
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	xorl	%ebx, %ebx
	leaq	.LC145(%rip), %rdi
	call	fwrite@PLT
	testl	%r15d, %r15d
	jle	.L1339
	.p2align 4,,10
	.p2align 3
.L1340:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1340
.L1339:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC122(%rip), %rdi
	call	fwrite@PLT
.L1214:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	addq	$248, %rsp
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
.L1229:
	.cfi_restore_state
	xorl	%ebx, %ebx
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1521
	.p2align 4,,10
	.p2align 3
.L1249:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1249
.L1521:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
.L1518:
	addq	$248, %rsp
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
	jmp	fwrite@PLT
.L1228:
	.cfi_restore_state
	xorl	%r8d, %r8d
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1527
	movq	%rbx, 16(%rsp)
	movl	%r8d, %ebx
	.p2align 4,,10
	.p2align 3
.L1247:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1247
	movq	16(%rsp), %rbx
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC147(%rip), %rdi
	call	fwrite@PLT
	movq	24(%rbx), %rax
	testq	%rax, %rax
	je	.L1254
.L1253:
	leal	1(%r15), %edi
	movb	%r12b, 40(%rsp)
	xorl	%r13d, %r13d
	movl	%edi, 32(%rsp)
	movl	%r15d, 16(%rsp)
.L1261:
	movq	16(%rbx), %rdx
	movq	(%rdx,%r13,8), %r12
	testl	%ebp, %ebp
	je	.L1374
	subq	$1, %rax
	xorl	%ecx, %ecx
	cmpq	%r13, %rax
	je	.L1528
.L1256:
	movq	8(%rsp), %r8
	movl	32(%rsp), %edx
	movq	%r12, %rsi
	movq	%r14, %rdi
	call	emit_stmt
.L1259:
	movq	24(%rbx), %rax
	addq	$1, %r13
	cmpq	%rax, %r13
	jb	.L1261
	movl	16(%rsp), %r15d
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1263
.L1254:
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L1264:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1264
.L1263:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC122(%rip), %rdi
	jmp	.L1518
.L1227:
	xorl	%r13d, %r13d
	cmpq	$0, 24(%rbx)
	leaq	.LC26(%rip), %rbp
	je	.L1214
	.p2align 4,,10
	.p2align 3
.L1246:
	movq	16(%rbx), %rax
	movq	(%rax,%r13,8), %r12
	movq	(%r12), %rdi
	call	get_mangled_name
	movl	g_strict(%rip), %r11d
	movq	%rax, 16(%rsp)
	testl	%r11d, %r11d
	je	.L1529
	cmpq	$0, 8(%r12)
	je	.L1351
.L1350:
	xorl	%r12d, %r12d
	testl	%r15d, %r15d
	jle	.L1270
	.p2align 4,,10
	.p2align 3
.L1268:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r15d
	jne	.L1268
.L1270:
	movq	16(%rsp), %rcx
	movl	$2, %esi
	movq	%r14, %rdi
	xorl	%eax, %eax
	leaq	.LC149(%rip), %rdx
	movq	%rcx, %r9
	movq	%rcx, %r8
	call	__fprintf_chk@PLT
.L1269:
	addq	$1, %r13
	cmpq	24(%rbx), %r13
	jb	.L1246
	jmp	.L1214
.L1226:
	xorl	%r12d, %r12d
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1530
	.p2align 4,,10
	.p2align 3
.L1244:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r15d
	jne	.L1244
	movq	%r14, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC163(%rip), %rdi
	call	fwrite@PLT
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	movq	%r14, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC171(%rip), %rdi
	call	fwrite@PLT
	testl	%ebp, %ebp
	jne	.L1357
	leal	1(%r15), %ebp
	movq	24(%rbx), %rsi
	movq	8(%rsp), %r8
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movq	%r14, %rdi
	call	emit_stmt
	jmp	.L1359
.L1225:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	movq	8(%rsp), %r8
	movl	%r15d, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%ecx, %ecx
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
	jmp	emit_while
.L1222:
	.cfi_restore_state
	xorl	%ebx, %ebx
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1285
	.p2align 4,,10
	.p2align 3
.L1236:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1236
.L1285:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC145(%rip), %rdi
	jmp	.L1518
.L1221:
	movq	g_ctrl(%rip), %rbx
	testq	%rbx, %rbx
	jne	.L1286
	jmp	.L1287
	.p2align 4,,10
	.p2align 3
.L1288:
	movq	16(%rbx), %rbx
	testq	%rbx, %rbx
	je	.L1287
.L1286:
	movl	(%rbx), %r9d
	testl	%r9d, %r9d
	jne	.L1288
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1292
	.p2align 4,,10
	.p2align 3
.L1291:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebp, %r15d
	jne	.L1291
.L1292:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	movq	8(%rbx), %rcx
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r14, %rdi
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC152(%rip), %rdx
	popq	%rbp
	.cfi_def_cfa_offset 40
	movl	$2, %esi
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	jmp	__fprintf_chk@PLT
.L1220:
	.cfi_restore_state
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1293
	.p2align 4,,10
	.p2align 3
.L1233:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebp, %r15d
	jne	.L1233
.L1293:
	movq	%r14, %rcx
	movl	$22, %edx
	movl	$1, %esi
	xorl	%r12d, %r12d
	leaq	.LC144(%rip), %rdi
	leaq	.LC154(%rip), %r13
	call	fwrite@PLT
	movq	16(%rbx), %rsi
	movq	%r14, %rdi
	movq	8(%rsp), %rdx
	leaq	.LC26(%rip), %rbp
	call	emit_expr
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 8+function_labels(%rip)
	je	.L1235
	.p2align 4,,10
	.p2align 3
.L1234:
	xorl	%ebx, %ebx
	testl	%r15d, %r15d
	js	.L1295
	.p2align 4,,10
	.p2align 3
.L1294:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jge	.L1294
.L1295:
	addq	$1, %r12
	xorl	%eax, %eax
	movq	%r13, %rdx
	movl	$2, %esi
	movq	%r12, %r8
	movq	%r12, %rcx
	movq	%r14, %rdi
	call	__fprintf_chk@PLT
	cmpq	8+function_labels(%rip), %r12
	jb	.L1234
.L1235:
	testl	%r15d, %r15d
	js	.L1296
	xorl	%ebx, %ebx
	leaq	.LC26(%rip), %r13
	.p2align 4,,10
	.p2align 3
.L1297:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jge	.L1297
	movq	%r14, %rcx
	movl	$54, %edx
	movl	$1, %esi
	leaq	.LC155(%rip), %rdi
	call	fwrite@PLT
	testl	%r15d, %r15d
	je	.L1263
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L1299:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1299
	jmp	.L1263
.L1224:
	xorl	%ebp, %ebp
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1282
	.p2align 4,,10
	.p2align 3
.L1241:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebp
	cmpl	%ebp, %r15d
	jne	.L1241
.L1282:
	movq	%r14, %rcx
	movl	$6, %edx
	movl	$1, %esi
	leaq	.LC146(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 16(%rbx)
	je	.L1531
	movq	%r14, %rsi
	movl	$32, %edi
	call	fputc@PLT
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	jmp	.L1521
.L1219:
	leaq	.LC26(%rip), %rax
	xorl	%ebp, %ebp
	movq	%rax, 16(%rsp)
	testl	%r15d, %r15d
	jle	.L1532
	.p2align 4,,10
	.p2align 3
.L1230:
	movq	16(%rsp), %rdi
	movq	%r14, %rcx
	movl	$2, %edx
	addl	$1, %ebp
	movl	$1, %esi
	call	fwrite@PLT
	cmpl	%ebp, %r15d
	jne	.L1230
	movq	16(%rbx), %rax
	movq	%rax, 24(%rsp)
	movq	8+function_labels(%rip), %rax
	movq	%rax, 32(%rsp)
	testq	%rax, %rax
	je	.L1533
.L1231:
	movq	function_labels(%rip), %rdx
	xorl	%ebp, %ebp
	jmp	.L1345
	.p2align 4,,10
	.p2align 3
.L1343:
	addq	$1, %rbp
	cmpq	%rbp, 32(%rsp)
	je	.L1232
.L1345:
	movq	(%rdx,%rbp,8), %rsi
	movq	24(%rsp), %rdi
	movq	%rdx, 16(%rsp)
	call	strcmp@PLT
	movq	16(%rsp), %rdx
	testl	%eax, %eax
	jne	.L1343
	leal	1(%rbp), %ecx
.L1344:
	leaq	.LC169(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	addl	$1, %r15d
	movl	$2, %esi
	call	__fprintf_chk@PLT
	leaq	.LC26(%rip), %rax
	movq	%rax, 16(%rsp)
	testl	%r15d, %r15d
	jle	.L1349
.L1346:
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L1348:
	movq	16(%rsp), %rdi
	movq	%r14, %rcx
	movl	$2, %edx
	addl	$1, %ebp
	movl	$1, %esi
	call	fwrite@PLT
	cmpl	%r15d, %ebp
	jne	.L1348
.L1349:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	xorl	%ebp, %ebp
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	movq	24(%rbx), %rbx
	jmp	.L1347
.L1223:
	xorl	%r12d, %r12d
	leaq	.LC26(%rip), %r13
	testl	%r15d, %r15d
	jle	.L1283
	.p2align 4,,10
	.p2align 3
.L1238:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r15d
	jne	.L1238
.L1283:
	testl	%ebp, %ebp
	jne	.L1534
.L1240:
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	jmp	.L1521
	.p2align 4,,10
	.p2align 3
.L1383:
	movq	$0, 8(%rsp)
	cmpl	$61, 20(%r15)
	je	.L1535
.L1315:
	movl	32(%rsp), %eax
	xorl	%ebp, %ebp
	leal	2(%rax), %r13d
	testl	%r13d, %r13d
	jle	.L1320
	.p2align 4,,10
	.p2align 3
.L1317:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	addl	$1, %ebp
	leaq	.LC26(%rip), %rdi
	call	fwrite@PLT
	cmpl	%ebp, %r13d
	jne	.L1317
.L1320:
	movq	%r14, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC163(%rip), %rdi
	call	fwrite@PLT
	movl	20(%r15), %eax
	testl	%eax, %eax
	je	.L1536
	leaq	.LC141(%rip), %rcx
	cmpl	$26, %eax
	je	.L1321
	ja	.L1322
	leaq	.LC139(%rip), %rcx
	cmpl	$24, %eax
	je	.L1321
	cmpl	$25, %eax
	leaq	.LC143(%rip), %rcx
	leaq	.LC140(%rip), %rax
	cmove	%rax, %rcx
.L1321:
	movq	24(%r15), %r8
	leaq	.LC164(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
.L1323:
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC167(%rip), %rdi
	call	fwrite@PLT
	movq	8(%rsp), %rdi
	movq	%r14, %rsi
	call	fputs@PLT
	movq	40(%rsp), %rdi
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	call	fwrite@PLT
	jmp	.L1316
	.p2align 4,,10
	.p2align 3
.L1536:
	movl	16(%r15), %esi
	movq	24(%r15), %rcx
	testl	%esi, %esi
	je	.L1324
	movq	32(%r15), %r8
	leaq	.LC165(%rip), %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L1323
	.p2align 4,,10
	.p2align 3
.L1529:
	movq	8(%rsp), %rcx
	movl	%r15d, %edx
	movq	%r12, %rsi
	movq	%r14, %rdi
	call	emit_auto_storage
	cmpq	$0, 8(%r12)
	jne	.L1350
	movl	g_strict(%rip), %r10d
	testl	%r10d, %r10d
	je	.L1269
.L1351:
	xorl	%r12d, %r12d
	testl	%r15d, %r15d
	jle	.L1272
	.p2align 4,,10
	.p2align 3
.L1271:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r15d
	jne	.L1271
.L1272:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1269
.L1528:
	cmpl	$6, (%r12)
	movl	%ebp, %ecx
	jne	.L1256
	movl	g_no_line(%rip), %eax
	testl	%eax, %eax
	jne	.L1257
	cmpb	$0, 40(%rsp)
	je	.L1257
	movl	4(%r12), %ecx
	movq	8(%rsp), %r8
	movq	%r14, %rdi
	xorl	%eax, %eax
	leaq	.LC27(%rip), %rdx
	movl	$2, %esi
	call	__fprintf_chk@PLT
.L1257:
	leaq	.LC26(%rip), %rax
	xorl	%r15d, %r15d
	movq	%rax, 24(%rsp)
	movl	16(%rsp), %eax
	testl	%eax, %eax
	js	.L1260
	.p2align 4,,10
	.p2align 3
.L1258:
	movq	24(%rsp), %rdi
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	addl	$1, %r15d
	call	fwrite@PLT
	cmpl	%r15d, 16(%rsp)
	jge	.L1258
.L1260:
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC148(%rip), %rdi
	call	fwrite@PLT
	movq	16(%r12), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1259
	.p2align 4,,10
	.p2align 3
.L1324:
	leaq	.LC166(%rip), %rdx
	movl	$2, %esi
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L1323
	.p2align 4,,10
	.p2align 3
.L1374:
	xorl	%ecx, %ecx
	jmp	.L1256
.L1322:
	cmpl	$27, %eax
	leaq	.LC143(%rip), %rcx
	leaq	.LC142(%rip), %rax
	cmove	%rax, %rcx
	jmp	.L1321
.L1357:
	xorl	%ecx, %ecx
	leal	1(%r15), %ebp
	cmpq	$0, 32(%rbx)
	movq	24(%rbx), %rsi
	movq	8(%rsp), %r8
	sete	%cl
	movl	%ebp, %edx
	movq	%r14, %rdi
	call	emit_stmt
	testl	%r15d, %r15d
	jle	.L1275
	leaq	.LC26(%rip), %r13
.L1359:
	xorl	%r12d, %r12d
	.p2align 4,,10
	.p2align 3
.L1276:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %r12d
	cmpl	%r12d, %r15d
	jne	.L1276
	movq	%r14, %rsi
	movl	$125, %edi
	call	fputc@PLT
	cmpq	$0, 32(%rbx)
	je	.L1278
	movq	%r14, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC150(%rip), %rdi
	call	fwrite@PLT
	movq	32(%rbx), %rsi
	movq	8(%rsp), %r8
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movq	%r14, %rdi
	xorl	%ebx, %ebx
	call	emit_stmt
	.p2align 4,,10
	.p2align 3
.L1279:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	addl	$1, %ebx
	cmpl	%ebx, %r15d
	jne	.L1279
.L1352:
	movq	%r14, %rsi
	movl	$125, %edi
	call	fputc@PLT
.L1278:
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1519
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r14, %rsi
	movl	$10, %edi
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
	jmp	fputc@PLT
.L1534:
	.cfi_restore_state
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC148(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1240
.L1531:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC151(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1521
.L1331:
	movl	48(%rsp), %ecx
	movq	56(%rsp), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r14, %rdi
	call	__fprintf_chk@PLT
	jmp	.L1332
.L1526:
	movq	%r14, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC145(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1339
.L1530:
	movq	%r14, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC163(%rip), %rdi
	call	fwrite@PLT
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	movq	%r14, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC171(%rip), %rdi
	call	fwrite@PLT
	testl	%ebp, %ebp
	jne	.L1357
	leal	1(%r15), %ebp
	movq	24(%rbx), %rsi
	movq	8(%rsp), %r8
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movq	%r14, %rdi
	call	emit_stmt
.L1275:
	movq	%r14, %rsi
	movl	$125, %edi
	call	fputc@PLT
	cmpq	$0, 32(%rbx)
	je	.L1278
	movq	%r14, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC150(%rip), %rdi
	call	fwrite@PLT
	movq	32(%rbx), %rsi
	movq	8(%rsp), %r8
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movq	%r14, %rdi
	call	emit_stmt
	jmp	.L1352
.L1527:
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC147(%rip), %rdi
	call	fwrite@PLT
	movq	24(%rbx), %rax
	testq	%rax, %rax
	jne	.L1253
	jmp	.L1263
.L1532:
	movq	16(%rbx), %rax
	movq	%rax, 24(%rsp)
	movq	8+function_labels(%rip), %rax
	movq	%rax, 32(%rsp)
	testq	%rax, %rax
	jne	.L1231
.L1232:
	xorl	%ecx, %ecx
	jmp	.L1344
	.p2align 4,,10
	.p2align 3
.L1296:
	movq	%r14, %rcx
	movl	$54, %edx
	movl	$1, %esi
	leaq	.LC155(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1263
.L1523:
	movq	%r14, %rcx
	movl	$10, %edx
	movl	$1, %esi
	leaq	.LC157(%rip), %rdi
	call	fwrite@PLT
	leal	1(%r15), %eax
	movl	%eax, 52(%rsp)
	testl	%r15d, %r15d
	je	.L1304
	movq	%r14, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC158(%rip), %rdi
	call	fwrite@PLT
	movq	16(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%r14, %rdi
	call	emit_expr
	leaq	.LC119(%rip), %rax
	movq	%r14, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rax, %rdi
	movq	%rax, 40(%rsp)
	call	fwrite@PLT
	movl	48(%rsp), %ebp
	movq	24(%rsp), %rdi
	xorl	%eax, %eax
	movl	$64, %ecx
	movl	$2, %edx
	movl	$64, %esi
	movl	%ebp, %r9d
	leaq	.LC159(%rip), %r8
	call	__snprintf_chk@PLT
	movl	%ebp, %ecx
	leaq	.LC160(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	movq	%r14, %rdi
	call	__fprintf_chk@PLT
	movq	24(%rbx), %rsi
	movl	52(%rsp), %edx
	movq	%r14, %rdi
	movq	24(%rsp), %rax
	movq	8(%rsp), %r8
	movl	$1, 64(%rsp)
	movq	16(%rsp), %rcx
	movq	%rax, 72(%rsp)
	movq	g_ctrl(%rip), %rax
	movq	%rax, 80(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, g_ctrl(%rip)
	call	emit_stmt_switchctx
	movq	80(%rsp), %rax
	movl	%ebp, %ecx
	movq	%r14, %rdi
	movl	$2, %esi
	movq	%rax, g_ctrl(%rip)
	leaq	.LC161(%rip), %rax
	movq	%rax, %rdx
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%eax, %eax
	movl	%ebp, %ecx
	leaq	.LC170(%rip), %rdx
	movl	$2, %esi
	movq	%r14, %rdi
	call	__fprintf_chk@PLT
	cmpq	$0, 8(%r12)
	jne	.L1355
	leal	2(%r15), %ebx
	cmpl	$-1, %r15d
	je	.L1537
	movl	48(%rsp), %ecx
	movq	56(%rsp), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r14, %rdi
	call	__fprintf_chk@PLT
	jmp	.L1333
.L1524:
	movq	$0, 24(%rsp)
	leal	2(%r15), %ebx
	jmp	.L1327
.L1533:
	xorl	%ecx, %ecx
	leaq	.LC169(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r14, %rdi
	addl	$1, %r15d
	call	__fprintf_chk@PLT
	jmp	.L1346
.L1287:
	leaq	.LC153(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L1525:
	leaq	.LC162(%rip), %rdi
	xorl	%eax, %eax
	call	dief@PLT
.L1537:
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	movl	%edx, 52(%rsp)
	movq	%rcx, 24(%rsp)
	jmp	.L1327
.L1519:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE95:
	.size	emit_stmt, .-emit_stmt
	.section	.rodata.str1.1
.LC172:
	.string	"%s:\n"
	.text
	.p2align 4
	.type	emit_stmt_switchctx, @function
emit_stmt_switchctx:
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%r8, 8(%rsp)
	testq	%rsi, %rsi
	je	.L1538
	movq	%rdi, %rbx
	movq	%rsi, %r13
	movl	%edx, %ebp
	movq	%rcx, %r15
.L1539:
	cmpl	$13, 0(%r13)
	ja	.L1542
	movl	0(%r13), %eax
	leaq	.L1544(%rip), %rdx
	movslq	(%rdx,%rax,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L1544:
	.long	.L1542-.L1544
	.long	.L1548-.L1544
	.long	.L1542-.L1544
	.long	.L1547-.L1544
	.long	.L1546-.L1544
	.long	.L1542-.L1544
	.long	.L1542-.L1544
	.long	.L1542-.L1544
	.long	.L1542-.L1544
	.long	.L1542-.L1544
	.long	.L1542-.L1544
	.long	.L1545-.L1544
	.long	.L1542-.L1544
	.long	.L1543-.L1544
	.text
	.p2align 4,,10
	.p2align 3
.L1542:
	movq	8(%rsp), %r8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%ebp, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	xorl	%ecx, %ecx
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
	jmp	emit_stmt
	.p2align 4,,10
	.p2align 3
.L1543:
	.cfi_restore_state
	movq	8(%r15), %rcx
	movq	(%r15), %rsi
	testq	%rcx, %rcx
	je	.L1588
	xorl	%eax, %eax
	jmp	.L1558
	.p2align 4,,10
	.p2align 3
.L1557:
	addq	$1, %rax
	cmpq	%rax, %rcx
	je	.L1588
.L1558:
	movq	(%rsi,%rax,8), %rdx
	cmpq	%r13, (%rdx)
	jne	.L1557
	movq	8(%rdx), %rax
	movq	%rax, 16(%rsp)
.L1556:
	xorl	%r14d, %r14d
	leaq	.LC26(%rip), %r12
	testl	%ebp, %ebp
	jle	.L1619
	.p2align 4,,10
	.p2align 3
.L1559:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jne	.L1559
	movq	16(%rsp), %rcx
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC172(%rip), %rdx
	xorl	%r14d, %r14d
	call	__fprintf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L1562:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jle	.L1562
.L1561:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	movq	40(%r13), %r13
	jmp	.L1563
	.p2align 4,,10
	.p2align 3
.L1548:
	xorl	%r14d, %r14d
	leaq	.LC26(%rip), %r12
	testl	%ebp, %ebp
	jle	.L1620
	.p2align 4,,10
	.p2align 3
.L1554:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jne	.L1554
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC147(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 24(%r13)
	je	.L1572
.L1571:
	leal	1(%rbp), %r12d
	xorl	%r14d, %r14d
.L1574:
	movq	16(%r13), %rdx
	movq	8(%rsp), %r8
	movq	%r15, %rcx
	movq	%rbx, %rdi
	movq	(%rdx,%r14,8), %rsi
	movl	%r12d, %edx
	addq	$1, %r14
	call	emit_stmt_switchctx
	cmpq	24(%r13), %r14
	jb	.L1574
	leaq	.LC26(%rip), %r12
	testl	%ebp, %ebp
	jle	.L1573
.L1572:
	xorl	%r13d, %r13d
	.p2align 4,,10
	.p2align 3
.L1576:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r13d
	cmpl	%ebp, %r13d
	jne	.L1576
.L1573:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC122(%rip), %rdi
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L1547:
	.cfi_restore_state
	leal	1(%rbp), %eax
	xorl	%r14d, %r14d
	leaq	.LC26(%rip), %r12
	movl	%eax, 16(%rsp)
	testl	%ebp, %ebp
	jle	.L1621
	.p2align 4,,10
	.p2align 3
.L1552:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jne	.L1552
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC163(%rip), %rdi
	call	fwrite@PLT
	movq	8(%rsp), %r14
	movq	16(%r13), %rsi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	call	emit_expr
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC171(%rip), %rdi
	call	fwrite@PLT
	movq	24(%r13), %rsi
	movl	16(%rsp), %edx
	movq	%r14, %r8
	movq	%r15, %rcx
	movq	%rbx, %rdi
	xorl	%r14d, %r14d
	call	emit_stmt_switchctx
	.p2align 4,,10
	.p2align 3
.L1577:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jne	.L1577
	movq	%rbx, %rsi
	movl	$125, %edi
	call	fputc@PLT
	cmpq	$0, 32(%r13)
	je	.L1579
	movq	%rbx, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC150(%rip), %rdi
	call	fwrite@PLT
	movq	32(%r13), %rsi
	movl	16(%rsp), %edx
	movq	%r15, %rcx
	movq	8(%rsp), %r8
	movq	%rbx, %rdi
	xorl	%r13d, %r13d
	call	emit_stmt_switchctx
	.p2align 4,,10
	.p2align 3
.L1580:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r13d
	cmpl	%ebp, %r13d
	jne	.L1580
.L1581:
	movq	%rbx, %rsi
	movl	$125, %edi
	call	fputc@PLT
.L1579:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rsi
	movl	$10, %edi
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
	jmp	fputc@PLT
	.p2align 4,,10
	.p2align 3
.L1546:
	.cfi_restore_state
	movq	8(%rsp), %r8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %rcx
	movl	%ebp, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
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
	jmp	emit_while
	.p2align 4,,10
	.p2align 3
.L1545:
	.cfi_restore_state
	xorl	%r14d, %r14d
	leaq	.LC26(%rip), %r12
	testl	%ebp, %ebp
	jle	.L1622
	.p2align 4,,10
	.p2align 3
.L1549:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%ebp, %r14d
	jne	.L1549
	movq	16(%r13), %rax
	movq	%rax, 16(%rsp)
	movq	8+function_labels(%rip), %rax
	movq	%rax, 24(%rsp)
	testq	%rax, %rax
	je	.L1623
.L1550:
	movq	function_labels(%rip), %r14
	xorl	%r12d, %r12d
	jmp	.L1567
	.p2align 4,,10
	.p2align 3
.L1565:
	movq	24(%rsp), %rax
	addq	$1, %r12
	cmpq	%rax, %r12
	je	.L1551
.L1567:
	movq	(%r14,%r12,8), %rsi
	movq	16(%rsp), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L1565
	leal	1(%r12), %ecx
.L1566:
	leaq	.LC169(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	leal	1(%rbp), %eax
	leaq	.LC26(%rip), %r12
	movl	%eax, 16(%rsp)
	testl	%eax, %eax
	jle	.L1570
.L1568:
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L1569:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	movl	%r14d, %eax
	addl	$1, %r14d
	cmpl	%eax, %ebp
	jne	.L1569
.L1570:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC119(%rip), %rdi
	call	fwrite@PLT
	movq	24(%r13), %r13
	movl	16(%rsp), %ebp
.L1563:
	testq	%r13, %r13
	jne	.L1539
.L1538:
	addq	$40, %rsp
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
.L1588:
	.cfi_restore_state
	movq	$0, 16(%rsp)
	jmp	.L1556
	.p2align 4,,10
	.p2align 3
.L1619:
	movq	16(%rsp), %rcx
	xorl	%eax, %eax
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC172(%rip), %rdx
	call	__fprintf_chk@PLT
	testl	%ebp, %ebp
	jne	.L1561
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	jmp	.L1561
	.p2align 4,,10
	.p2align 3
.L1622:
	movq	16(%r13), %rax
	movq	%rax, 16(%rsp)
	movq	8+function_labels(%rip), %rax
	movq	%rax, 24(%rsp)
	testq	%rax, %rax
	jne	.L1550
	.p2align 4,,10
	.p2align 3
.L1551:
	xorl	%ecx, %ecx
	jmp	.L1566
	.p2align 4,,10
	.p2align 3
.L1621:
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC163(%rip), %rdi
	call	fwrite@PLT
	movq	8(%rsp), %r14
	movq	16(%r13), %rsi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	call	emit_expr
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC171(%rip), %rdi
	call	fwrite@PLT
	movq	24(%r13), %rsi
	movl	16(%rsp), %edx
	movq	%r14, %r8
	movq	%r15, %rcx
	movq	%rbx, %rdi
	call	emit_stmt_switchctx
	movq	%rbx, %rsi
	movl	$125, %edi
	call	fputc@PLT
	cmpq	$0, 32(%r13)
	je	.L1579
	movq	%rbx, %rcx
	movl	$8, %edx
	movl	$1, %esi
	leaq	.LC150(%rip), %rdi
	call	fwrite@PLT
	movq	32(%r13), %rsi
	movl	16(%rsp), %edx
	movq	%r15, %rcx
	movq	8(%rsp), %r8
	movq	%rbx, %rdi
	call	emit_stmt_switchctx
	jmp	.L1581
	.p2align 4,,10
	.p2align 3
.L1620:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC147(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 24(%r13)
	jne	.L1571
	jmp	.L1573
.L1623:
	xorl	%ecx, %ecx
	leaq	.LC169(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	leal	1(%rbp), %eax
	movl	%eax, 16(%rsp)
	jmp	.L1568
	.cfi_endproc
.LFE80:
	.size	emit_stmt_switchctx, .-emit_stmt_switchctx
	.section	.rodata.str1.1
.LC173:
	.string	"__bloop%u_condition"
.LC174:
	.string	"%s:;\n"
.LC175:
	.string	"while ("
	.text
	.p2align 4
	.type	emit_while, @function
emit_while:
.LFB82:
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
	movq	%rsi, %r13
	movl	$64, %esi
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%edx, %ebp
	movl	$2, %edx
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%rcx, 8(%rsp)
	leaq	48(%rsp), %r15
	movl	$64, %ecx
	movq	%r8, (%rsp)
	movq	%r15, %rdi
	leaq	.LC173(%rip), %r8
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	movl	g_loop_id(%rip), %eax
	leal	1(%rax), %r9d
	xorl	%eax, %eax
	movl	%r9d, g_loop_id(%rip)
	call	__snprintf_chk@PLT
	movq	24(%r13), %rdi
	call	loop_has_continue
	testl	%eax, %eax
	jne	.L1647
	leaq	.LC26(%rip), %r12
	testl	%ebp, %ebp
	jle	.L1629
.L1630:
	xorl	%r14d, %r14d
	.p2align 4,,10
	.p2align 3
.L1631:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%r14d, %ebp
	jne	.L1631
.L1629:
	movq	%rbx, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC175(%rip), %rdi
	call	fwrite@PLT
	movq	(%rsp), %r14
	movq	16(%r13), %rsi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	call	emit_expr
	movq	%rbx, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC171(%rip), %rdi
	call	fwrite@PLT
	movq	g_ctrl(%rip), %rax
	movq	8(%rsp), %rcx
	leal	1(%rbp), %edx
	movl	$0, 16(%rsp)
	movq	24(%r13), %rsi
	movq	%rax, 32(%rsp)
	leaq	16(%rsp), %rax
	movq	%r15, 24(%rsp)
	movq	%rax, g_ctrl(%rip)
	testq	%rcx, %rcx
	je	.L1633
	movq	%r14, %r8
	movq	%rbx, %rdi
	call	emit_stmt_switchctx
.L1634:
	movq	32(%rsp), %rax
	xorl	%r13d, %r13d
	leaq	.LC26(%rip), %r12
	movq	%rax, g_ctrl(%rip)
	testl	%ebp, %ebp
	jle	.L1636
	.p2align 4,,10
	.p2align 3
.L1635:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r13d
	cmpl	%r13d, %ebp
	jne	.L1635
.L1636:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC122(%rip), %rdi
	call	fwrite@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1648
	addq	$136, %rsp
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
.L1647:
	.cfi_restore_state
	testl	%ebp, %ebp
	jle	.L1626
	xorl	%r14d, %r14d
	leaq	.LC26(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L1627:
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	fwrite@PLT
	addl	$1, %r14d
	cmpl	%r14d, %ebp
	jne	.L1627
	movq	%r15, %rcx
	leaq	.LC174(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L1630
	.p2align 4,,10
	.p2align 3
.L1633:
	movq	(%rsp), %r8
	xorl	%ecx, %ecx
	movq	%rbx, %rdi
	call	emit_stmt
	jmp	.L1634
.L1626:
	movq	%r15, %rcx
	leaq	.LC174(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L1629
.L1648:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE82:
	.size	emit_while, .-emit_while
	.section	.rodata.str1.1
.LC176:
	.string	"static "
.LC177:
	.string	""
	.section	.rodata.str1.8
	.align 8
.LC178:
	.string	"#ifndef %s\nextern word %s[];\n#define __b_external_%s (%s[0])\n#else\n#define __b_external_%s (%s)\n#endif\n"
	.section	.rodata.str1.1
.LC179:
	.string	"extern word %s[];\n"
.LC180:
	.string	"%sword %s[%zu];\n"
.LC181:
	.string	"static word __%s_store[%zu];\n"
	.text
	.p2align 4
	.type	emit_global_declarations, @function
emit_global_declarations:
.LFB100:
	.cfi_startproc
	cmpq	$0, 8(%rsi)
	je	.L1681
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	xorl	%ebx, %ebx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	%rdx, 8(%rsp)
	jmp	.L1663
	.p2align 4,,10
	.p2align 3
.L1652:
	addq	$1, %rbx
	cmpq	8(%r14), %rbx
	jnb	.L1684
.L1663:
	movq	(%r14), %rax
	movq	(%rax,%rbx,8), %r12
	movl	(%r12), %eax
	testl	%eax, %eax
	je	.L1685
	subl	$2, %eax
	cmpl	$1, %eax
	ja	.L1652
	movq	8(%r12), %r13
	movq	16(%r13), %rdi
	call	get_mangled_name
	cmpl	$3, (%r12)
	movq	%rax, %r15
	je	.L1686
	cmpl	$1, 24(%r13)
	movl	$1, %r9d
	jne	.L1657
	movq	56(%r13), %rdi
	movl	$1, %r11d
	testq	%rdi, %rdi
	je	.L1658
	cmpl	$1, (%rdi)
	je	.L1687
.L1658:
	call	edge_tail_words_top
	leaq	(%rax,%r11), %r9
	movl	$1, %eax
	testq	%r9, %r9
	cmove	%rax, %r9
.L1657:
	movl	4(%r13), %eax
	movq	%r15, %r8
	movl	$2, %esi
	movq	%rbp, %rdi
	leaq	.LC176(%rip), %rcx
	leaq	.LC180(%rip), %rdx
	testl	%eax, %eax
	leaq	.LC177(%rip), %rax
	cmove	%rax, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	cmpl	$2, 24(%r13)
	jne	.L1652
	movq	56(%r13), %rdi
	xorl	%r11d, %r11d
	testq	%rdi, %rdi
	je	.L1660
	cmpl	$1, (%rdi)
	je	.L1688
.L1660:
	cmpq	$0, 32(%r13)
	movq	48(%r13), %rax
	je	.L1661
	cmpq	%rax, %r11
	movq	%r11, %rdx
	cmovb	%rax, %r11
	testq	%rax, %rax
	cmovle	%rdx, %r11
.L1661:
	call	edge_tail_words_top
	movq	%r15, %rcx
	movl	$2, %esi
	movq	%rbp, %rdi
	addq	%r11, %rax
	movl	$1, %r8d
	leaq	.LC181(%rip), %rdx
	cmovne	%rax, %r8
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__fprintf_chk@PLT
	cmpq	8(%r14), %rbx
	jb	.L1663
.L1684:
	addq	$24, %rsp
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
.L1685:
	.cfi_restore_state
	movq	8(%r12), %rsi
	movq	8(%rsp), %r8
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%rbp, %rdi
	call	emit_stmt
	jmp	.L1652
	.p2align 4,,10
	.p2align 3
.L1686:
	movq	16(%r13), %rdi
	call	global_data_kind
	testl	%eax, %eax
	je	.L1652
	movl	8(%r13), %edx
	testl	%edx, %edx
	je	.L1656
	movq	16(%r13), %rcx
	subq	$8, %rsp
	.cfi_def_cfa_offset 88
	movq	%r15, %r9
	movq	%r15, %r8
	leaq	.LC178(%rip), %rdx
	movl	$2, %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	pushq	%rcx
	.cfi_def_cfa_offset 96
	pushq	%r15
	.cfi_def_cfa_offset 104
	pushq	%r15
	.cfi_def_cfa_offset 112
	call	__fprintf_chk@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 80
	jmp	.L1652
	.p2align 4,,10
	.p2align 3
.L1687:
	movq	24(%rdi), %r11
	jmp	.L1658
	.p2align 4,,10
	.p2align 3
.L1656:
	movq	%r15, %rcx
	leaq	.LC179(%rip), %rdx
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	jmp	.L1652
.L1688:
	movq	24(%rdi), %r11
	jmp	.L1660
	.p2align 4,,10
	.p2align 3
.L1681:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
	.cfi_endproc
.LFE100:
	.size	emit_global_declarations, .-emit_global_declarations
	.section	.rodata.str1.1
.LC182:
	.string	"{\n    B_FRAME;\n"
	.section	.rodata.str1.8
	.align 8
.LC183:
	.string	"    size_t __bcc_count = __bcc_current_call ? __bcc_current_call->count : 0;\n"
	.align 8
.LC184:
	.string	"    if (__bcc_count < %zu) __bcc_count = %zu;\n"
	.align 8
.LC185:
	.string	"    word __bcc_parameters[__bcc_count];\n    for (size_t __bcc_i = 0; __bcc_i < __bcc_count; ++__bcc_i)\n        __bcc_parameters[__bcc_i] = __bcc_current_call && __bcc_i < __bcc_current_call->count\n            ? __bcc_current_call->arguments[__bcc_i] : 0;\n"
	.align 8
.LC186:
	.string	"    (void)B_LOCAL_PTR_N(__bcc_parameters, sizeof(__bcc_parameters));\n"
	.align 8
.LC187:
	.string	"    static int __bcc_labels_ready;\n"
	.align 8
.LC188:
	.string	"    static word __bcc_label_target_%zu;\n"
	.align 8
.LC189:
	.string	"    static word __b_label_value_%zu;\n"
	.align 8
.LC190:
	.string	"    if (!__bcc_labels_ready) {\n"
	.align 8
.LC191:
	.string	"        __bcc_label_target_%zu = __bcc_new_label();\n"
	.align 8
.LC192:
	.string	"        __b_label_value_%zu = __bcc_label_target_%zu;\n"
	.align 8
.LC193:
	.string	"        __bcc_labels_ready = 1;\n    }\n"
	.section	.rodata.str1.1
.LC194:
	.string	"    return 0;\n}\n"
	.text
	.p2align 4
	.type	emit_function_body, @function
emit_function_body:
.LFB96:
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
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	32(%rsi), %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	$0, 8+function_labels(%rip)
	call	collect_function_labels
	movq	%rbx, %rcx
	movl	$15, %edx
	movl	$1, %esi
	leaq	.LC182(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 16(%r13)
	jne	.L1707
.L1691:
	movl	g_strict(%rip), %edx
	testl	%edx, %edx
	jne	.L1708
.L1693:
	cmpq	$0, 8+function_labels(%rip)
	jne	.L1709
.L1697:
	movl	g_strict(%rip), %eax
	movq	32(%r13), %rsi
	xorl	%ecx, %ecx
	movq	%r12, %r8
	movl	$1, %edx
	movq	%rbx, %rdi
	testl	%eax, %eax
	sete	%cl
	call	emit_stmt
	movq	%rbx, %rcx
	movl	$16, %edx
	movl	$1, %esi
	leaq	.LC194(%rip), %rdi
	call	fwrite@PLT
	movq	$0, 8+function_labels(%rip)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1710
	addq	$40, %rsp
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
.L1707:
	.cfi_restore_state
	movq	%rbx, %rcx
	movl	$77, %edx
	movl	$1, %esi
	leaq	.LC183(%rip), %rdi
	call	fwrite@PLT
	movq	16(%r13), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC184(%rip), %rdx
	movq	%rbx, %rdi
	movq	%rcx, %r8
	call	__fprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$255, %edx
	movl	$1, %esi
	leaq	.LC185(%rip), %rdi
	call	fwrite@PLT
	cmpl	$16, current_word_bits(%rip)
	jne	.L1691
	movq	%rbx, %rcx
	movl	$69, %edx
	movl	$1, %esi
	leaq	.LC186(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1691
	.p2align 4,,10
	.p2align 3
.L1709:
	movq	%rbx, %rcx
	movl	$35, %edx
	movl	$1, %esi
	leaq	.LC187(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 8+function_labels(%rip)
	je	.L1698
	xorl	%ebp, %ebp
	leaq	.LC188(%rip), %r15
	leaq	.LC189(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L1699:
	addq	$1, %rbp
	movq	%r15, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	%rbp, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%eax, %eax
	movq	%rbp, %rcx
	movq	%r14, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	cmpq	8+function_labels(%rip), %rbp
	jb	.L1699
.L1698:
	movq	%rbx, %rcx
	movl	$31, %edx
	movl	$1, %esi
	leaq	.LC190(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 8+function_labels(%rip)
	je	.L1700
	xorl	%ebp, %ebp
	leaq	.LC191(%rip), %r15
	leaq	.LC192(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L1701:
	addq	$1, %rbp
	movq	%r15, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	%rbp, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%eax, %eax
	movq	%rbp, %r8
	movq	%rbp, %rcx
	movq	%r14, %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	call	__fprintf_chk@PLT
	cmpq	8+function_labels(%rip), %rbp
	jb	.L1701
.L1700:
	movq	%rbx, %rcx
	movl	$38, %edx
	movl	$1, %esi
	leaq	.LC193(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1697
	.p2align 4,,10
	.p2align 3
.L1708:
	movq	32(%r13), %rdi
	pxor	%xmm0, %xmm0
	movq	%rsp, %rsi
	movq	$0, 16(%rsp)
	movaps	%xmm0, (%rsp)
	call	collect_function_autos
	cmpq	$0, 8(%rsp)
	je	.L1694
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L1695:
	movq	(%rsp), %rax
	movq	%r12, %rcx
	movl	$1, %edx
	movq	%rbx, %rdi
	movq	(%rax,%rbp,8), %rsi
	addq	$1, %rbp
	call	emit_auto_storage
	cmpq	8(%rsp), %rbp
	jb	.L1695
.L1694:
	cmpq	$0, g_compilation_arena(%rip)
	jne	.L1693
	movq	(%rsp), %rdi
	call	free@PLT
	jmp	.L1693
.L1710:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE96:
	.size	emit_function_body, .-emit_function_body
	.section	.rodata.str1.1
.LC195:
	.string	"#define BCC_USE_CURSES 1\n"
	.section	.rodata.str1.8
	.align 8
.LC196:
	.ascii	"#define _DEFAULT_SOURCE 1\n#define _XOPEN_SOURCE 700\n#defin"
	.ascii	"e _POSIX_C_SOURCE 200809L\n#include <stdio.h>\n#include <std"
	.ascii	"lib.h>\n#include <stdint.h>\n#include <inttypes.h>\n#include"
	.ascii	" <stdarg.h>\n#include <string.h>\n#include <time.h>\n#includ"
	.ascii	"e <unistd.h>\n#include <sys/stat.h>\n#include <sys/types.h>\n"
	.ascii	"#include <fcntl.h>\n#include <unistd.h>\n#include <sys/wait."
	.ascii	"h>\n#include <signal.h>\n#include <termios.h>\n#include <sys"
	.ascii	"/ioctl.h>\n#include <ctype.h>\n#include <errno.h>\n#include "
	.ascii	"<dlfcn.h>\n#include <math.h>\n#include <stddef.h>\n#ifdef BC"
	.ascii	"C_USE_CURSES\n#include <ncurses.h>\n#include <panel.h>\n#end"
	.ascii	"if\n\n/* Undefine common macros that might conflict with B v"
	.ascii	"ariable names */\n#undef TRUE\n#undef FALSE\n#undef TCSAFLUS"
	.ascii	"H\n#undef FIONREAD\n#undef TIOCGWINSZ\n\ntypedef intptr_t  w"
	.ascii	"ord;\ntypedef uintptr_t uword;\n\n/* Endianness check: char("
	.ascii	")/lchar() in B_BYTEPTR=0 mode pack bytes with\n * byte 0 at "
	.ascii	"the LSB (PDP-11/little-endian convention). The shift-based\n"
	.ascii	" * implementation works on word VALUES so it's consistent ac"
	.ascii	"ross architectures,\n * but string literals compiled on one "
	.ascii	"endianness may look wrong on another.\n * Warn if running on"
	.ascii	" big-endian to alert users to potential issues.\n */\n#if !d"
	.ascii	"efined(__BYTE_ORDER__) || __BYTE_ORDER__ != __ORDER_LITTLE_E"
	.ascii	"NDIAN__\n  #if !B_BYTEPTR\n    #warning \"B_BYTEPTR=0 mode u"
	.string	"ses little-endian byte packing; results may differ on big-endian hosts\"\n  #endif\n#endif\n\n/*\n  Pointer model:\n    B_BYTEPTR=1  -> pointers are byte addresses; subscripts still index words\n    B_BYTEPTR=0  -> pointers are word addresses: E1[E2]==*(E1+E2)\n*/\n"
	.align 8
.LC197:
	.string	"#define __bcc_strict_runtime %d\n"
	.section	.rodata.str1.1
.LC198:
	.string	"#define B_BYTEPTR %d\n"
.LC199:
	.string	"#define WORD_BITS %d\n"
	.section	.rodata.str1.8
	.align 8
.LC200:
	.ascii	"/*\n  Word size emulation:\n    WORD_BITS=0   -> wrap at the"
	.ascii	" host pointer width\n    WORD_BITS=16  -> wrap arithmetic li"
	.ascii	"ke PDP-11 16-bit words\n    WORD_BITS=32  -> wrap arithmetic"
	.ascii	" at 32 bits\n  WVAL(x) sign-extends to word width after mask"
	.ascii	"ing.\n*/\n#if WORD_BITS == 16\n  #define WORD_MASK 0xFFFFU\n"
	.ascii	"  #define WVAL(x) ((word)(int16_t)((x) & WORD_MASK))\n  #def"
	.ascii	"ine SHIFT_MASK 15\n#elif WORD_BITS == 32\n  #define WORD_MAS"
	.ascii	"K 0xFFFFFFFFU\n  #define WVAL(x) ((word)(int32_t)((x) & WORD"
	.ascii	"_MASK))\n  #define SHIFT_MASK 31\n#else\n  #define WORD_MASK"
	.ascii	" (~(uword)0)\n  #define WVAL(x) ((word)(x))\n  #define SHIFT"
	.ascii	"_MASK ((int)(sizeof(word)*8 - 1))\n#endif\n\n/*\n * Safe ari"
	.ascii	"thmetic macros - avoid host-C undefined behavior:\n *   - Al"
	.ascii	"l arithmetic done in unsigned to prevent signed overflow UB\n"
	.ascii	" *   - Shift counts masked to valid range to prevent shift >"
	.ascii	"= width UB\n *   - Results wrapped with WVAL() for proper wo"
	.ascii	"rd semantics\n */\n#define WADD(a,b) WVAL((uword)(a) + (uwor"
	.ascii	"d)(b))\n#define WSUB(a,b) WVAL((uword)(a) - (uword)(b))\n#de"
	.ascii	"fine WMUL(a,b) WVAL((uword)(a) * (uword)(b))\n#define WDIV(a"
	.ascii	",b) __b_word_div((a),(b))\n#define WMOD(a,b) __b_word_mod((a"
	.ascii	"),(b))\n#defi"
	.string	"ne WSHL(a,n) __b_word_shl((a),(n))\n#define WSHR(a,n) __b_word_shr((a),(n))\n#define WAND(a,b) WVAL((uword)(a) & (uword)(b))\n#define WOR(a,b)  WVAL((uword)(a) | (uword)(b))\n#define WXOR(a,b) WVAL((uword)(a) ^ (uword)(b))\n#define WNEG(a)   WVAL(-(uword)(a))\n\n"
	.section	.rodata.str1.1
.LC201:
	.string	"%s/btarget.h"
	.section	.rodata.str1.8
	.align 8
.LC202:
	.string	"#define B_TARGET_DEFINE\n#define B_TARGET_STORAGE __attribute__((common))\n"
	.section	.rodata.str1.1
.LC203:
	.string	"%s/bargs.h"
.LC204:
	.string	"#define BCC_INLINE_ARGS\n"
.LC205:
	.string	"%s/binit.h"
	.section	.rodata.str1.8
	.align 8
.LC206:
	.string	"#define B_INIT_DEFINE\n#define B_INIT_STORAGE __attribute__((common))\n"
	.section	.rodata.str1.1
.LC207:
	.string	"%s/bcall.h"
	.section	.rodata.str1.8
	.align 8
.LC208:
	.string	"#define B_CALL_DEFINE\n#define B_CALL_STORAGE __attribute__((common))\n"
	.section	.rodata.str1.1
.LC209:
	.string	"%s/bunix.h"
	.section	.rodata.str1.8
	.align 8
.LC210:
	.ascii	"static void __b_init(void) {\n    if (!__bcc_runtime_initial"
	.ascii	"ized) {\n        setvbuf(stdout, NULL, _IONBF, 0);\n        "
	.ascii	"__bcc_runtime_initialized = 1;\n    }\n    __bcc_run_initial"
	.ascii	"izers();\n}\nint b_rd_fd __attribute__((weak)) = 0;\n#define"
	.ascii	" rd_fd b_rd_fd\nint b_wr_fd __attribute__((weak)) = 1;\n#def"
	.ascii	"ine wr_fd b_wr_fd\nword b_rd_unit __attribute__((weak)) = 0;"
	.ascii	"\n#define rd_unit b_rd_unit\nword b_wr_unit __attribute__((w"
	.ascii	"eak)) = (word)-1;\n#define wr_unit b_wr_unit\nstatic void __"
	.ascii	"b_sync_rd(void){\n    if (rd_unit < 0) {\n        if (rd_fd "
	.ascii	"!= 0 && rd_fd > 2) close(rd_fd);\n        rd_fd = 0;\n    } "
	.ascii	"else {\n        rd_fd = __bcc_unix_fd_valid(rd_unit) ? (int)"
	.ascii	"rd_unit : -1;\n    }\n}\nstatic void __b_sync_wr(void){\n   "
	.ascii	" if (wr_unit < 0) {\n        if (wr_fd != 1 && wr_fd > 2) cl"
	.ascii	"ose(wr_fd);\n        wr_fd = 1;\n    } else {\n        wr_fd"
	.ascii	" = __bcc_unix_fd_valid(wr_unit) ? (int)wr_unit : -1;\n    }\n"
	.ascii	"}\nstatic word b_print(word x){\n    __b_sync_wr();\n    cha"
	.ascii	"r buf[64];\n    int n = snprintf(buf, sizeof(buf), \"%\" PRI"
	.ascii	"dPTR \"\\n\", (intptr_t)x);\n    if (n > 0) (void)write(wr_f"
	.ascii	"d, buf, (size_t)n);\n    return x;\n}\n\nstatic word b_putch"
	.ascii	"ar(word x){\n    __b_sync_wr();\n    unsigned char bytes[2] "
	.ascii	"= {(unsigned char)((uword)x >> 8), (unsigned char)x};\n    s"
	.ascii	"ize_t start = bytes[0] ? 0 : 1;\n    (void)write(wr_fd, byte"
	.ascii	"s + start, 2 - start);\n    return x;\n}\nstatic word b_getc"
	.ascii	"har(void){ __b_sync_rd(); unsigned char c; ssize_t n = read("
	.ascii	"rd_fd, &c, 1); if (n == 1) return (word)c; if (rd_fd != 0) {"
	.ascii	" close(rd_fd); rd_fd = 0; rd_unit = -1; return b_getchar(); "
	.ascii	"} return (word)004; }\nstatic word b_exit(word code){ exit(("
	.ascii	"int)code); return 0; }\nstatic word b_abort(void){ abort(); "
	.ascii	"return 0; }\nstatic word b_free(word p){ void *host = B_CPTR"
	.ascii	"(p); __b_forget_argument(host); B_FORGET(host); free(host); "
	.ascii	"return 0; }\n\n/* Sign-extend 16-bit value to full word size"
	.ascii	". Used by 16-bit B programs on 64-bit hosts. */\nstatic word"
	.ascii	" sx64(word x){\n    return (word)(int16_t)(x & 0xFFFF);\n}\n"
	.ascii	"\n/* Command line reread buffer */\nstatic word b_reread(voi"
	.ascii	"d);\n\n/* Helper functi"
	.ascii	"ons for complex lvalue operations (avoid GNU C extensions) *"
	.ascii	"/\n/* All use safe W* macros to avoid host-C undefined behav"
	.ascii	"ior */\nstatic word b_preinc(word *p) { return (*p = WADD(*p"
	.ascii	", 1)); }\nstatic word b_predec(word *p) { return (*p = WSUB("
	.ascii	"*p, 1)); }\nstatic word b_postinc(word *p) { word old = WVAL"
	.ascii	"(*p); *p = WADD(*p, 1); return old; }\nstatic word b_postdec"
	.ascii	"(word *p) { word old = WVAL(*p); *p = WSUB(*p, 1); return ol"
	.ascii	"d; }\nstatic word b_add_assign(word *p, word v) { return (*p"
	.ascii	" = WADD(*p, v)); }\nstatic word b_sub_assign(word *p, word v"
	.ascii	") { return (*p = WSUB(*p, v)); }\nstatic word b_mul_assign(w"
	.ascii	"ord *p, word v) { return (*p = WMUL(*p, v)); }\nstatic word "
	.ascii	"b_div_assign(word *p, word v) { return (*p = WDIV(*p, v)); }"
	.ascii	"\nstatic word b_mod_assign(word *p, word v) { return (*p = W"
	.ascii	"MOD(*p, v)); }\nstatic word b_lsh_assign(word *p, word v) { "
	.ascii	"return (*p = WSHL(*p, v)); }\nstatic word b_rsh_assign(word "
	.ascii	"*p, word v) { return (*p = WSHR(*p, v)); }\nstatic word b_an"
	.ascii	"d_assign(word *p, word v) { return (*p = WAND(*p, v)); }\nst"
	.ascii	"atic word b_or_assign(word *p, word v) { return (*p = WOR(*p"
	.ascii	", v)); }\nstatic word b_xor_assign(word *p, word v) { return"
	.ascii	" (*p = WXOR(*p, v)); }\n\nstatic word b_alloc(word nwords){\n"
	.ascii	"    nwords = WVAL(nwords);\n    if (nwords < 0 || (uword)nwo"
	.ascii	"rds > SIZE_MAX / sizeof(word)) {\n        fprintf(stderr, \""
	.ascii	"alloc: invalid size\\n\"); exit(1);\n    }\n    size_t bytes"
	.ascii	" = nwords ? (size_t)nwords * sizeof(word) : sizeof(word);\n "
	.ascii	"   void *p = malloc(bytes);\n    if (!p) { fprintf(stderr, \""
	.ascii	"alloc: out of memory\\n\"); exit(1); }\n    return B_PTR_N(p"
	.ascii	", bytes);\n}\n\n/* Host B runtime functions and compatibilit"
	.ascii	"y helpers */\n/* String manipulation functions */\nstatic in"
	.ascii	"line word b_load(word addr){ return B_DEREF(addr); }\nstatic"
	.ascii	" inline void b_store(word addr, word v){ B_DEREF(addr) = WVA"
	.ascii	"L(v); }\nstatic word b_char(word s, word i){ return __b_get_"
	.ascii	"byte(s, i); }\nstatic word b_lchar(word s, word i, word c){ "
	.ascii	"return __b_set_byte(s, i, c); }\nstatic void __b_bstr_to_cst"
	.ascii	"r(word s, char *buf, size_t max){\n    size_t i = 0;\n    wh"
	.ascii	"ile (i + 1 < max) {\n        word ch = b_char(s, (word)i);\n"
	.ascii	"        if (ch == 004 || ch == 0) break;\n        buf[i++] ="
	.ascii	" (char)(ch & 0xFF);\n    }\n    buf[i] = 0;\n}\n\n/* Convert"
	.ascii	" a B string (004-terminated) into a temporary NUL-terminated"
	.ascii	" C string */\nstatic const char *__b_cstr(word s){\n    stat"
	.ascii	"ic char *slots[4];\n    static size_t caps[4];\n    static i"
	.ascii	"nt next = 0;\n\n    if (s == 0) return \"\";\n\n    size_t l"
	.ascii	"en = 0;\n    for (;; len++) {\n        word ch = b_char(s, ("
	.ascii	"word)len);\n        if (ch == 004 || ch == 0) break;\n    }\n"
	.ascii	"\n    int idx = next;\n    next = (next + 1) & 3; /* simple "
	.ascii	"ring buffer to survive multiple args */\n\n    size_t need ="
	.ascii	" len + 1;\n    if (need > caps[idx]) {\n        size_t ncap "
	.ascii	"= need < 64 ? 64 : need;\n        char *nb = (char*)realloc("
	.ascii	"slots[idx], ncap);\n        if (!nb) { fprintf(stderr, \"cst"
	.ascii	"r: out of memory\\n\"); exit(1); }\n        slots[idx] = nb;"
	.ascii	"\n        caps[idx] = ncap;\n    }\n\n    for (size_t i = 0;"
	.ascii	" i < len; i++) slots[idx][i] = (char)(b_char(s, (word)i) & 0"
	.ascii	"xFF);\n    slots[idx][len] = 0;\n    return slots[idx];\n}\n"
	.ascii	"\n/* Duplicate a B string into a freshly allocated C string "
	.ascii	"*/\nstatic char *__b_dup_bstr(word s){\n    size_t cap = 64;"
	.ascii	"\n    char *buf = (char*)malloc(cap);\n    if (!buf) { fprin"
	.ascii	"tf(stderr, \"system: out of memory\\n\"); exit(1); }\n\n    "
	.ascii	"size_t i = 0;\n    for (;;) {\n        word ch = b_char(s, ("
	.ascii	"word)i);\n        if (ch == 004 || ch == 0) break;\n        "
	.ascii	"if (i + 1 >= cap) {\n            size_t ncap = cap * 2;\n   "
	.ascii	"         char *nbuf = (char*)realloc(buf, ncap);\n          "
	.ascii	"  if (!nbuf) { free(buf); fprintf(stderr, \"system: out of m"
	.ascii	"emory\\n\"); exit(1); }\n            buf = nbuf;\n          "
	.ascii	"  cap = ncap;\n        }\n        buf[i++] = (char)(ch & 0xF"
	.ascii	"F);\n    }\n    buf[i] = 0;\n    return buf;\n}\n\nstatic wo"
	.ascii	"rd b_reread(void) {\n    if (__b_argc <= 1) return 0;\n\n   "
	.ascii	" /* A pipe can block before its reader starts. Stage the rep"
	.ascii	"lay in an\n       anonymous seekable file instead, preservin"
	.ascii	"g empty argument fields. */\n    FILE *stream = tmpfile();\n"
	.ascii	"    if (!stream) {\n        fprintf(std"
	.ascii	"err, \"reread: cannot create replay file\\n\");\n        exi"
	.ascii	"t(1);\n    }\n    for (int i = 0; i < __b_argc; ++i) {\n    "
	.ascii	"    size_t length = strlen(__b_argv[i]);\n        if (fwrite"
	.ascii	"(__b_argv[i], 1, length, stream) != length ||\n            f"
	.ascii	"putc(i + 1 < __b_argc ? ' ' : '\\n', stream) == EOF)\n      "
	.ascii	"      goto failed;\n    }\n    if (fflush(stream) != 0 || fs"
	.ascii	"eek(stream, 0, SEEK_SET) != 0) goto failed;\n    int descrip"
	.ascii	"tor = dup(fileno(stream));\n    if (descriptor < 0) goto fai"
	.ascii	"led;\n    fclose(stream);\n    __b_sync_rd();\n    if (rd_fd"
	.ascii	" != 0) close(rd_fd);\n    rd_fd = descriptor;\n    rd_unit ="
	.ascii	" (word)descriptor;\n    return 0;\n\nfailed:\n    fclose(str"
	.ascii	"eam);\n    fprintf(stderr, \"reread: cannot stage command li"
	.ascii	"ne\\n\");\n    exit(1);\n}\n\n/* I/O functions */\nstatic wo"
	.ascii	"rd b_getchr(void) {\n    __b_sync_rd();\n    unsigned char c"
	.ascii	";\n    ssize_t n = read(rd_fd, &c, 1);\n    if (n == 1) retu"
	.ascii	"rn (word)c;\n    if (rd_fd != 0) {\n        close(rd_fd);\n "
	.ascii	"       rd_fd = 0;\n        rd_unit = -1;\n        return b_g"
	.ascii	"etchr();\n    }\n    return (word)004; /* Return *e on EOF *"
	.ascii	"/\n}\nstatic word b_putchr(word w) {\n    __b_sync_wr();\n  "
	.ascii	"  unsigned char c = (unsigned char)(w & 0xFF);\n    (void)wr"
	.ascii	"ite(wr_fd, &c, 1);\n    return w;\n}\nstatic word b_putstr(w"
	.ascii	"ord s) {\n    __b_sync_wr();\n    word i = 0;\n    for (;;) "
	.ascii	"{\n        word ch = __bcc_library_call2(\"char\", b_char, s"
	.ascii	", i++);\n        if (ch == 004 || (!__bcc_strict_runtime && "
	.ascii	"ch == 0)) break;\n        __bcc_library_call1(\"putchar\", b"
	.ascii	"_putchar, ch);\n    }\n    return s;\n}\nstatic word b_getst"
	.ascii	"r(word buf) {\n    word i = 0;\n    for (;;) {\n        word"
	.ascii	" c = __bcc_library_call0(\"getchar\", b_getchar);\n        i"
	.ascii	"f (c == 004 || c == '\\n' || (!__bcc_strict_runtime && c == "
	.ascii	"'\\r')) break;\n        __bcc_library_call3(\"lchar\", b_lch"
	.ascii	"ar, buf, i++, c);\n    }\n    __bcc_library_call3(\"lchar\","
	.ascii	" b_lchar, buf, i, 004);\n    return __bcc_strict_runtime ? i"
	.ascii	" : buf;\n}\nstatic word b_flush(void){\n    __b_sync_wr();\n"
	.ascii	"    if (wr_fd == 1) {\n        fflush(stdout);\n    } else {"
	.ascii	"\n        fsync(wr_fd);\n    }\n    return 0;\n}\n\n#i"
	.string	"nclude <stdarg.h>\n\n"
	.section	.rodata.str1.1
.LC211:
	.string	"%s/bformat.h"
	.section	.rodata.str1.8
	.align 8
.LC212:
	.string	"#define __bcc_format_linkage static\n"
	.align 8
.LC213:
	.ascii	"/* File I/O functions - with actual implementations */\n#inc"
	.ascii	"lude <fcntl.h>\nstatic word b_open(word name, word mode){\n "
	.ascii	"   const char *p = __b_cstr(name);\n    int flags = (mode =="
	.ascii	" 0) ? O_RDONLY : O_WRONLY;\n    return (word)open(p, flags);"
	.ascii	"\n}\nstatic word b_openr(word fd, word name){\n    return __"
	.ascii	"bcc_unix_redirect(fd, fd < 0 ? \"\" : __b_cstr(name), O_RDON"
	.ascii	"LY,\n                               0, &rd_fd, &rd_unit);\n}"
	.ascii	"\nstatic word b_openw(word fd, word name){\n    return __bcc"
	.ascii	"_unix_redirect(fd, fd < 0 ? \"\" : __b_cstr(name),\n        "
	.ascii	"                       O_WRONLY | O_CREAT | O_TRUNC, 1, &wr_"
	.ascii	"fd, &wr_unit);\n}\nstatic word b_close(word fd) {\n    if (!"
	.ascii	"__bcc_unix_fd_valid(fd)) return -1;\n    int cfd = (int)fd;\n"
	.ascii	"    word r = (word)close(cfd);\n    if (r == 0) {\n        i"
	.ascii	"f (cfd == rd_fd || cfd == rd_unit) { rd_fd = 0; rd_unit = -1"
	.ascii	"; }\n        if (cfd == wr_fd || cfd == wr_unit) { wr_fd = 1"
	.ascii	"; wr_unit = -1; }\n    }\n    return r;\n}\nstatic word b_re"
	.ascii	"ad(word fd, word buf, word n) {\n    if (!__bcc_unix_fd_vali"
	.ascii	"d(fd)) return -1;\n    if (!__bcc_unix_io_buffer_valid(buf, "
	.ascii	"n)) return -1;\n#if WORD_BITS == 16\n    unsigned char *byte"
	.ascii	"s = malloc(n ? (size_t)n : 1);\n    if (!bytes) return -1;\n"
	.ascii	"    ssize_t count = read((int)fd, bytes, (size_t)n);\n    fo"
	.ascii	"r (ssize_t i = 0; i < count; i++) b_lchar(buf, (word)i, byte"
	.ascii	"s[i]);\n    free(bytes);\n    return WVAL(count);\n#else\n  "
	.ascii	"  char *p = (char*)B_CPTR(buf);\n    return (word)read((int)"
	.ascii	"fd, p, (size_t)n);\n#endif\n}\nstatic word b_write(word fd, "
	.ascii	"word buf, word n) {\n    if (!__bcc_unix_fd_valid(fd)) retur"
	.ascii	"n -1;\n    if (!__bcc_unix_io_buffer_valid(buf, n)) return -"
	.ascii	"1;\n#if WORD_BITS == 16\n    unsigned char *bytes = malloc(n"
	.ascii	" ? (size_t)n : 1);\n    if (!bytes) return -1;\n    for (wor"
	.ascii	"d i = 0; i < n; i++) bytes[i] = (unsigned char)b_char(buf, i"
	.ascii	");\n    ssize_t count = write((int)fd, bytes, (size_t)n);\n "
	.ascii	"   free(bytes);\n    return WVAL(count);\n#else\n    return "
	.ascii	"(word)write((int)fd, B_CPTR(buf), (size_t)n);\n#endif\n}\nst"
	.ascii	"atic word b_creat(word name, word mode) {\n    const char *p"
	.ascii	" = __b_cstr(name);"
	.ascii	"\n    return (word)creat(p, __bcc_unix_mode(mode, 0));\n}\ns"
	.ascii	"tatic word b_seek(word fd, word offset, word whence) {\n    "
	.ascii	"return __bcc_unix_seek(fd, offset, whence);\n}\n\n/* Process"
	.ascii	" control functions - with actual implementations */\nstatic "
	.ascii	"word b_fork(void) {\n    return (word)fork();\n}\nstatic wor"
	.ascii	"d __b_wait_status;\n\nstatic word b_wait(void) {\n    int st"
	.ascii	" = 0;\n    pid_t pid = wait(&st);\n    __b_wait_status = (wo"
	.ascii	"rd)st;\n    return (word)pid;\n}\n/* B72 section 8 passes ex"
	.ascii	"actly count argument strings, including arg0. */\nstatic wor"
	.ascii	"d b_execv(word path, word argv, word count) {\n    if (count"
	.ascii	" < 0 || count > 255 || !__bcc_unix_words_valid(argv, (size_t"
	.ascii	")count)) return -1;\n    char *name = __b_dup_bstr(path);\n "
	.ascii	"   if (!name) return -1;\n    char *arguments[256];\n    siz"
	.ascii	"e_t n = (size_t)count, i = 0;\n    for (; i < n; i++) {\n   "
	.ascii	"     word value = B_INDEX(argv, i);\n        if (!value) bre"
	.ascii	"ak;\n        arguments[i] = __b_dup_bstr(value);\n        if"
	.ascii	" (!arguments[i]) break;\n    }\n    if (i == n) {\n        a"
	.ascii	"rguments[n] = NULL;\n        execv(name, arguments);\n    }\n"
	.ascii	"    while (i) free(arguments[--i]);\n    free(name);\n    re"
	.ascii	"turn -1;\n}\n\nstatic word b_execl(word path, ...) {\n    ch"
	.ascii	"ar *name = __b_dup_bstr(path);\n    if (!name) return -1;\n "
	.ascii	"   char *arguments[256];\n    size_t n = 0;\n    int complet"
	.ascii	"e = 0;\n    va_list ap;\n    va_start(ap, path);\n    while "
	.ascii	"(n < 255) {\n        word value = va_arg(ap, word);\n       "
	.ascii	" if (!value) { complete = 1; break; }\n        arguments[n] "
	.ascii	"= __b_dup_bstr(value);\n        if (!arguments[n]) break;\n "
	.ascii	"       n++;\n    }\n    va_end(ap);\n    if (complete) {\n  "
	.ascii	"      arguments[n] = NULL;\n        execv(name, arguments);\n"
	.ascii	"    }\n    while (n) free(arguments[--n]);\n    free(name);\n"
	.ascii	"    return -1;\n}\n\nstatic word b_system(word cmd) {\n    /"
	.ascii	"* Split arguments without invoking a shell or expanding thei"
	.ascii	"r contents. */\n    char *line = __b_dup_bstr(cmd);\n    if "
	.ascii	"(!line) return -1;\n    char *argv[128];\n    size_t argc = "
	.ascii	"0;\n    char *p = line, *q = line;\n    while (*p) {\n      "
	.ascii	"  while (*p && isspace((unsigne"
	.ascii	"d char)*p)) p++;\n        if (!*p) break;\n        if (argc "
	.ascii	"+ 1 >= sizeof(argv)/sizeof(argv[0])) { free(line); return -1"
	.ascii	"; }\n        argv[argc++] = q;\n        int quote = 0;\n    "
	.ascii	"    while (*p && (quote || !isspace((unsigned char)*p))) {\n"
	.ascii	"            unsigned char c = (unsigned char)*p++;\n        "
	.ascii	"    if (c == '\\\\' && quote != '\\'') {\n                if"
	.ascii	" (!*p) { free(line); return -1; }\n                *q++ = *p"
	.ascii	"++;\n            } else if (c == '\\'' || c == '\"') {\n    "
	.ascii	"            if (!quote) quote = c;\n                else if "
	.ascii	"(quote == c) quote = 0;\n                else *q++ = (char)c"
	.ascii	";\n            } else *q++ = (char)c;\n        }\n        if"
	.ascii	" (quote) { free(line); return -1; }\n        if (*p) p++;\n "
	.ascii	"       *q++ = 0;\n    }\n    if (argc == 0) { free(line); re"
	.ascii	"turn -1; }\n    argv[argc] = NULL;\n    pid_t pid = fork();\n"
	.ascii	"    if (pid == 0) {\n        execvp(argv[0], argv);\n       "
	.ascii	" _exit(127);\n    }\n    if (pid < 0) { free(line); return -"
	.ascii	"1; }\n    int st = 0;\n    pid_t w;\n    do { w = waitpid(pi"
	.ascii	"d, &st, 0); } while (w < 0 && errno == EINTR);\n    free(lin"
	.ascii	"e);\n    if (w < 0) return -1;\n    return (word)st;\n}\n\ns"
	.ascii	"tatic word b_usleep(word usec) {\n    usleep((useconds_t)use"
	.ascii	"c);\n    return 0;\n}\n\nstatic word b_callf_dispatch(int na"
	.ascii	"rgs, word name, ...) {\n    static int __b_callf_dl_done = 0"
	.ascii	";\n    if (!__b_callf_dl_done) {\n        __b_callf_dl_done "
	.ascii	"= 1;\n        const char *env = getenv(\"B_CALLF_LIB\");\n  "
	.ascii	"      if (env && *env) {\n            const char *p = env;\n"
	.ascii	"            while (*p) {\n                const char *start "
	.ascii	"= p;\n                while (*p && *p != ':') p++;\n        "
	.ascii	"        size_t len = (size_t)(p - start);\n                i"
	.ascii	"f (len) {\n                    char *path = (char*)malloc(le"
	.ascii	"n + 1);\n                    if (path) {\n                  "
	.ascii	"      memcpy(path, start, len);\n                        pat"
	.ascii	"h[len] = '\\0';\n                        (void)dlopen(path, "
	.ascii	"RTLD_NOW | RTLD_GLOBAL);\n                        free(path)"
	.ascii	";\n                    }\n                }\n               "
	.ascii	" if (*p == ':') p++;\n       "
	.ascii	"     }\n        }\n    }\n    if (nargs < 0 || nargs > 10) r"
	.ascii	"eturn -1;\n    if (name == 0) return -1;\n \n    char sym[25"
	.ascii	"6];\n    __b_bstr_to_cstr(name, sym, sizeof(sym));\n \n    v"
	.ascii	"oid *fn = dlsym(RTLD_DEFAULT, sym);\n    if (!fn) {\n       "
	.ascii	" size_t len = strlen(sym);\n        if (len + 2 < sizeof(sym"
	.ascii	")) {\n            sym[len] = '_'; sym[len + 1] = '\\0';\n   "
	.ascii	"         fn = dlsym(RTLD_DEFAULT, sym);\n            sym[len"
	.ascii	"] = '\\0';\n        }\n    }\n    if (!fn) return -1;\n \n  "
	.ascii	"  void *args[10] = {0};\n    va_list ap;\n    va_start(ap, n"
	.ascii	"ame);\n    for (int i = 0; i < nargs && i < 10; i++) {\n    "
	.ascii	"    word w = va_arg(ap, word);\n        args[i] = B_CPTR(w);"
	.ascii	"\n    }\n    va_end(ap);\n \n    word r = 0;\n    switch (na"
	.ascii	"rgs) {\n    case 0: r = ((word (*)(void))fn)(); break;\n    "
	.ascii	"case 1: r = ((word (*)(void*))fn)(args[0]); break;\n    case"
	.ascii	" 2: r = ((word (*)(void*, void*))fn)(args[0], args[1]); brea"
	.ascii	"k;\n    case 3: r = ((word (*)(void*, void*, void*))fn)(args"
	.ascii	"[0], args[1], args[2]); break;\n    case 4: r = ((word (*)(v"
	.ascii	"oid*, void*, void*, void*))fn)(args[0], args[1], args[2], ar"
	.ascii	"gs[3]); break;\n    case 5: r = ((word (*)(void*, void*, voi"
	.ascii	"d*, void*, void*))fn)(args[0], args[1], args[2], args[3], ar"
	.ascii	"gs[4]); break;\n    case 6: r = ((word (*)(void*, void*, voi"
	.ascii	"d*, void*, void*, void*))fn)(args[0], args[1], args[2], args"
	.ascii	"[3], args[4], args[5]); break;\n    case 7: r = ((word (*)(v"
	.ascii	"oid*, void*, void*, void*, void*, void*, void*))fn)(args[0],"
	.ascii	" args[1], args[2], args[3], args[4], args[5], args[6]); brea"
	.ascii	"k;\n    case 8: r = ((word (*)(void*, void*, void*, void*, v"
	.ascii	"oid*, void*, void*, void*))fn)(args[0], args[1], args[2], ar"
	.ascii	"gs[3], args[4], args[5], args[6], args[7]); break;\n    case"
	.ascii	" 9: r = ((word (*)(void*, void*, void*, void*, void*, void*,"
	.ascii	" void*, void*, void*))fn)(args[0], args[1], args[2], args[3]"
	.ascii	", args[4], args[5], args[6], args[7], args[8]); break;\n    "
	.ascii	"case 10: r = ((word (*)(void*, void*, void*, void*, void*, v"
	.ascii	"oid*, void*, void*, void*, void*))fn)(args[0], args[1], args"
	.ascii	"[2], args[3], args[4], args[5], args[6], args[7], args[8], a"
	.ascii	"rgs"
	.ascii	"[9]); break;\n    default: return -1;\n    }\n    return r;\n"
	.ascii	"}\n\n/* System functions - with actual implementations where"
	.ascii	" possible */\n/* Unix V1 counts 60 Hz ticks since 1971, high"
	.ascii	" word first (time(II)). */\nstatic word b_time(word tvp) {\n"
	.ascii	"    if (tvp && !__bcc_unix_words_valid(tvp, 2)) return -1;\n"
	.ascii	"    struct timespec now;\n    if (clock_gettime(CLOCK_REALTI"
	.ascii	"ME, &now) != 0) return -1;\n    if (tvp) {\n        uint64_t"
	.ascii	" elapsed = (uint64_t)now.tv_sec - UINT64_C(31536000);\n     "
	.ascii	"   uint32_t ticks = (uint32_t)(elapsed * 60 + (uint64_t)now."
	.ascii	"tv_nsec * 60 / 1000000000);\n        B_INDEX(tvp, 0) = WVAL("
	.ascii	"ticks >> 16);\n        B_INDEX(tvp, 1) = WVAL(ticks & 65535)"
	.ascii	";\n    }\n    return 0;\n}\n\n/* B72 section 8 specifies a c"
	.ascii	"aller-owned, 16-byte date buffer. */\nstatic word b_ctime(wo"
	.ascii	"rd tvp, word date) {\n    if (!__bcc_unix_words_valid(tvp, 2"
	.ascii	") ||\n        !__bcc_unix_words_valid(date, (16 + B_WORD_BYT"
	.ascii	"ES - 1) / B_WORD_BYTES)) return -1;\n    uint32_t ticks = (("
	.ascii	"uint32_t)(uint16_t)B_INDEX(tvp, 0) << 16) | (uint16_t)B_INDE"
	.ascii	"X(tvp, 1);\n    unsigned days = ticks / 5184000U;\n    unsig"
	.ascii	"ned seconds = ticks / 60U % 86400U;\n    unsigned year = 197"
	.ascii	"1, month = 0;\n    while (days >= (year % 4 == 0 ? 366U : 36"
	.ascii	"5U)) {\n        days -= year % 4 == 0 ? 366U : 365U;\n      "
	.ascii	"  year++;\n    }\n    static const unsigned lengths[] = {31,"
	.ascii	"28,31,30,31,30,31,31,30,31,30,31};\n    static const char *m"
	.ascii	"onths[] = {\"Jan\",\"Feb\",\"Mar\",\"Apr\",\"May\",\"Jun\",\""
	.ascii	"Jul\",\"Aug\",\"Sep\",\"Oct\",\"Nov\",\"Dec\"};\n    for (;;"
	.ascii	") {\n        unsigned length = lengths[month] + (month == 1 "
	.ascii	"&& year % 4 == 0);\n        if (days < length) break;\n     "
	.ascii	"   days -= length;\n        month++;\n    }\n    char text[1"
	.ascii	"6];\n    snprintf(text, sizeof(text), \"%s %2u %02u:%02u:%02"
	.ascii	"u\", months[month], days + 1,\n             seconds / 3600, "
	.ascii	"seconds / 60 % 60, seconds % 60);\n    for (size_t i = 0; i "
	.ascii	"< sizeof(text); i++) b_lchar(date, (word)i, (word)(unsigned "
	.ascii	"char)text[i]);\n    return 0;\n}\n\nstatic word b_getuid(voi"
	.ascii	"d) {\n    return (word)getuid();\n}\nstatic word b_chdir(wor"
	.ascii	"d path) {\n    const char *p = __b_c"
	.ascii	"str(path);\n    return (word)chdir(p);\n}\nstatic word b_unl"
	.ascii	"ink(word path) {\n    const char *p = __b_cstr(path);\n    r"
	.ascii	"eturn (word)unlink(p);\n}\n\n/* System functions with actual"
	.ascii	" implementations */\nstatic word b_chmod(word path, word mod"
	.ascii	"e) {\n    const char *p = __b_cstr(path);\n    return (word)"
	.ascii	"chmod(p, __bcc_unix_mode(mode, 0));\n}\nstatic word b_chown("
	.ascii	"word path, word owner) {\n    const char *p = __b_cstr(path)"
	.ascii	";\n    return (word)chown(p, (uid_t)owner, (gid_t)-1);\n}\ns"
	.ascii	"tatic word b_link(word old, word new) {\n    const char *o ="
	.ascii	" __b_cstr(old);\n    const char *n = __b_cstr(new);\n    ret"
	.ascii	"urn (word)link(o, n);\n}\nstatic word b_stat(word path, word"
	.ascii	" bufp) {\n    if (!__bcc_unix_words_valid(bufp, 17)) return "
	.ascii	"-1;\n    const char *p = __b_cstr(path);\n    struct stat st"
	.ascii	";\n    if (stat(p, &st) != 0) return -1;\n    __bcc_unix_sta"
	.ascii	"t(bufp, &st);\n    return 0;\n}\n\nstatic word b_fstat(word "
	.ascii	"fd, word bufp) {\n    if (!__bcc_unix_fd_valid(fd)) return -"
	.ascii	"1;\n    if (!__bcc_unix_words_valid(bufp, 17)) return -1;\n "
	.ascii	"   struct stat st;\n    if (fstat((int)fd, &st) != 0) return"
	.ascii	" -1;\n    __bcc_unix_stat(bufp, &st);\n    return 0;\n}\n\ns"
	.ascii	"tatic word b_setuid(word uid) {\n    return (word)setuid((ui"
	.ascii	"d_t)uid);\n}\nstatic word b_makdir(word path, word mode) {\n"
	.ascii	"    const char *p = __b_cstr(path);\n    return (word)mkdir("
	.ascii	"p, __bcc_unix_mode(mode, 1));\n}\n\nstatic word b_mkdir(word"
	.ascii	" path, word mode) { return b_makdir(path, mode); }\nstatic w"
	.ascii	"ord b_putnum(word n) {\n    __bcc_library_call2(\"printn\", "
	.ascii	"b_printn, n, (word)10);\n    return n;\n}\nstatic word b_gtt"
	.ascii	"y(word fd, word ttstat){\n    if (!__bcc_unix_fd_valid(fd)) "
	.ascii	"return -1;\n    if (!__bcc_unix_words_valid(ttstat, 3)) retu"
	.ascii	"rn -1;\n    struct termios t;\n    if (tcgetattr((int)fd, &t"
	.ascii	") < 0) return -1;\n\n    B_INDEX(ttstat, 0) = (word)t.c_ifla"
	.ascii	"g;\n    B_INDEX(ttstat, 1) = (word)t.c_oflag;\n    B_INDEX(t"
	.ascii	"tstat, 2) = (word)t.c_lflag;\n    return 0;\n}\n\nstatic wor"
	.ascii	"d b_stty(word fd, word ttstat){\n    if (!__bcc_unix_fd_vali"
	.ascii	"d(fd)) return -1;\n    if (!__bcc_unix_words_valid(ttstat, 3"
	.ascii	")) return -1;\n    struct term"
	.ascii	"ios t;\n    if (tcgetattr((int)fd, &t) < 0) return -1;\n\n  "
	.ascii	"  t.c_iflag = (tcflag_t)B_INDEX(ttstat, 0);\n    t.c_oflag ="
	.ascii	" (tcflag_t)B_INDEX(ttstat, 1);\n    t.c_lflag = (tcflag_t)B_"
	.ascii	"INDEX(ttstat, 2);\n    return (word)tcse"
	.string	"tattr((int)fd, TCSANOW, &t);\n}\nstatic word b_intr(word mode) {\n    if (mode != 0 && mode != 1) { errno = ENOSYS; return -1; }\n    if (signal(SIGINT, mode == 0 ? SIG_IGN : SIG_DFL) == SIG_ERR) return -1;\n    return 0;\n}\n\n/* Builtin aliases for B source */\n\n"
	.section	.rodata.str1.1
.LC214:
	.string	"%s/bprimitives.h"
	.section	.rodata.str1.8
	.align 8
.LC215:
	.string	"#define B_BUILTIN_STORAGE __attribute__((weak))\n"
	.section	.rodata.str1.1
.LC216:
	.string	"word __b_user_main("
.LC217:
	.string	"void)\n"
	.section	.rodata.str1.8
	.align 8
.LC218:
	.string	"int main(int argc, char **argv){\n"
	.section	.rodata.str1.1
.LC219:
	.string	"    __b_setargs(argc, argv);\n"
.LC220:
	.string	"    __b_init();\n"
	.section	.rodata.str1.8
	.align 8
.LC221:
	.string	"    return (int)__bcc_call%zu("
	.section	.rodata.str1.1
.LC222:
	.string	", (word)argc"
.LC223:
	.string	", __b_argvalues()"
	.text
	.p2align 4
	.globl	emit_program_c
	.type	emit_program_c, @function
emit_program_c:
.LFB102:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm0, %xmm0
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
	movq	%rsi, %rdi
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%rdx, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, external_calls(%rip)
	pxor	%xmm0, %xmm0
	movq	%rsi, current_program(%rip)
	movl	%ecx, current_byteptr(%rip)
	movl	%r9d, current_word_bits(%rip)
	movq	$0, 16+external_calls(%rip)
	movq	$0, string_pool(%rip)
	movq	$0, 8+name_map(%rip)
	movups	%xmm0, 8+string_pool(%rip)
	call	collect_strings_program
	movl	g_use_curses(%rip), %edx
	testl	%edx, %edx
	jne	.L1737
.L1712:
	movq	%rbx, %rcx
	movl	$1529, %edx
	movl	$1, %esi
	leaq	.LC196(%rip), %rdi
	call	fwrite@PLT
	movl	g_strict(%rip), %eax
	xorl	%ecx, %ecx
	movq	%rbx, %rdi
	leaq	.LC197(%rip), %rdx
	movl	$2, %esi
	testl	%eax, %eax
	setne	%cl
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%ecx, %ecx
	testl	%r13d, %r13d
	movl	$2, %esi
	setne	%cl
	leaq	.LC198(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	%r12d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC199(%rip), %rdx
	xorl	%eax, %eax
	leaq	16(%rsp), %r12
	call	__fprintf_chk@PLT
	movq	%rbx, %rcx
	movl	$1378, %edx
	movl	$1, %esi
	leaq	.LC200(%rip), %rdi
	call	fwrite@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC201(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$73, %edx
	movl	$1, %esi
	leaq	.LC202(%rip), %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC203(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$24, %edx
	movl	$1, %esi
	leaq	.LC204(%rip), %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC205(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$69, %edx
	movl	$1, %esi
	leaq	.LC206(%rip), %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC207(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	movq	%rax, %r14
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$69, %edx
	movl	$1, %esi
	leaq	.LC208(%rip), %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	cmpq	$0, g_compilation_arena(%rip)
	je	.L1738
.L1713:
	movq	g_libb_path(%rip), %rsi
	leaq	.LC209(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	read_file_all@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movl	$1, %esi
	movq	%rax, %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	%rbx, %rcx
	movl	$8019, %edx
	movl	$1, %esi
	leaq	.LC210(%rip), %rdi
	call	fwrite@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC211(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$36, %edx
	movl	$1, %esi
	leaq	.LC212(%rip), %rdi
	movq	%rax, %r13
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r13, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r13, %rdi
	call	free@PLT
	movq	%rbx, %rcx
	movl	$12470, %edx
	movl	$1, %esi
	leaq	.LC213(%rip), %rdi
	call	fwrite@PLT
	movq	g_libb_path(%rip), %rsi
	leaq	.LC214(%rip), %rdi
	xorl	%eax, %eax
	call	fmt@PLT
	movq	%r12, %rsi
	movq	%rax, %rdi
	movq	%rax, %r13
	call	read_file_all@PLT
	movq	%rbx, %rcx
	movl	$48, %edx
	movl	$1, %esi
	leaq	.LC215(%rip), %rdi
	movq	%rax, %r12
	call	fwrite@PLT
	movq	16(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r12, %rdi
	movl	$1, %esi
	call	fwrite@PLT
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	movq	%r12, %rdi
	call	free@PLT
	cmpq	$0, g_compilation_arena(%rip)
	je	.L1739
.L1714:
	cmpq	$0, 8+string_pool(%rip)
	jne	.L1740
.L1715:
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	emit_function_prototypes
	movq	8(%rsp), %r14
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	call	emit_global_declarations
	movq	%r14, %rdx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	emit_global_initializers
	cmpq	$0, 8(%rbp)
	je	.L1711
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	xorl	%r14d, %r14d
	jmp	.L1720
	.p2align 4,,10
	.p2align 3
.L1717:
	addq	$1, %r15
	cmpq	8(%rbp), %r15
	jnb	.L1741
.L1720:
	movq	0(%rbp), %rax
	movq	(%rax,%r15,8), %rax
	cmpl	$1, (%rax)
	jne	.L1717
	movq	8(%rax), %r12
	leaq	.LC15(%rip), %rsi
	movq	(%r12), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L1718
	leaq	.LC216(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	16(%r12), %r13
	call	__fprintf_chk@PLT
	movl	$1, %r14d
.L1719:
	movq	%rbx, %rcx
	movl	$6, %edx
	movl	$1, %esi
	addq	$1, %r15
	leaq	.LC217(%rip), %rdi
	call	fwrite@PLT
	movq	8(%rsp), %rdx
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	emit_function_body
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	cmpq	8(%rbp), %r15
	jb	.L1720
.L1741:
	testl	%r14d, %r14d
	jne	.L1742
.L1711:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1736
	addq	$40, %rsp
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
.L1718:
	.cfi_restore_state
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC22(%rip), %rdi
	call	fwrite@PLT
	movq	(%r12), %rsi
	movq	%rbx, %rdi
	call	emit_function_body_name
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	jmp	.L1719
	.p2align 4,,10
	.p2align 3
.L1737:
	movq	%rbx, %rcx
	movl	$25, %edx
	movl	$1, %esi
	leaq	.LC195(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1712
	.p2align 4,,10
	.p2align 3
.L1742:
	movq	%rbx, %rcx
	movl	$33, %edx
	movl	$1, %esi
	leaq	.LC218(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$29, %edx
	movl	$1, %esi
	leaq	.LC219(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$16, %edx
	movl	$1, %esi
	leaq	.LC220(%rip), %rdi
	call	fwrite@PLT
	movl	$2, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	cmpq	%rcx, %r13
	leaq	.LC221(%rip), %rdx
	cmovbe	%r13, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	leaq	.LC15(%rip), %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	call	fwrite@PLT
	testq	%r13, %r13
	jne	.L1743
.L1724:
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC24(%rip), %rdi
	call	fwrite@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1736
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	popq	%rbx
	.cfi_def_cfa_offset 48
	leaq	.LC122(%rip), %rdi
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L1740:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	emit_string_pool
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	jmp	.L1715
	.p2align 4,,10
	.p2align 3
.L1739:
	movq	%r13, %rdi
	call	free@PLT
	jmp	.L1714
	.p2align 4,,10
	.p2align 3
.L1738:
	movq	%r14, %rdi
	call	free@PLT
	jmp	.L1713
	.p2align 4,,10
	.p2align 3
.L1743:
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC222(%rip), %rdi
	call	fwrite@PLT
	cmpq	$1, %r13
	je	.L1724
	movq	%rbx, %rcx
	movl	$17, %edx
	movl	$1, %esi
	leaq	.LC223(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1724
.L1736:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE102:
	.size	emit_program_c, .-emit_program_c
	.section	.rodata.str1.8
	.align 8
.LC224:
	.string	"/* Generated by BCC - B Compiler */\n"
	.section	.rodata.str1.1
.LC225:
	.string	"#include \"libb.h\"\n\n"
	.section	.rodata.str1.8
	.align 8
.LC226:
	.string	"#include <ncurses.h>\n#include <panel.h>\n\n"
	.text
	.p2align 4
	.globl	emit_program_c_ext
	.type	emit_program_c_ext, @function
emit_program_c_ext:
.LFB103:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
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
	movq	%rdx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	80(%rsp), %esi
	testl	%esi, %esi
	je	.L1766
	pxor	%xmm0, %xmm0
	movq	%r14, %rdi
	movl	%r9d, current_word_bits(%rip)
	movaps	%xmm0, external_calls(%rip)
	pxor	%xmm0, %xmm0
	movups	%xmm0, 8+string_pool(%rip)
	movl	%ecx, current_byteptr(%rip)
	movq	%r14, current_program(%rip)
	movq	$0, 16+external_calls(%rip)
	movq	$0, string_pool(%rip)
	movq	$0, 8+name_map(%rip)
	call	collect_strings_program
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC224(%rip), %rdx
	call	__fprintf_chk@PLT
	movl	g_strict(%rip), %edx
	xorl	%ecx, %ecx
	movq	%rbx, %rdi
	movl	$2, %esi
	testl	%edx, %edx
	leaq	.LC197(%rip), %rdx
	setne	%cl
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	xorl	%ecx, %ecx
	testl	%r13d, %r13d
	movl	$2, %esi
	setne	%cl
	leaq	.LC198(%rip), %rdx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	%r12d, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	leaq	.LC199(%rip), %rdx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	$2, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC225(%rip), %rdx
	call	__fprintf_chk@PLT
	movl	g_use_curses(%rip), %ecx
	testl	%ecx, %ecx
	jne	.L1767
	cmpq	$0, 8+string_pool(%rip)
	jne	.L1768
.L1747:
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_function_prototypes
	movq	%rbp, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_global_declarations
	movq	%rbp, %rdx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	call	emit_global_initializers
	cmpq	$0, 8(%r14)
	je	.L1744
	movl	$0, 12(%rsp)
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	jmp	.L1752
	.p2align 4,,10
	.p2align 3
.L1749:
	addq	$1, %r15
	cmpq	8(%r14), %r15
	jnb	.L1769
.L1752:
	movq	(%r14), %rax
	movq	(%rax,%r15,8), %rax
	cmpl	$1, (%rax)
	jne	.L1749
	movq	8(%rax), %r12
	leaq	.LC15(%rip), %rsi
	movq	(%r12), %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L1750
	leaq	.LC216(%rip), %rdx
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	16(%r12), %r13
	call	__fprintf_chk@PLT
	movl	$1, 12(%rsp)
.L1751:
	movq	%rbx, %rcx
	movl	$6, %edx
	movl	$1, %esi
	addq	$1, %r15
	leaq	.LC217(%rip), %rdi
	call	fwrite@PLT
	movq	%rbp, %rdx
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	emit_function_body
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	cmpq	8(%r14), %r15
	jb	.L1752
.L1769:
	movl	12(%rsp), %eax
	testl	%eax, %eax
	jne	.L1770
.L1744:
	addq	$24, %rsp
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
.L1750:
	.cfi_restore_state
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC22(%rip), %rdi
	call	fwrite@PLT
	movq	(%r12), %rsi
	movq	%rbx, %rdi
	call	emit_function_body_name
	movq	%rbx, %rsi
	movl	$40, %edi
	call	fputc@PLT
	jmp	.L1751
	.p2align 4,,10
	.p2align 3
.L1770:
	movq	%rbx, %rcx
	movl	$33, %edx
	movl	$1, %esi
	leaq	.LC218(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$29, %edx
	movl	$1, %esi
	leaq	.LC219(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rcx
	movl	$16, %edx
	movl	$1, %esi
	leaq	.LC220(%rip), %rdi
	call	fwrite@PLT
	movl	$2, %ecx
	movl	$2, %esi
	movq	%rbx, %rdi
	cmpq	%rcx, %r13
	leaq	.LC221(%rip), %rdx
	cmovbe	%r13, %rcx
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	leaq	.LC15(%rip), %rdi
	call	get_mangled_name
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	fputs@PLT
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC36(%rip), %rdi
	call	fwrite@PLT
	testq	%r13, %r13
	jne	.L1771
.L1756:
	movq	%rbx, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC24(%rip), %rdi
	call	fwrite@PLT
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rcx
	movl	$2, %edx
	popq	%rbx
	.cfi_def_cfa_offset 48
	movl	$1, %esi
	leaq	.LC122(%rip), %rdi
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
	jmp	fwrite@PLT
	.p2align 4,,10
	.p2align 3
.L1768:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	emit_string_pool
	movq	%rbx, %rsi
	movl	$10, %edi
	call	fputc@PLT
	jmp	.L1747
	.p2align 4,,10
	.p2align 3
.L1767:
	movq	%rbx, %rcx
	movl	$41, %edx
	movl	$1, %esi
	leaq	.LC226(%rip), %rdi
	call	fwrite@PLT
	cmpq	$0, 8+string_pool(%rip)
	je	.L1747
	jmp	.L1768
	.p2align 4,,10
	.p2align 3
.L1766:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r14, %rsi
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
	jmp	emit_program_c
	.p2align 4,,10
	.p2align 3
.L1771:
	.cfi_restore_state
	movq	%rbx, %rcx
	movl	$12, %edx
	movl	$1, %esi
	leaq	.LC222(%rip), %rdi
	call	fwrite@PLT
	cmpq	$1, %r13
	je	.L1756
	movq	%rbx, %rcx
	movl	$17, %edx
	movl	$1, %esi
	leaq	.LC223(%rip), %rdi
	call	fwrite@PLT
	jmp	.L1756
	.cfi_endproc
.LFE103:
	.size	emit_program_c_ext, .-emit_program_c_ext
	.section	.rodata
	.align 16
	.type	CSWTCH.190, @object
	.size	CSWTCH.190, 24
CSWTCH.190:
	.long	24
	.long	25
	.long	26
	.long	27
	.long	22
	.long	23
	.globl	g_libb_path
	.bss
	.align 8
	.type	g_libb_path, @object
	.size	g_libb_path, 8
g_libb_path:
	.zero	8
	.local	g_loop_id
	.comm	g_loop_id,4,4
	.local	g_switch_id
	.comm	g_switch_id,4,4
	.local	g_ctrl
	.comm	g_ctrl,8,8
	.local	expression_id
	.comm	expression_id,4,4
	.local	function_labels
	.comm	function_labels,24,16
	.local	current_byteptr
	.comm	current_byteptr,4,4
	.local	current_program
	.comm	current_program,8,8
	.section	.rodata.str1.1
.LC227:
	.string	"break"
.LC228:
	.string	"case"
.LC229:
	.string	"char"
.LC230:
	.string	"const"
.LC231:
	.string	"continue"
.LC232:
	.string	"default"
.LC233:
	.string	"do"
.LC234:
	.string	"double"
.LC235:
	.string	"else"
.LC236:
	.string	"enum"
.LC237:
	.string	"extern"
.LC238:
	.string	"float"
.LC239:
	.string	"for"
.LC240:
	.string	"goto"
.LC241:
	.string	"if"
.LC242:
	.string	"inline"
.LC243:
	.string	"int"
.LC244:
	.string	"long"
.LC245:
	.string	"register"
.LC246:
	.string	"restrict"
.LC247:
	.string	"short"
.LC248:
	.string	"signed"
.LC249:
	.string	"sizeof"
.LC250:
	.string	"static"
.LC251:
	.string	"struct"
.LC252:
	.string	"switch"
.LC253:
	.string	"typedef"
.LC254:
	.string	"union"
.LC255:
	.string	"unsigned"
.LC256:
	.string	"volatile"
.LC257:
	.string	"while"
.LC258:
	.string	"_Bool"
.LC259:
	.string	"_Complex"
.LC260:
	.string	"_Imaginary"
.LC261:
	.string	"_Alignas"
.LC262:
	.string	"_Alignof"
.LC263:
	.string	"_Atomic"
.LC264:
	.string	"_Generic"
.LC265:
	.string	"_Noreturn"
.LC266:
	.string	"_Static_assert"
.LC267:
	.string	"_Thread_local"
.LC268:
	.string	"NULL"
.LC269:
	.string	"true"
.LC270:
	.string	"false"
.LC271:
	.string	"bool"
.LC272:
	.string	"word"
.LC273:
	.string	"B_PTR"
.LC274:
	.string	"B_ADDR"
.LC275:
	.string	"B_DEREF"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	c_keywords, @object
	.size	c_keywords, 424
c_keywords:
	.quad	.LC4
	.quad	.LC227
	.quad	.LC228
	.quad	.LC229
	.quad	.LC230
	.quad	.LC231
	.quad	.LC232
	.quad	.LC233
	.quad	.LC234
	.quad	.LC235
	.quad	.LC236
	.quad	.LC237
	.quad	.LC238
	.quad	.LC239
	.quad	.LC240
	.quad	.LC241
	.quad	.LC242
	.quad	.LC243
	.quad	.LC244
	.quad	.LC245
	.quad	.LC246
	.quad	.LC146
	.quad	.LC247
	.quad	.LC248
	.quad	.LC249
	.quad	.LC250
	.quad	.LC251
	.quad	.LC252
	.quad	.LC253
	.quad	.LC254
	.quad	.LC255
	.quad	.LC23
	.quad	.LC256
	.quad	.LC257
	.quad	.LC258
	.quad	.LC259
	.quad	.LC260
	.quad	.LC261
	.quad	.LC262
	.quad	.LC263
	.quad	.LC264
	.quad	.LC265
	.quad	.LC266
	.quad	.LC267
	.quad	.LC268
	.quad	.LC269
	.quad	.LC270
	.quad	.LC271
	.quad	.LC272
	.quad	.LC273
	.quad	.LC274
	.quad	.LC275
	.quad	0
	.local	name_map
	.comm	name_map,24,16
	.local	external_calls
	.comm	external_calls,24,16
	.local	string_pool
	.comm	string_pool,24,16
	.local	current_word_bits
	.comm	current_word_bits,4,4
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
