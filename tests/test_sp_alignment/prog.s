    .syntax unified
            .cpu    cortex-m0
            .thumb

            .section .vectors, "a"
            .word   0x20040000        @ initial sp
            .word   _start            @ reset vector

            .text
            .thumb_func
            .global _start
    _start: 
        @  check if SP is masked to be 0x20001000 when using the initial value of 0x20001003 
        ldr  r0, =0x20001003
        mov  sp, r0          
        mov  r1, sp
        ldr  r2, =0x20001000
        cmp  r1, r2
        bne  fail

        @   SUB SP, SP
        sub  sp, sp, #16      @ SP = 0x20001000 - 16 = 0x20000FF0
        add  sp, sp, #8       @ SP = 0x20000FF0 + 8= 0x20000FF8
        mov  r1, sp
        ldr  r2, =0x20000FF8
        cmp  r1, r2     
        bne  fail

        @  ADD Rd, SP
        movs r0, #0           
        add  r3, sp, #12      @ r3 = 0x20000FF8 + 12 = 0x20001004
        bne  fail
        ldr  r2, =0x20001004
        cmp  r3, r2  @ if 
        bne  fail

        @  ADD SP, Rm 
        movs r4, #7           
        add  sp, r4           @ 0x20000FF8 + 7 = 0x20000FFF -> masked to 0x20000FFC
        mov  r1, sp
        ldr  r2, =0x20000FFC
        cmp  r1, r2
        bne  fail

    pass:   movs    r0, #1            
        ldr     r1, =msg_pass     
        movs    r2, #5            
        svc     #0x23             @ WRITE
        movs    r0, #0
        svc     #0x00             @ EXIT

    fail:   movs    r0, #1          
        ldr     r1, =msg_fail     
        movs    r2, #5           
        svc     #0x23             @ WRITE
        movs    r0, #1
        svc     #0x00             @ EXIT


            .section .rodata
    msg_pass:
            .asciz  "PASS\n"
    msg_fail:
            .asciz  "FAIL\n"   
