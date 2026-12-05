.data
.align 3 #align input array to 8 bytes
inputs:
    .word 0xffffffff, 0, 1, 0, 0, 1 #elements are in low/high pairs
    .word 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8, 0
    .word 9, 0, 10, 0, 11, 0, 12, 0, 13, 0, 14, 0

.text
.globl main
main:
    la   a0, inputs #put the array address in a0
    jal  ra, sum16 #call sum function

    mv   t0, a0 #save returned low word
    mv   t1, a1 #save returned high word

    mv   a0, t1 #put high word in a0 to print
    li   a7, 34 #print high word in hex
    ecall
    li   a0, 32 #space in ascii
    li   a7, 11 #print space
    ecall
    mv   a0, t0
    li   a7, 34 #print low word in hex
    ecall
    li   a0, 10 #newline in ascii
    li   a7, 11 #print newline
    ecall

    li   a7, 10 #exit
    ecall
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
