	.file	"sum16.c"
	.option nopic
	.attribute arch, "rv32i2p1"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	2
	.globl	sum16
	.type	sum16, @function
sum16:
	mv	a5,a0
	addi	a6,a0,128
	li	a1,0
	li	a0,0
.L2:
	lw	a4,0(a5)
	lw	a2,4(a5)
	addi	a5,a5,8
	add	a4,a0,a4
	sltu	a3,a4,a0
	add	a1,a1,a2
	mv	a0,a4
	add	a1,a3,a1
	bne	a5,a6,.L2
	ret
	.size	sum16, .-sum16
	.ident	"GCC: (13.2.0-11ubuntu1+12) 13.2.0"
