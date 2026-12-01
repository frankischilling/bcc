	.file	"util.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"*0"
.LC1:
	.string	"*e"
.LC2:
	.string	"*t"
.LC3:
	.string	"*n"
	.text
	.p2align 4
	.type	dump_string, @function
dump_string:
.LFB50:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC2(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC3(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC0(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdi, %r12
	movl	%edx, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%edx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	%rsi, 8(%rsp)
	movq	stdout(%rip), %rsi
	call	putc@PLT
	movq	8(%rsp), %rcx
	leaq	(%r12,%rcx), %rbx
	testq	%rcx, %rcx
	jne	.L13
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L21:
	testb	%al, %al
	je	.L5
	movzbl	%al, %edx
	cmpb	$4, %al
	jne	.L7
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC1(%rip), %rdi
	call	fwrite@PLT
.L10:
	addq	$1, %r12
	cmpq	%r12, %rbx
	je	.L14
.L13:
	movzbl	(%r12), %eax
	movq	stdout(%rip), %rcx
	cmpb	$9, %al
	je	.L3
	jle	.L21
	cmpb	$10, %al
	jne	.L22
	movl	$2, %edx
	movl	$1, %esi
	movq	%r14, %rdi
	addq	$1, %r12
	call	fwrite@PLT
	cmpq	%r12, %rbx
	jne	.L13
.L14:
	movq	stdout(%rip), %rsi
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%ebp, %edi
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
	jmp	putc@PLT
	.p2align 4,,10
	.p2align 3
.L3:
	.cfi_restore_state
	movl	$2, %edx
	movl	$1, %esi
	movq	%r15, %rdi
	call	fwrite@PLT
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L22:
	movsbl	%al, %edx
	cmpb	$42, %al
	je	.L11
	cmpl	%edx, %ebp
	jne	.L7
.L11:
	movq	%rcx, %rsi
	movl	$42, %edi
	movl	%edx, 8(%rsp)
	call	putc@PLT
	movq	stdout(%rip), %rcx
	movl	8(%rsp), %edx
.L7:
	movq	%rcx, %rsi
	movl	%edx, %edi
	call	putc@PLT
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L5:
	movl	$2, %edx
	movl	$1, %esi
	movq	%r13, %rdi
	call	fwrite@PLT
	jmp	.L10
	.cfi_endproc
.LFE50:
	.size	dump_string, .-dump_string
	.section	.rodata.str1.1
.LC4:
	.string	"Tokens:\n"
.LC5:
	.string	"  %s"
.LC6:
	.string	" '%s'"
.LC7:
	.string	" %ld"
.LC8:
	.string	" at %s:%d:%d\n"
	.text
	.p2align 4
	.globl	dump_token_stream
	.type	dump_token_stream, @function
dump_token_stream:
.LFB51:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	.LC4(%rip), %rsi
	xorl	%eax, %eax
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	movl	$2, %edi
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	__printf_chk@PLT
	movl	40(%rbx), %edi
	testl	%edi, %edi
	je	.L24
	leaq	.LC5(%rip), %r12
	leaq	.LC8(%rip), %rbp
	leaq	.LC6(%rip), %r13
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L35:
	movq	%r13, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L26:
	movl	80(%rbx), %ecx
	movq	88(%rbx), %rdx
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	84(%rbx), %r8d
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	next@PLT
	movl	40(%rbx), %edi
	testl	%edi, %edi
	je	.L24
.L28:
	call	tk_name@PLT
	movq	%r12, %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	40(%rbx), %eax
	cmpl	$3, %eax
	je	.L34
	movq	48(%rbx), %rdx
	testq	%rdx, %rdx
	jne	.L35
	cmpl	$2, %eax
	jne	.L26
	movq	72(%rbx), %rdx
	leaq	.LC7(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L34:
	movq	stdout(%rip), %rsi
	movl	$32, %edi
	call	putc@PLT
	movq	56(%rbx), %rsi
	movq	48(%rbx), %rdi
	movl	$39, %edx
	call	dump_string
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L24:
	movq	stdout(%rip), %rsi
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	movl	$10, %edi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	putc@PLT
	.cfi_endproc
.LFE51:
	.size	dump_token_stream, .-dump_token_stream
	.section	.rodata.str1.1
.LC9:
	.string	" "
.LC10:
	.string	"(null)\n"
.LC11:
	.string	"NUM %ld\n"
.LC12:
	.string	"STR "
.LC13:
	.string	"VAR %s\n"
.LC14:
	.string	"UNARY %s\n"
.LC15:
	.string	"BINARY %s\n"
.LC16:
	.string	"ASSIGN %s\n"
.LC17:
	.string	"INDEX\n"
.LC18:
	.string	"POST %s\n"
.LC19:
	.string	"EXPR kind %d\n"
	.text
	.p2align 4
	.globl	dump_expr
	.type	dump_expr, @function
dump_expr:
.LFB53:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leal	2(%rsi), %r15d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.L43(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC9(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
.L37:
	testl	%ebp, %ebp
	jle	.L38
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L39:
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addl	$1, %ebx
	call	__printf_chk@PLT
	cmpl	%ebp, %ebx
	jne	.L39
.L38:
	testq	%r13, %r13
	je	.L56
	movl	0(%r13), %edx
	cmpl	$8, %edx
	ja	.L41
	movl	%edx, %eax
	movslq	(%r14,%rax,4), %rax
	addq	%r14, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L43:
	.long	.L50-.L43
	.long	.L49-.L43
	.long	.L48-.L43
	.long	.L41-.L43
	.long	.L47-.L43
	.long	.L46-.L43
	.long	.L45-.L43
	.long	.L44-.L43
	.long	.L42-.L43
	.text
	.p2align 4,,10
	.p2align 3
.L42:
	movl	48(%r13), %edi
	call	tk_name@PLT
	leaq	.LC16(%rip), %rsi
	movq	%rax, %rdx
.L54:
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	56(%r13), %rdi
	movl	%r15d, %esi
	call	dump_expr
	movq	64(%r13), %r13
.L51:
	addl	$2, %ebp
	addl	$2, %r15d
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L44:
	movl	48(%r13), %edi
	call	tk_name@PLT
	leaq	.LC15(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L45:
	movl	48(%r13), %edi
	call	tk_name@PLT
	leaq	.LC18(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	56(%r13), %r13
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L46:
	movl	48(%r13), %edi
	call	tk_name@PLT
	leaq	.LC14(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	56(%r13), %r13
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L47:
	leaq	.LC17(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	48(%r13), %rdi
	movl	%r15d, %esi
	call	dump_expr
	movq	56(%r13), %r13
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L48:
	movq	48(%r13), %rdx
	leaq	.LC13(%rip), %rsi
.L55:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L49:
	.cfi_restore_state
	movq	stdout(%rip), %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC12(%rip), %rdi
	call	fwrite@PLT
	movq	40(%r13), %rsi
	movq	48(%r13), %rdi
	movl	$34, %edx
	call	dump_string
	movq	stdout(%rip), %rsi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
	jmp	putc@PLT
	.p2align 4,,10
	.p2align 3
.L50:
	.cfi_restore_state
	movq	48(%r13), %rdx
	leaq	.LC11(%rip), %rsi
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L41:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	leaq	.LC19(%rip), %rsi
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
.L56:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE53:
	.size	dump_expr, .-dump_expr
	.section	.rodata.str1.1
.LC20:
	.string	"EMPTY\n"
.LC21:
	.string	"BLOCK\n"
.LC22:
	.string	"AUTO\n"
.LC23:
	.string	"IF\n"
.LC24:
	.string	"ELSE\n"
.LC25:
	.string	"WHILE\n"
.LC26:
	.string	"RETURN\n"
.LC27:
	.string	"EXPR\n"
.LC28:
	.string	"STMT kind %d\n"
	.text
	.p2align 4
	.globl	dump_stmt
	.type	dump_stmt, @function
dump_stmt:
.LFB54:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.L65(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC9(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
.L58:
	xorl	%ebx, %ebx
	testl	%ebp, %ebp
	jle	.L62
	.p2align 4,,10
	.p2align 3
.L59:
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addl	$1, %ebx
	call	__printf_chk@PLT
	cmpl	%ebx, %ebp
	jne	.L59
.L62:
	testq	%r13, %r13
	je	.L94
	movl	0(%r13), %edx
	cmpl	$6, %edx
	ja	.L63
	movslq	(%r14,%rdx,4), %rax
	addq	%r14, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L65:
	.long	.L71-.L65
	.long	.L70-.L65
	.long	.L69-.L65
	.long	.L68-.L65
	.long	.L67-.L65
	.long	.L66-.L65
	.long	.L64-.L65
	.text
	.p2align 4,,10
	.p2align 3
.L66:
	leaq	.LC26(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	16(%r13), %rdi
	leal	2(%rbp), %esi
	testq	%rdi, %rdi
	je	.L57
.L93:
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
	jmp	dump_expr
	.p2align 4,,10
	.p2align 3
.L64:
	.cfi_restore_state
	leaq	.LC27(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	16(%r13), %rdi
	leal	2(%rbp), %esi
	jmp	.L93
	.p2align 4,,10
	.p2align 3
.L70:
	xorl	%eax, %eax
	leaq	.LC21(%rip), %rsi
	movl	$2, %edi
	xorl	%ebx, %ebx
	call	__printf_chk@PLT
	addl	$2, %ebp
	cmpq	$0, 24(%r13)
	je	.L57
.L74:
	movq	16(%r13), %rax
	movl	%ebp, %esi
	movq	(%rax,%rbx,8), %rdi
	addq	$1, %rbx
	call	dump_stmt
	cmpq	24(%r13), %rbx
	jb	.L74
.L57:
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
.L69:
	.cfi_restore_state
	leaq	.LC22(%rip), %rsi
.L92:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L68:
	.cfi_restore_state
	leaq	.LC23(%rip), %rsi
	movl	$2, %edi
	leal	2(%rbp), %ebx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	16(%r13), %rdi
	movl	%ebx, %esi
	movl	%ebx, 12(%rsp)
	call	dump_expr
	movq	24(%r13), %rdi
	movl	%ebx, %esi
	call	dump_stmt
	cmpq	$0, 32(%r13)
	je	.L57
	xorl	%r15d, %r15d
	leaq	.LC9(%rip), %rbx
	cmpl	$-1, %ebp
	jl	.L78
	.p2align 4,,10
	.p2align 3
.L76:
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%r15d, %eax
	addl	$1, %r15d
	cmpl	%eax, %ebp
	jge	.L76
.L78:
	leaq	.LC24(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	32(%r13), %r13
	jmp	.L77
	.p2align 4,,10
	.p2align 3
.L67:
	leaq	.LC25(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leal	2(%rbp), %eax
	movq	16(%r13), %rdi
	movl	%eax, %esi
	movl	%eax, 12(%rsp)
	call	dump_expr
	movq	24(%r13), %r13
.L77:
	movl	12(%rsp), %ebp
	jmp	.L58
	.p2align 4,,10
	.p2align 3
.L71:
	leaq	.LC20(%rip), %rsi
	jmp	.L92
.L63:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	leaq	.LC28(%rip), %rsi
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
.L94:
	.cfi_restore_state
	leaq	.LC10(%rip), %rsi
	jmp	.L92
	.cfi_endproc
.LFE54:
	.size	dump_stmt, .-dump_stmt
	.section	.rodata.str1.1
.LC29:
	.string	"AST:\n"
.LC30:
	.string	"Top level %zu:\n"
.LC31:
	.string	"  GAUTO\n"
.LC32:
	.string	"  FUNC %s\n"
.LC33:
	.string	"  EXTERN_DEF\n"
.LC34:
	.string	"  EXTERN_DECL\n"
.LC35:
	.string	"\n"
	.text
	.p2align 4
	.globl	dump_ast_program
	.type	dump_ast_program, @function
dump_ast_program:
.LFB52:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%eax, %eax
	leaq	.LC29(%rip), %rsi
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
	movq	%rdi, %rbx
	movl	$2, %edi
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	cmpq	$0, 8(%rbx)
	je	.L96
	xorl	%r12d, %r12d
	leaq	.LC30(%rip), %rbp
	leaq	.LC33(%rip), %r15
	leaq	.LC34(%rip), %r14
	jmp	.L103
	.p2align 4,,10
	.p2align 3
.L108:
	testl	%eax, %eax
	je	.L107
	movq	8(%r13), %rax
	leaq	.LC32(%rip), %rsi
	movl	$2, %edi
	movq	(%rax), %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	8(%r13), %rax
	movl	$2, %esi
	movq	32(%rax), %rdi
	call	dump_stmt
.L102:
	addq	$1, %r12
	cmpq	8(%rbx), %r12
	jnb	.L96
.L103:
	movq	(%rbx), %rax
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movl	$2, %edi
	movq	(%rax,%r12,8), %r13
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	0(%r13), %eax
	cmpl	$2, %eax
	je	.L97
	jbe	.L108
	cmpl	$3, %eax
	jne	.L102
	movq	%r14, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$1, %r12
	call	__printf_chk@PLT
	cmpq	8(%rbx), %r12
	jb	.L103
.L96:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	leaq	.LC35(%rip), %rsi
	movl	$2, %edi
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
	jmp	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L97:
	.cfi_restore_state
	movq	%r15, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L107:
	leaq	.LC31(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L102
	.cfi_endproc
.LFE52:
	.size	dump_ast_program, .-dump_ast_program
	.section	.rodata.str1.1
.LC36:
	.string	"bcc: "
	.text
	.p2align 4
	.globl	dief
	.type	dief, @function
dief:
.LFB55:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	subq	$208, %rsp
	.cfi_def_cfa_offset 224
	movq	%rsi, 40(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.L110
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.L110:
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	224(%rsp), %rax
	movl	$2, %esi
	movq	stderr(%rip), %rdi
	movq	%rax, 8(%rsp)
	leaq	32(%rsp), %rax
	leaq	.LC36(%rip), %rdx
	movq	%rax, 16(%rsp)
	xorl	%eax, %eax
	movl	$8, (%rsp)
	movl	$48, 4(%rsp)
	call	__fprintf_chk@PLT
	movq	%rsp, %rcx
	movq	%rbx, %rdx
	movl	$2, %esi
	movq	stderr(%rip), %rdi
	call	__vfprintf_chk@PLT
	movq	stderr(%rip), %rdi
	leaq	.LC35(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	movl	$1, %edi
	call	exit@PLT
	.cfi_endproc
.LFE55:
	.size	dief, .-dief
	.section	.rodata.str1.1
.LC37:
	.string	"%s:%d:%d: "
.LC38:
	.string	"sx %s:%d\n"
.LC39:
	.string	"    "
.LC40:
	.string	"^\n"
	.text
	.p2align 4
	.globl	error_at
	.type	error_at, @function
error_at:
.LFB56:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rdx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	%rsi, %rbx
	subq	$208, %rsp
	.cfi_def_cfa_offset 256
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.L114
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.L114:
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	256(%rsp), %rax
	movq	48(%r12), %rcx
	movl	$24, (%rsp)
	movq	%rax, 8(%rsp)
	leaq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
	movl	g_verbose_errors(%rip), %eax
	movl	$48, 4(%rsp)
	testl	%eax, %eax
	je	.L115
	movl	44(%r12), %r9d
	movl	40(%r12), %r8d
	xorl	%eax, %eax
	leaq	.LC37(%rip), %rdx
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	leaq	.LC35(%rip), %r13
	call	__fprintf_chk@PLT
	movq	%rbp, %rdx
	movl	$2, %esi
	movq	%rsp, %rcx
	movq	stderr(%rip), %rdi
	call	__vfprintf_chk@PLT
	movq	%r13, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
.L116:
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	1(%rbx), %rdx
	movl	$1, %ecx
	addq	%rdx, %rax
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L119:
	cmpl	%ecx, 40(%r12)
	jle	.L124
	cmpb	$10, -1(%rdx)
	jne	.L118
	addl	$1, %ecx
	movq	%rdx, %rbx
.L118:
	addq	$1, %rdx
.L117:
	cmpq	%rdx, %rax
	jne	.L119
.L124:
	movzbl	(%rbx), %eax
	movq	stderr(%rip), %rdi
	testb	%al, %al
	je	.L122
	movq	%rbx, %rbp
	cmpb	$10, %al
	je	.L122
	.p2align 4,,10
	.p2align 3
.L120:
	movzbl	1(%rbp), %eax
	addq	$1, %rbp
	testb	%al, %al
	je	.L134
	cmpb	$10, %al
	jne	.L120
.L134:
	leaq	.LC39(%rip), %r14
	xorl	%eax, %eax
	movl	$2, %esi
	movq	%r14, %rdx
	call	__fprintf_chk@PLT
	cmpq	%rbp, %rbx
	jnb	.L127
	.p2align 4,,10
	.p2align 3
.L126:
	movsbl	(%rbx), %edi
	movq	stderr(%rip), %rsi
	addq	$1, %rbx
	call	fputc@PLT
	cmpq	%rbp, %rbx
	jne	.L126
.L127:
	movq	%r13, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$1, %ebx
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	xorl	%eax, %eax
	movq	%r14, %rdx
	movl	$2, %esi
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	cmpl	$1, 44(%r12)
	jle	.L130
	.p2align 4,,10
	.p2align 3
.L129:
	movq	stderr(%rip), %rsi
	movl	$32, %edi
	addl	$1, %ebx
	call	fputc@PLT
	cmpl	%ebx, 44(%r12)
	jg	.L129
.L130:
	movq	stderr(%rip), %rdi
	leaq	.LC40(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	$1, %edi
	call	exit@PLT
.L115:
	movl	40(%r12), %r8d
	movq	stderr(%rip), %rdi
	leaq	.LC38(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	leaq	.LC35(%rip), %r13
	call	__fprintf_chk@PLT
	jmp	.L116
.L122:
	leaq	.LC39(%rip), %r14
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r14, %rdx
	call	__fprintf_chk@PLT
	jmp	.L127
	.cfi_endproc
.LFE56:
	.size	error_at, .-error_at
	.section	.rodata.str1.1
.LC41:
	.string	"out of memory"
	.text
	.p2align 4
	.globl	xstrdup_range
	.type	xstrdup_range, @function
xstrdup_range:
.LFB59:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	xorl	%eax, %eax
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	subq	%rsi, %r12
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	g_compilation_arena(%rip), %rdi
	cmpq	%rdx, %rsi
	cmovnb	%rax, %r12
	testq	%rdi, %rdi
	je	.L150
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	movq	%rbp, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	arena_xstrdup_range@PLT
	.p2align 4,,10
	.p2align 3
.L150:
	.cfi_restore_state
	leaq	1(%r12), %r13
	movq	%r13, %rdi
	call	malloc@PLT
	movq	%rax, %rdi
	testq	%rax, %rax
	je	.L154
	leaq	0(%rbp,%rbx), %rsi
	movq	%r13, %rcx
	movq	%r12, %rdx
	call	__memcpy_chk@PLT
	movb	$0, (%rax,%r12)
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
.L154:
	.cfi_restore_state
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	dief
	.cfi_endproc
.LFE59:
	.size	xstrdup_range, .-xstrdup_range
	.p2align 4
	.globl	sdup
	.type	sdup, @function
sdup:
.LFB60:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	je	.L159
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	g_compilation_arena(%rip), %rdi
	testq	%rdi, %rdi
	je	.L157
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rsi
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
	jmp	arena_sdup@PLT
	.p2align 4,,10
	.p2align 3
.L157:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	1(%rax), %rbp
	movq	%rbp, %rdi
	call	malloc@PLT
	movq	%rax, %rdi
	testq	%rax, %rax
	je	.L164
	movq	%rbp, %rcx
	movq	%rbp, %rdx
	movq	%rbx, %rsi
	call	__memcpy_chk@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L159:
	.cfi_restore 3
	.cfi_restore 6
	xorl	%eax, %eax
	ret
.L164:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	dief
	.cfi_endproc
.LFE60:
	.size	sdup, .-sdup
	.section	.rodata.str1.1
.LC42:
	.string	"%s/%s"
	.text
	.p2align 4
	.globl	resolve_include_path
	.type	resolve_include_path, @function
resolve_include_path:
.LFB49:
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
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	xorl	%esi, %esi
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	call	access@PLT
	testl	%eax, %eax
	je	.L186
	testq	%rbx, %rbx
	je	.L167
	movl	$47, %esi
	movq	%rbx, %rdi
	call	strrchr@PLT
	testq	%rax, %rax
	je	.L167
	subq	%rbx, %rax
	movq	%r12, %rdi
	movq	%rax, %rbp
	leaq	1(%rax), %r15
	call	strlen@PLT
	leaq	2(%rbp,%rax), %rbp
	movq	%rax, %r13
	movq	%rbp, %rdi
	call	malloc@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L172
	movq	%rbp, %rcx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	__memcpy_chk@PLT
	cmpq	%r15, %rbp
	movq	%rbp, %rcx
	leaq	1(%r13), %rdx
	cmovb	%r15, %rcx
	leaq	(%r14,%r15), %rdi
	movq	%r12, %rsi
	subq	%r15, %rcx
	call	__memcpy_chk@PLT
	movq	%r14, %rdi
	xorl	%esi, %esi
	call	access@PLT
	movq	%r14, %rdi
	testl	%eax, %eax
	je	.L187
	call	free@PLT
.L167:
	cmpq	$0, 8+g_include_paths(%rip)
	je	.L171
	xorl	%ebp, %ebp
	leaq	g_include_paths(%rip), %r14
	jmp	.L174
	.p2align 4,,10
	.p2align 3
.L173:
	call	free@PLT
	addq	$1, %rbp
	cmpq	8+g_include_paths(%rip), %rbp
	jnb	.L171
.L174:
	movq	(%r14), %rax
	movq	(%rax,%rbp,8), %r13
	movq	%r13, %rdi
	call	strlen@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	strlen@PLT
	leaq	2(%rbx,%rax), %r15
	movq	%r15, %rdi
	call	malloc@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L172
	movq	%rax, %rdi
	movq	%r12, %r9
	movq	%r13, %r8
	movq	%r15, %rdx
	leaq	.LC42(%rip), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	movq	%rbx, %rdi
	xorl	%esi, %esi
	call	access@PLT
	movq	%rbx, %rdi
	testl	%eax, %eax
	jne	.L173
	call	sdup
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	free@PLT
.L165:
	addq	$8, %rsp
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
	.p2align 4,,10
	.p2align 3
.L171:
	.cfi_restore_state
	xorl	%ebp, %ebp
	jmp	.L165
	.p2align 4,,10
	.p2align 3
.L186:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r12, %rdi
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
	jmp	sdup
	.p2align 4,,10
	.p2align 3
.L187:
	.cfi_restore_state
	call	sdup
	movq	%r14, %rdi
	movq	%rax, %rbp
	call	free@PLT
	jmp	.L165
.L172:
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	dief
	.cfi_endproc
.LFE49:
	.size	resolve_include_path, .-resolve_include_path
	.section	.rodata.str1.1
.LC43:
	.string	"fmt: vsnprintf failed"
	.text
	.p2align 4
	.globl	fmt
	.type	fmt, @function
fmt:
.LFB61:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$240, %rsp
	.cfi_def_cfa_offset 272
	movq	%rsi, 72(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	testb	%al, %al
	je	.L189
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm2, 144(%rsp)
	movaps	%xmm3, 160(%rsp)
	movaps	%xmm4, 176(%rsp)
	movaps	%xmm5, 192(%rsp)
	movaps	%xmm6, 208(%rsp)
	movaps	%xmm7, 224(%rsp)
.L189:
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	272(%rsp), %rax
	xorl	%esi, %esi
	xorl	%edi, %edi
	movq	%rax, 16(%rsp)
	leaq	8(%rsp), %r9
	leaq	64(%rsp), %rax
	movq	%r12, %r8
	movl	$8, 8(%rsp)
	movq	$-1, %rcx
	movl	$2, %edx
	movl	$48, 12(%rsp)
	movdqu	8(%rsp), %xmm0
	movq	%rax, 24(%rsp)
	movq	%rax, 48(%rsp)
	movups	%xmm0, 32(%rsp)
	call	__vsnprintf_chk@PLT
	testl	%eax, %eax
	js	.L196
	movq	g_compilation_arena(%rip), %rdi
	cltq
	leaq	1(%rax), %rbx
	testq	%rdi, %rdi
	je	.L191
	movq	%rbx, %rsi
	call	arena_alloc@PLT
	movq	%rax, %rbp
.L192:
	testq	%rbp, %rbp
	je	.L197
	leaq	32(%rsp), %r9
	movq	%r12, %r8
	movl	$2, %edx
	movq	%rbx, %rsi
	movq	$-1, %rcx
	movq	%rbp, %rdi
	call	__vsnprintf_chk@PLT
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L198
	addq	$240, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movq	%rbp, %rax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L191:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	malloc@PLT
	movq	%rax, %rbp
	jmp	.L192
.L196:
	leaq	.LC43(%rip), %rdi
	xorl	%eax, %eax
	call	dief
.L198:
	call	__stack_chk_fail@PLT
.L197:
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	dief
	.cfi_endproc
.LFE61:
	.size	fmt, .-fmt
	.p2align 4
	.globl	vec_new
	.type	vec_new, @function
vec_new:
.LFB62:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	g_compilation_arena(%rip), %rdi
	movl	$24, %esi
	testq	%rdi, %rdi
	je	.L200
	call	arena_alloc@PLT
	pxor	%xmm0, %xmm0
	movq	$0, 16(%rax)
	movups	%xmm0, (%rax)
.L199:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L200:
	.cfi_restore_state
	movl	$1, %edi
	call	calloc@PLT
	testq	%rax, %rax
	jne	.L199
	leaq	.LC41(%rip), %rdi
	call	dief
	.cfi_endproc
.LFE62:
	.size	vec_new, .-vec_new
	.section	.rodata.str1.1
.LC44:
	.string	"vector capacity too large"
	.text
	.p2align 4
	.globl	vec_push
	.type	vec_push, @function
vec_push:
.LFB63:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	8(%rdi), %rsi
	cmpq	16(%rdi), %rsi
	je	.L204
	movq	(%rdi), %rcx
.L205:
	leaq	1(%rsi), %rax
	movq	%rax, 8(%rbx)
	movq	%r12, (%rcx,%rsi,8)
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
.L204:
	.cfi_restore_state
	movq	%rsi, %rax
	shrq	$60, %rax
	jne	.L216
	testq	%rsi, %rsi
	jne	.L217
	movq	g_compilation_arena(%rip), %rdi
	movl	$64, %esi
	movl	$8, %ebp
	testq	%rdi, %rdi
	je	.L208
.L218:
	call	arena_alloc@PLT
	movq	(%rbx), %rsi
	movq	%rax, %rcx
	testq	%rsi, %rsi
	je	.L210
	movq	8(%rbx), %rax
	movq	%rcx, %rdi
	leaq	0(,%rax,8), %rdx
	call	memcpy@PLT
	movq	%rax, %rcx
.L210:
	movq	%rcx, (%rbx)
	movq	8(%rbx), %rsi
	movq	%rbp, 16(%rbx)
	jmp	.L205
	.p2align 4,,10
	.p2align 3
.L217:
	movq	g_compilation_arena(%rip), %rdi
	leaq	(%rsi,%rsi), %rbp
	salq	$4, %rsi
	testq	%rdi, %rdi
	jne	.L218
.L208:
	movq	(%rbx), %rdi
	call	realloc@PLT
	movq	%rax, %rcx
	testq	%rax, %rax
	jne	.L210
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	dief
.L216:
	leaq	.LC44(%rip), %rdi
	xorl	%eax, %eax
	call	dief
	.cfi_endproc
.LFE63:
	.size	vec_push, .-vec_push
	.p2align 4
	.globl	xmalloc
	.type	xmalloc, @function
xmalloc:
.LFB64:
	.cfi_startproc
	endbr64
	movq	g_compilation_arena(%rip), %rax
	testq	%rax, %rax
	je	.L220
	movq	%rdi, %rsi
	movq	%rax, %rdi
	jmp	arena_alloc@PLT
	.p2align 4,,10
	.p2align 3
.L220:
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	malloc@PLT
	testq	%rax, %rax
	je	.L224
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L224:
	.cfi_restore_state
	leaq	.LC41(%rip), %rdi
	call	dief
	.cfi_endproc
.LFE64:
	.size	xmalloc, .-xmalloc
	.section	.rodata.str1.1
.LC45:
	.string	"$)"
.LC46:
	.string	"()"
.LC47:
	.string	"*/"
.LC48:
	.string	"[]"
.LC49:
	.string	">c"
.LC50:
	.string	">e"
.LC51:
	.string	">i"
.LC52:
	.string	">s"
.LC53:
	.string	"ex"
.LC54:
	.string	"lv"
.LC55:
	.string	"rd"
.LC56:
	.string	"sx"
.LC57:
	.string	"un"
.LC58:
	.string	"xx"
.LC59:
	.string	"??"
	.text
	.p2align 4
	.globl	get_error_code
	.type	get_error_code, @function
get_error_code:
.LFB65:
	.cfi_startproc
	endbr64
	cmpl	$13, %edi
	ja	.L226
	leaq	.L228(%rip), %rdx
	movl	%edi, %edi
	movslq	(%rdx,%rdi,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L228:
	.long	.L241-.L228
	.long	.L242-.L228
	.long	.L239-.L228
	.long	.L238-.L228
	.long	.L237-.L228
	.long	.L236-.L228
	.long	.L235-.L228
	.long	.L234-.L228
	.long	.L233-.L228
	.long	.L232-.L228
	.long	.L231-.L228
	.long	.L230-.L228
	.long	.L229-.L228
	.long	.L227-.L228
	.text
	.p2align 4,,10
	.p2align 3
.L242:
	leaq	.LC46(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L241:
	leaq	.LC45(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L227:
	leaq	.LC58(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L238:
	leaq	.LC48(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L237:
	leaq	.LC49(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L236:
	leaq	.LC50(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L235:
	leaq	.LC51(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L239:
	leaq	.LC47(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L230:
	leaq	.LC56(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L229:
	leaq	.LC57(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L234:
	leaq	.LC52(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L233:
	leaq	.LC53(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L232:
	leaq	.LC54(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L231:
	leaq	.LC55(%rip), %rax
	ret
.L226:
	leaq	.LC59(%rip), %rax
	ret
	.cfi_endproc
.LFE65:
	.size	get_error_code, .-get_error_code
	.section	.rodata.str1.1
.LC60:
	.string	"{} imbalance"
.LC61:
	.string	"() imbalance"
.LC62:
	.string	"/* */ imbalance"
.LC63:
	.string	"[] imbalance"
.LC64:
	.string	"case table overflow (fatal)"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC65:
	.string	"expression stack overflow (fatal)"
	.section	.rodata.str1.1
.LC66:
	.string	"label table overflow (fatal)"
.LC67:
	.string	"symbol table overflow (fatal)"
.LC68:
	.string	"expression syntax"
.LC69:
	.string	"rvalue where lvalue expected"
.LC70:
	.string	"name redeclaration"
.LC71:
	.string	"statement syntax"
.LC72:
	.string	"undefined name"
.LC73:
	.string	"external syntax"
.LC74:
	.string	"unknown error"
	.text
	.p2align 4
	.globl	get_error_message
	.type	get_error_message, @function
get_error_message:
.LFB66:
	.cfi_startproc
	endbr64
	cmpl	$13, %edi
	ja	.L244
	leaq	.L246(%rip), %rdx
	movl	%edi, %edi
	movslq	(%rdx,%rdi,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L246:
	.long	.L259-.L246
	.long	.L260-.L246
	.long	.L257-.L246
	.long	.L256-.L246
	.long	.L255-.L246
	.long	.L254-.L246
	.long	.L253-.L246
	.long	.L252-.L246
	.long	.L251-.L246
	.long	.L250-.L246
	.long	.L249-.L246
	.long	.L248-.L246
	.long	.L247-.L246
	.long	.L245-.L246
	.text
	.p2align 4,,10
	.p2align 3
.L260:
	leaq	.LC61(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L259:
	leaq	.LC60(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L245:
	leaq	.LC73(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L256:
	leaq	.LC63(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L255:
	leaq	.LC64(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L254:
	leaq	.LC65(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L253:
	leaq	.LC66(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L257:
	leaq	.LC62(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L248:
	leaq	.LC71(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L247:
	leaq	.LC72(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L252:
	leaq	.LC67(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L251:
	leaq	.LC68(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L250:
	leaq	.LC69(%rip), %rax
	ret
	.p2align 4,,10
	.p2align 3
.L249:
	leaq	.LC70(%rip), %rax
	ret
.L244:
	leaq	.LC74(%rip), %rax
	ret
	.cfi_endproc
.LFE66:
	.size	get_error_message, .-get_error_message
	.section	.rodata.str1.1
.LC75:
	.string	"%s:%d:%d: error: %s"
.LC76:
	.string	"%s %s:%d\n"
	.text
	.p2align 4
	.globl	error_at_code
	.type	error_at_code, @function
error_at_code:
.LFB57:
	.cfi_startproc
	endbr64
	movl	g_verbose_errors(%rip), %r9d
	movq	stderr(%rip), %r10
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	movq	%rdi, %r12
	movl	%edx, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movl	40(%r12), %r8d
	movq	%rcx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	48(%r12), %rcx
	movq	%rsi, %rbx
	testl	%r9d, %r9d
	je	.L262
	call	get_error_message
	movl	44(%r12), %r9d
	movl	$2, %esi
	movq	%r10, %rdi
	pushq	%rdx
	.cfi_def_cfa_offset 56
	leaq	.LC75(%rip), %rdx
	pushq	%rax
	.cfi_def_cfa_offset 64
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	popq	%rcx
	.cfi_def_cfa_offset 56
	popq	%rsi
	.cfi_def_cfa_offset 48
	testq	%rbp, %rbp
	je	.L263
	cmpb	$0, 0(%rbp)
	jne	.L298
.L263:
	leaq	.LC35(%rip), %r13
	movq	stderr(%rip), %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r13, %rdx
	call	__fprintf_chk@PLT
.L264:
	movq	%rbx, %rdi
	call	strlen@PLT
	leaq	1(%rbx), %rdx
	movl	$1, %ecx
	addq	%rdx, %rax
	jmp	.L265
	.p2align 4,,10
	.p2align 3
.L267:
	cmpl	%ecx, 40(%r12)
	jle	.L272
	cmpb	$10, -1(%rdx)
	jne	.L266
	addl	$1, %ecx
	movq	%rdx, %rbx
.L266:
	addq	$1, %rdx
.L265:
	cmpq	%rdx, %rax
	jne	.L267
.L272:
	movzbl	(%rbx), %eax
	movq	stderr(%rip), %rdi
	testb	%al, %al
	je	.L270
	movq	%rbx, %rbp
	cmpb	$10, %al
	je	.L270
	.p2align 4,,10
	.p2align 3
.L268:
	movzbl	1(%rbp), %eax
	addq	$1, %rbp
	testb	%al, %al
	je	.L281
	cmpb	$10, %al
	jne	.L268
.L281:
	leaq	.LC39(%rip), %r14
	xorl	%eax, %eax
	movl	$2, %esi
	movq	%r14, %rdx
	call	__fprintf_chk@PLT
	cmpq	%rbp, %rbx
	jnb	.L275
	.p2align 4,,10
	.p2align 3
.L274:
	movsbl	(%rbx), %edi
	movq	stderr(%rip), %rsi
	addq	$1, %rbx
	call	fputc@PLT
	cmpq	%rbp, %rbx
	jne	.L274
.L275:
	movq	%r13, %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$1, %ebx
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	xorl	%eax, %eax
	movq	%r14, %rdx
	movl	$2, %esi
	movq	stderr(%rip), %rdi
	call	__fprintf_chk@PLT
	cmpl	$1, 44(%r12)
	jle	.L278
	.p2align 4,,10
	.p2align 3
.L277:
	movq	stderr(%rip), %rsi
	movl	$32, %edi
	addl	$1, %ebx
	call	fputc@PLT
	cmpl	%ebx, 44(%r12)
	jg	.L277
.L278:
	movq	stderr(%rip), %rdi
	leaq	.LC40(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movl	$1, %edi
	call	exit@PLT
.L262:
	call	get_error_code
	movl	%r8d, %r9d
	movq	%r10, %rdi
	movq	%rcx, %r8
	leaq	.LC76(%rip), %rdx
	movq	%rax, %rcx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__fprintf_chk@PLT
	leaq	.LC35(%rip), %r13
	jmp	.L264
.L298:
	movq	stderr(%rip), %rdi
	movq	%rbp, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC6(%rip), %rdx
	call	__fprintf_chk@PLT
	jmp	.L263
.L270:
	leaq	.LC39(%rip), %r14
	movl	$2, %esi
	xorl	%eax, %eax
	movq	%r14, %rdx
	call	__fprintf_chk@PLT
	jmp	.L275
	.cfi_endproc
.LFE57:
	.size	error_at_code, .-error_at_code
	.p2align 4
	.globl	error_at_location
	.type	error_at_location, @function
error_at_location:
.LFB58:
	.cfi_startproc
	endbr64
	movl	g_verbose_errors(%rip), %r9d
	movq	%rdi, %r10
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%ecx, %edi
	movq	stderr(%rip), %r11
	testl	%r9d, %r9d
	je	.L300
	movl	%edx, %r9d
	movq	%r10, %rcx
	movq	%r8, %rbx
	movl	%esi, %r8d
	call	get_error_message
	movl	$2, %esi
	movq	%r11, %rdi
	pushq	%rdx
	.cfi_def_cfa_offset 24
	leaq	.LC75(%rip), %rdx
	pushq	%rax
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	popq	%rcx
	.cfi_def_cfa_offset 24
	popq	%rsi
	.cfi_def_cfa_offset 16
	testq	%rbx, %rbx
	je	.L301
	cmpb	$0, (%rbx)
	jne	.L307
.L301:
	movq	stderr(%rip), %rdi
	leaq	.LC35(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
.L302:
	movl	$1, %edi
	call	exit@PLT
.L300:
	call	get_error_code
	movl	%esi, %r9d
	movq	%r10, %r8
	movl	$2, %esi
	movq	%rax, %rcx
	leaq	.LC76(%rip), %rdx
	movq	%r11, %rdi
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	jmp	.L302
.L307:
	movq	stderr(%rip), %rdi
	movq	%rbx, %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC6(%rip), %rdx
	call	__fprintf_chk@PLT
	jmp	.L301
	.cfi_endproc
.LFE58:
	.size	error_at_location, .-error_at_location
	.section	.rodata.str1.1
.LC77:
	.string	"char"
	.text
	.p2align 4
	.globl	b_library_function
	.type	b_library_function, @function
b_library_function:
.LFB67:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC77(%rip), %rsi
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	leaq	8+names.0(%rip), %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	jmp	.L310
	.p2align 4,,10
	.p2align 3
.L315:
	movq	(%rbx), %rsi
	addq	$8, %rbx
	testq	%rsi, %rsi
	je	.L314
.L310:
	movq	%rbp, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L315
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	$1, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L314:
	.cfi_restore_state
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE67:
	.size	b_library_function, .-b_library_function
	.section	.rodata.str1.1
.LC78:
	.string	"lchar"
.LC79:
	.string	"getchar"
.LC80:
	.string	"getchr"
.LC81:
	.string	"putchr"
.LC82:
	.string	"getstr"
.LC83:
	.string	"putstr"
.LC84:
	.string	"flush"
.LC85:
	.string	"reread"
.LC86:
	.string	"printf"
.LC87:
	.string	"printn"
.LC88:
	.string	"putnum"
.LC89:
	.string	"print"
.LC90:
	.string	"putchar"
.LC91:
	.string	"exit"
.LC92:
	.string	"abort"
.LC93:
	.string	"free"
.LC94:
	.string	"alloc"
.LC95:
	.string	"open"
.LC96:
	.string	"close"
.LC97:
	.string	"read"
.LC98:
	.string	"write"
.LC99:
	.string	"creat"
.LC100:
	.string	"seek"
.LC101:
	.string	"openr"
.LC102:
	.string	"openw"
.LC103:
	.string	"fork"
.LC104:
	.string	"wait"
.LC105:
	.string	"execl"
.LC106:
	.string	"execv"
.LC107:
	.string	"chdir"
.LC108:
	.string	"chmod"
.LC109:
	.string	"chown"
.LC110:
	.string	"link"
.LC111:
	.string	"unlink"
.LC112:
	.string	"stat"
.LC113:
	.string	"fstat"
.LC114:
	.string	"time"
.LC115:
	.string	"ctime"
.LC116:
	.string	"getuid"
.LC117:
	.string	"setuid"
.LC118:
	.string	"makdir"
.LC119:
	.string	"mkdir"
.LC120:
	.string	"intr"
.LC121:
	.string	"gtty"
.LC122:
	.string	"stty"
.LC123:
	.string	"system"
.LC124:
	.string	"usleep"
.LC125:
	.string	"callf"
.LC126:
	.string	"argc"
.LC127:
	.string	"argv"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	names.0, @object
	.size	names.0, 416
names.0:
	.quad	.LC77
	.quad	.LC78
	.quad	.LC79
	.quad	.LC80
	.quad	.LC81
	.quad	.LC82
	.quad	.LC83
	.quad	.LC84
	.quad	.LC85
	.quad	.LC86
	.quad	.LC87
	.quad	.LC88
	.quad	.LC89
	.quad	.LC90
	.quad	.LC91
	.quad	.LC92
	.quad	.LC93
	.quad	.LC94
	.quad	.LC95
	.quad	.LC96
	.quad	.LC97
	.quad	.LC98
	.quad	.LC99
	.quad	.LC100
	.quad	.LC101
	.quad	.LC102
	.quad	.LC103
	.quad	.LC104
	.quad	.LC105
	.quad	.LC106
	.quad	.LC107
	.quad	.LC108
	.quad	.LC109
	.quad	.LC110
	.quad	.LC111
	.quad	.LC112
	.quad	.LC113
	.quad	.LC114
	.quad	.LC115
	.quad	.LC116
	.quad	.LC117
	.quad	.LC118
	.quad	.LC119
	.quad	.LC120
	.quad	.LC121
	.quad	.LC122
	.quad	.LC123
	.quad	.LC124
	.quad	.LC125
	.quad	.LC126
	.quad	.LC127
	.quad	0
	.globl	g_pedantic
	.bss
	.align 4
	.type	g_pedantic, @object
	.size	g_pedantic, 4
g_pedantic:
	.zero	4
	.globl	g_extensions
	.data
	.align 4
	.type	g_extensions, @object
	.size	g_extensions, 4
g_extensions:
	.long	65535
	.globl	g_strict
	.bss
	.align 4
	.type	g_strict, @object
	.size	g_strict, 4
g_strict:
	.zero	4
	.globl	g_use_curses
	.align 4
	.type	g_use_curses, @object
	.size	g_use_curses, 4
g_use_curses:
	.zero	4
	.globl	g_verbose_errors
	.align 4
	.type	g_verbose_errors, @object
	.size	g_verbose_errors, 4
g_verbose_errors:
	.zero	4
	.globl	g_no_line
	.align 4
	.type	g_no_line, @object
	.size	g_no_line, 4
g_no_line:
	.zero	4
	.globl	g_known_variables
	.align 16
	.type	g_known_variables, @object
	.size	g_known_variables, 24
g_known_variables:
	.zero	24
	.globl	g_known_functions
	.align 16
	.type	g_known_functions, @object
	.size	g_known_functions, 24
g_known_functions:
	.zero	24
	.globl	g_parsing_files
	.align 16
	.type	g_parsing_files, @object
	.size	g_parsing_files, 24
g_parsing_files:
	.zero	24
	.globl	g_included_files
	.align 16
	.type	g_included_files, @object
	.size	g_included_files, 24
g_included_files:
	.zero	24
	.globl	g_include_paths
	.align 16
	.type	g_include_paths, @object
	.size	g_include_paths, 24
g_include_paths:
	.zero	24
	.globl	g_compilation_arena
	.align 8
	.type	g_compilation_arena, @object
	.size	g_compilation_arena, 8
g_compilation_arena:
	.zero	8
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
