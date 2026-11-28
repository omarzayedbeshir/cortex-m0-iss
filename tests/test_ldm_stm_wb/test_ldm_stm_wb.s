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
_start: ldr     r0, =0x20001000   @ RAM base address
        movs    r1, #0x11
        movs    r2, #0x22
        movs    r3, #0x33

        @ STM always writes back: r0 must become 0x2000100C 
        stm     r0!, {r1, r2, r3}
        ldr     r4, =0x2000100C
        cmp     r0, r4   
        bne     fail    @ failed, means r0 was not written back. 

        
        ldr     r0, =0x20001000
        ldr     r5, =0x2000FFFF
        str     r5, [r0, #0]

        @ LDM with base register (r0) in the register list
        @    r0 MUST get 0x2000FFFF from memory, NOT write-back (0x20001008)
        ldm     r0, {r0, r1}
        cmp     r0, r5
        bne     fail
        cmp     r1, #0x22
        bne     fail

pass:   ldr     r0, =msg_pass
        svc     #0x11             @ PUTS
        movs    r0, #0
        svc     #0x00             @ EXIT

fail:   ldr     r0, =msg_fail
        svc     #0x11             @ PUTS
        movs    r0, #1
        svc     #0x00             @ EXIT

        .section .rodata
msg_pass:
        .asciz  "PASS\n"
msg_fail:
        .asciz  "FAIL\n"@ main(void) is not used: this image enters at _start.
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
_start: ldr     r0, =0x20001000   @ RAM base address
        movs    r1, #0x11
        movs    r2, #0x22
        movs    r3, #0x33

        @ STM always writes back: r0 must become 0x2000100C 
        stm     r0!, {r1, r2, r3}
        ldr     r4, =0x2000100C
        cmp     r0, r4   
        bne     fail    @ failed, means r0 was not written back. 

        
        ldr     r0, =0x20001000
        ldr     r5, =0x2000FFFF
        str     r5, [r0, #0]

        @ LDM with base register (r0) in the register list
        @    r0 MUST get 0x2000FFFF from memory, NOT write-back (0x20001008)
        ldm     r0, {r0, r1}
        cmp     r0, r5
        bne     fail
        cmp     r1, #0x22
        bne     fail

pass:   ldr     r0, =msg_pass
        svc     #0x11             @ PUTS
        movs    r0, #0
        svc     #0x00             @ EXIT

fail:   ldr     r0, =msg_fail
        svc     #0x11             @ PUTS
        movs    r0, #1
        svc     #0x00             @ EXIT

        .section .rodata
msg_pass:
        .asciz  "PASS\n"
msg_fail:
        .asciz  "FAIL\n"