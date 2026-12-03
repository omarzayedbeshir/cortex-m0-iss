    .syntax unified
    .cpu cortex-m0
    .thumb
    .section .vectors, "a"
    .word 0x20040000
    .word _start
    .text
    .global _start
    .thumb_func
_start:
    svc #0x31
    mov r4, r0
    movs r0, #1
    ldr r1, =message
    movs r2, #4
    svc #0x23             @ WRITE transfers four bytes but costs one cycle.
    svc #0x31             @ Six instructions plus the literal load's data access.
    subs r0, r0, r4
    svc #0x12
    movs r0, #10
    svc #0x10
    movs r0, #0
    svc #0x00
    .ltorg
    .section .rodata
message:
    .ascii "abc\n"
