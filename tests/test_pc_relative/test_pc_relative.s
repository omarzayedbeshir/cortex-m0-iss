.syntax unified
        .cpu    cortex-m0
        .thumb

        .section .vectors, "a"
        .word   0x20040000        @ initial sp: top of RAM
        .word   _start            @ reset vector

        .text
        .thumb_func
        .global _start
_start: ldr     r0, =0xFFFFFF00   @ Instruction 1: pc % 4 == 0
        ldr     r2, =0x00FFFFFF   @ Instruction 2: pc % 4 == 2 -> tests Align(pc + 4, 4)

        movs    r1, #0xFF
        mvns    r1, r1            @ r1 = 0xFFFFFF00
        cmp     r0, r1
        bne     fail

        lsrs    r1, r1, #8        @ r1 = 0x00FFFFFF
        cmp     r2, r1
        bne     fail

pass:   ldr     r0, =msg_pass
        svc     #0x11             
        movs    r0, #0
        svc     #0x00             

fail:   ldr     r0, =msg_fail
        svc     #0x11            
        movs    r0, #1
        svc     #0x00             

        .section .rodata
msg_pass:
        .asciz  "PASS\n"
msg_fail:
        .asciz  "FAIL\n"