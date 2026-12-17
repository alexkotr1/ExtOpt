	.text
	.file	"factorial.raw.ll"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:                                # %entry
	pushq	%rax
	leaq	.L.fmt.int(%rip), %rdi
	movl	$720, %esi                      # imm = 0x2D0
	movb	$0, %al
	callq	printf@PLT
	xorl	%eax, %eax
	popq	%rcx
	retq
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.fmt.int,@object              # @.fmt.int
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.fmt.int:
	.asciz	"%d\n"
	.size	.L.fmt.int, 4

	.section	".note.GNU-stack","",@progbits
