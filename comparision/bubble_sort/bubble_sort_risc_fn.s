.text
.globl bubble_sort

bubble_sort:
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

        sw t1, 0(s2)             # swap
        sw t0, 4(s2)

    no_swap:
        addi s2, s2, 4           # move to next address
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