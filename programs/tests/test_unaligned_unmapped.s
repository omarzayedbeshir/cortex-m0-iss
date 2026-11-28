.syntax unified
        .cpu    cortex-m0
        .thumb

        .section .vectors, "a"
        .word   0x20040000        @ initial sp: top of RAM
        .word   _start            @ reset vector

        .text
        .thumb_func
        .global _start
_start: ldr     r0, =0x30000000   @ Unmapped address
        adds    r0, r0, #2        @ unmapped and unaligned (0x30000002)
        ldr     r1, [r0, #0]      @ based on the handout, it must raise UNALIGNED 

        movs    r0, #1
        svc     #0x00             @ EXIT