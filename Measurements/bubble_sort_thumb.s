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
        svc     #0x30             @ r0 = start instructions retired
        mov     r10, r0           @ save start instret in r10
        svc     #0x31             @ r0 = start cycles
        mov     r8, r0            @ save start cycles in r8

        movs    r0, #20
        ldr     r1, =int_array
        bl      bubble_sort

        svc     #0x31             @ r0 = end cycles
        mov     r1, r8
        subs    r0, r0, r1        @ r0 = raw cycles (end - start)
        svc     #0x12             @ print raw cycles

        svc     #0x30             @ r0 = end instructions retired
        mov     r1, r10
        subs    r0, r0, r1        @ r0 = raw instructions (end - start)
        svc     #0x12             @ print raw instructions

        movs    r0, #0
        svc     #0x00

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
        @ r0 = N, r1 = base address
        push    {r4, r5, r6}

        subs    r4, r0, #1        @ r4 = N - 1

outer:
        cmp     r4, #0
        ble     exit_outer
        movs    r5, #0
        mov     r6, r1            @ base address in r6

inner:
        cmp     r5, r4
        bge     exit_inner
        ldr     r2, [r6, #0]
        ldr     r3, [r6, #4]

        cmp     r2, r3
        ble     no_swap

        str     r3, [r6, #0]
        str     r2, [r6, #4]

no_swap:
        adds    r6, r6, #4        @ move to next element address
        adds    r5, r5, #1        @ j++
        b       inner

exit_inner:
        subs    r4, r4, #1        @ decrement outer bound
        b       outer

exit_outer:
        pop     {r4, r5, r6}
        bx      lr

        .data
        .align  2
int_array:
        .word   42, -5, 17, 0, 99, 8, -23, 64, 11, 3
        .word   88, -1, 27, 50, 14, -12, 73, 5, 31, 19