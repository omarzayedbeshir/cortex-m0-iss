.data 
msg: .asciz "Enter a string \n"
newLine: .asciz "\n"
size: .space 100

.text 
.globl main

main: 
# Enter a string: 
la a0, msg
call print_string

# indicate size of string
la a0, size 
li a1, 100 

call read_string
la a0, size

call Count_Chars		

li a7, 1
ecall

# Terminate Program 
li a7, 10
ecall 

Count_Chars:
    lbu     a5, 0(a0)
    mv      a4, a0
    li      a3, 10
    li      a0, 0
    beqz    a5, .L11
.L2:
    beq     a5, a3, .L1
    addi    a0, a0, 1
    add     a5, a4, a0
    lbu     a5, 0(a5)
    bnez    a5, .L2
.L1:
    ret
.L11:
    ret

print_string:
li a7, 4
ecall 
jalr x0, ra, 0

read_string: 
li a7, 8
ecall 
jalr x0, ra, 0