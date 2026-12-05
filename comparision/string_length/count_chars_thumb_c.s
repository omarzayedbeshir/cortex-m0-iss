@ main(void) is not used: this image enters at _start.
@ CSCE 2303 assembly template. Keep the vector table; write your program after _start.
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
        ldr     r0, =test_str
        bl      Count_Chars
        svc     #0x12
        movs    r0, #0
        svc     #0x00

        .thumb_func
Count_Chars:
        ldrb    r3, [r0, #0]
        movs    r2, r0
        movs    r0, #0
        cmp     r3, #0
        bne     L_check_nl
        b       L_done
L_loop:
        adds    r0, #1
        ldrb    r3, [r2, r0]
        cmp     r3, #0
        beq     L_done
L_check_nl:
        cmp     r3, #10
        bne     L_loop
L_done:
        bx      lr

        .section .rodata
test_str: .asciz "Hello World\n"