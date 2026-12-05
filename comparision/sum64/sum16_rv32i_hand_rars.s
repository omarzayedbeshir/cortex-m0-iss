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
    # a0 = input pointer
    addi t0, zero, 0 #high/low initial values start at 0
    addi t1, zero, 0 #high
    addi t2, zero, 16 #no of elements

sum_loop:
    lw   t3, 0(a0) #get low of element
    lw   t4, 4(a0) #get high of element

    add  t0, t0, t3 #add low words
    sltu t5, t0, t3 #set carry if low wrapped
    add  t1, t1, t4 #add high words
    add  t1, t1, t5 #add carry to high of ans

    addi a0, a0, 8 #add 8 to pointer to move to next element
    addi t2, t2, -1 #decrease no of elements left
    bne  t2, zero, sum_loop #repeat if elements left

    addi a0, t0, 0 #set a0 to low of ans
    addi a1, t1, 0 #set a1 to high of ans
    jalr x0, ra, 0 #return

