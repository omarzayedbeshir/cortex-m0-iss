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

    # Sort array using Bubble Sort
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

# --- Measured Function (isolate this block for Section 9 metrics) ---
bubble_sort:
        # a0 = N, a1 = base address
        addi sp, sp, -12
        sw s0, 0(sp)
        sw s1, 4(sp)
        sw s2, 8(sp)

        addi s0, a0, -1          # s0 = N - 1

    outer:
        ble s0, zero, exit_outer
        add s1, zero, zero       # j = 0
        add s2, a1, zero         # s2 = current element address

    inner:
        bge s1, s0, exit_inner

        lw t0, 0(s2)             # arr[j]
        lw t1, 4(s2)             # arr[j+1]

        ble t0, t1, no_swap

        sw t1, 0(s2)             # swap arr[j] and arr[j+1]
        sw t0, 4(s2)

    no_swap:
        addi s2, s2, 4           # move to next element address
        addi s1, s1, 1           # j++
        j inner

    exit_inner:
        addi s0, s0, -1
        j outer

    exit_outer:
        lw s0, 0(sp)
        lw s1, 4(sp)
        lw s2, 8(sp)
        addi sp, sp, 12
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