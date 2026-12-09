        .syntax unified
        .cpu cortex-m0
        .thumb

        .section .vectors, "a"
        .word   0x20040000
        .word   _start

        .text
        .global _start
        .thumb_func
_start:
        svc     #0x15 @ GETINT
        bl      popcount32
        svc     #0x12 @ PUTINT
        movs    r0, #10
        svc     #0x10 @ PUTCHAR
        movs    r0, #0
        svc     #0x00 @ EXIT

        @ I used the bit-counting trick below to optimise this implementation.
        @ https://graphics.stanford.edu/~seander/bithacks.html#CountBitsSetKernighan
        .global popcount32
        .type   popcount32, %function
        .thumb_func
popcount32:
        movs    r1, #0 @ count
        cmp     r0, #0
        beq     done @ r0 already holds the result
count:
        subs    r2, r0, #1
        adds    r1, #1
        ands    r0, r2 @ clear the lowest set bit and set Z
        bne     count
        movs    r0, r1
done:
        bx      lr
        .size   popcount32, .-popcount32
