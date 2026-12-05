@ main(void) is not used: entry is _start.
        .syntax unified
        .cpu    cortex-m0
        .thumb

        .section .vectors, "a"
        .word   0x20040000        @ initial sp: top of RAM
        .word   _start            @ reset vector

        .text
        .thumb_func
        .global _start
_start:
        movs    r0, #20
        ldr     r1, =int_array
        bl      bubble_sort

        ldr     r4, =int_array
        movs    r5, #20
loop:   ldr     r0, [r4]
        svc     #0x12             @ PUTINT
        adds    r4, r4, #4
        subs    r5, r5, #1
        bne     loop

        movs    r0, #0
        svc     #0x00             @ EXIT

        .thumb_func
bubble_sort:
        subs    r0, #1
        push    {r4, lr}
        cmp     r0, #0
        ble     L_done
        lsls    r0, r0, #2
        adds    r4, r1, r0
L_outer:
        movs    r3, r1
L_inner:
        ldr     r2, [r3, #0]
        ldr     r0, [r3, #4]
        cmp     r2, r0
        ble     L_noswap
        str     r0, [r3, #0]
        str     r2, [r3, #4]
L_noswap:
        adds    r3, #4
        cmp     r3, r4
        bne     L_inner
        subs    r4, #4
        cmp     r1, r4
        bne     L_outer
L_done:
        pop     {r4, pc}

        .data
        .align  2
int_array:
        .word   42, -5, 17, 0, 99, 8, -23, 64, 11, 3
        .word   88, -1, 27, 50, 14, -12, 73, 5, 31, 19