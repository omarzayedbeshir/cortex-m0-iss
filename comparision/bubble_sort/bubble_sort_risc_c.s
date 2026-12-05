.data
int_array: .space 100        # up to 25 int nums
Count:     .asciz "Enter Count N: "
Value:     .asciz "Enter a value: "
Sorted:    .asciz "Sorted Array: "
space:     .asciz " "
newLine:   .asciz "\n"

.text
.globl main

main:
    # Enter Count N:
    la a0, Count
    call print_string
    call read_int

    add s0, a0, zero         # s0 = N
    la s1, int_array         # s1 = base address of array

    # Read N integers into int_array
    add a0, s0, zero         # a0 = N
    add a1, s1, zero         # a1 = base address
    call read_N_integers

    # Sort array using Bubble Sort (-O2 C version)
    add a0, s0, zero         # a0 = N
    add a1, s1, zero         # a1 = base address
    call bubble_sort

    # Print sorted array
    la a0, Sorted
    call print_string

    add a0, s0, zero         # a0 = N
    add a1, s1, zero         # a1 = base address
    call print_array

    # Terminate Program
    li a7, 10
    ecall

# --- Compiled -O2 C Function ---
bubble_sort:
        addi    a5, a0, -1
        blez    a5, .L1
        slli    a5, a5, 2
        add     a2, a1, a5
.L3:
        mv      a5, a1
.L5:
        lw      a4, 0(a5)
        lw      a3, 4(a5)
        bge     a3, a4, .L4
        sw      a3, 0(a5)
        sw      a4, 4(a5)
.L4:
        addi    a5, a5, 4
        bne     a5, a2, .L5
        addi    a2, a2, -4
        bne     a1, a2, .L3
.L1:
        ret

read_N_integers:
        # a0 = count N, a1 = base address
        addi sp, sp, -12
        sw ra, 0(sp)
        sw s0, 4(sp)             # N
        sw s1, 8(sp)             # end address

        add s0, a0, zero         # s0 = N
        ble s0, zero, exit1      # make sure N > 0

        slli t0, s0, 2           # N * 4
        add s1, a1, t0           # base + N * 4

    loop1:
        bge a1, s1, exit1        # check if current address reached end

        la a0, Value
        call print_string
        call read_int

        sw a0, 0(a1)             # store read int at address a1
        addi a1, a1, 4           # move to next address
        j loop1

    exit1:
        add a0, s0, zero         # return N in a0
        lw ra, 0(sp)
        lw s0, 4(sp)
        lw s1, 8(sp)
        addi sp, sp, 12
        ret

print_array:
    # a0 = count N, a1 = base address
    addi sp, sp, -8
    sw ra, 0(sp)
    sw s0, 4(sp)             # end address

    ble a0, zero, exit2      # make sure N > 0

    slli t0, a0, 2           # N * 4
    add s0, a1, t0           # base + N * 4

loop3:
    bge a1, s0, exit2        # check if current address reached end

    lw a0, 0(a1)             # print element
    li a7, 1
    ecall

    la a0, space
    call print_string

    addi a1, a1, 4           # move to next address
    j loop3

exit2:
    la a0, newLine
    call print_string
    lw ra, 0(sp)
    lw s0, 4(sp)
    addi sp, sp, 8
    ret

print_string:
    li a7, 4
    ecall
    jalr x0, ra, 0

read_int:
    li a7, 5
    ecall
    jalr x0, ra, 0