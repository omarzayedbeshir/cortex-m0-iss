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
    movs r0, #1
    svc #0x43             @ Pause before changing r0.
    movs r0, #2
    svc #0x42             @ This instruction is the first entry after the pause.
    svc #0x12             @ Print 2 to show that the paused instruction ran.
    movs r0, #0
    svc #0x00
