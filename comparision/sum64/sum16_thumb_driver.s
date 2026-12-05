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
    ldr  r4, =inputs @save array address
    svc  #0x31 @read starting cycles
    mov  r5, r0 @save low word of starting cycles
    mov  r0, r4 @put the array address in r0
    bl   sum16 @call sum function

    mov  r6, r0 @save returned low word
    mov  r7, r1 @save returned high word
    svc  #0x31 @read ending cycles
    subs r5, r0, r5 @subtract starting cycles from ending cycles

    mov  r0, r7 @inserting high word in r0 to print
    svc  #0x13 @print high word in hex
    movs r0, #32 @using ascii instead of storing data
    svc  #0x10 @printing space
    mov  r0, r6
    svc  #0x13 @print low word in hex
    movs r0, #10 @newline in ascii
    svc  #0x10 @print newline

    mov  r0, r5 @put raw cycles in r0
    svc  #0x12 @print raw cycles in decimal
    movs r0, #10 @newline in ascii
    svc  #0x10 @print newline

    movs r0, #0
    svc  #0x00 @ EXIT with status 0

.section .rodata
.balign 8 @aligning like rars
inputs:
    .quad 0xffffffff, 1, 0x100000000
    .quad 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14
