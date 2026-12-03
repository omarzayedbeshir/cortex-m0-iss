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
    movs r4, #3
1:
    svc #0x32
    svc #0x13
    movs r0, #10
    svc #0x10
    subs r4, #1
    bne 1b
    movs r0, #0
    svc #0x00
