.data
test_str: .asciz "Hello World\n"

.text
.globl main
main:
    la      a0, test_str
    call    Count_Chars

    li      a7, 1           # print_int (outputs 11)
    ecall

    li      a7, 10          # exit
    ecall

# --- Unmodified Compiler Explorer -O2 Output ---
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