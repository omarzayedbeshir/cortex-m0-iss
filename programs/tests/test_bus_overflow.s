.syntax unified
        .cpu    cortex-m0
        .thumb

        .section .vectors, "a"
        .word   0x20040000        @ initial sp: top of RAM
        .word   _start            @ reset vector

        .text
        .thumb_func
        .global _start
_start: ldr     r0, =0x2003FFFF   @ Very last byte of RAM
        movs    r1, #'A'
        strb    r1, [r0, #0]      @ Write A
        svc     #0x11             @  prints A, steps to 0x20040000 -> FAULT BUS

        movs    r0, #1
        svc     #0x00             @ EXIT