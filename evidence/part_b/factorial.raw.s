	.text
	.file	"factorial.raw.ll"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp 					# reserve space for the variables in stack
	.cfi_def_cfa_offset 32
	movl	$6, 20(%rsp)				# save the variables in the registry
	movl	$1, 16(%rsp)
	movl	$2, 12(%rsp)
	cmpl	$2, 20(%rsp)
	jl	.LBB0_5							# jump if less
# %bb.1:                                # %if.then.1
	jmp	.LBB0_2
.LBB0_2:                                # %do.body.2
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %eax
	imull	12(%rsp), %eax
	movl	%eax, 16(%rsp)
	movl	12(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 12(%rsp)
# %bb.3:                                # %do.cond.2
                                        #   in Loop: Header=BB0_2 Depth=1
	movl	12(%rsp), %eax
	cmpl	20(%rsp), %eax
	jle	.LBB0_2
# %bb.4:                                # %do.end.2
	jmp	.LBB0_6
.LBB0_5:                                # %if.else.1
	jmp	.LBB0_6
.LBB0_6:                                # %if.end.1
	movl	16(%rsp), %esi
	leaq	.L.fmt.int(%rip), %rdi
	movb	$0, %al
	callq	printf@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	.L.fmt.int,@object              # @.fmt.int
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.fmt.int:
	.asciz	"%d\n"
	.size	.L.fmt.int, 4

	.type	.L.fmt.str,@object              # @.fmt.str
.L.fmt.str:
	.asciz	"%s\n"
	.size	.L.fmt.str, 4

	.section	".note.GNU-stack","",@progbits
