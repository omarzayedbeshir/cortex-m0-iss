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
    ldr r0, =0x2003ffff  @ Last mapped byte of RAM.
    movs r2, #0xab
    strb r2, [r0]
    movs r1, #1
    svc #0x41             @ A one-byte dump fits exactly.
    movs r1, #2
    svc #0x41             @ The whole second dump must fault before printing.
    movs r0, #0
    svc #0x00
    .ltorg
