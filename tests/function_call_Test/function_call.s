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
_start:

    @ Case 1: Basic BL and BX
case_1:
    movs    r3, #1              @ Set failure exit = 1
    movs    r0, #5
    bl      fn_add5             @ r0 = 5 + 5 = 10; LR = return_addr | 1
    cmp     r0, #10
    bne     fail_a

    @ Case 2: check LR after BL -> LR = (PC_current + 4) | 1
    
case_2:
    movs    r3, #2              @ Set failure exit = 2
c2_bl_site:
    bl      fn_check_lr
c2_ret_site:
    cmp     r0, #1              
    bne     fail_a

    @ Case 3: Nested function  
    @ 
case_3:
    movs    r3, #3              @ Set failure exit = 3
    mov     r4, sp              
    movs    r0, #10
    bl      fn_nested_a         @check rutn = 31  
    cmp     r0, #31
    bne     fail_a
    mov     r1, sp
    cmp     r1, r4              
    bne     fail_a

    @ Case 4: BLX through a function  
case_4:
    movs    r3, #4              @ Set failure exit = 4
    ldr     r4, =fn_blx_target  

    @ check bit 0 of function pointer is 1
    movs    r1, #1
    tst     r4, r1
    beq     fail_a

    @ put N=1, Z=0, C=0, V=1 before BLX
    ldr     r0, =0x7FFFFFFF
    movs    r1, #1
    adds    r0, r0, r1          @ N=1, Z=0, C=0, V=1

c4_blx_site:
    blx     r4                  
c4_ret_site:
    @ Verify NZCV remained unchanged across BLX
    bpl     fail_a              @ N must remain 1
    beq     fail_a              @ Z must remain 0
    bcs     fail_a              @ C must remain 0
    bvc     fail_a              @ V must remain 1

    @ check LR 
    cmp     r0, #1
    bne     fail_a

    b       case_5
fail_a:
    b       fail
    .ltorg

    @ Case 5: BLX using LR as target
case_5:
    movs    r3, #5              @ Set failure exit = 5
    ldr     r1, =fn_blx_lr_target
    mov     lr, r1              
c5_blx_site:
    blx     lr                 
c5_ret_site:
    cmp     r0, #1              @  returns 1 if new LR == c5_blx_site + 2 | 1
    bne     fail_b

 @ Case 6: BX without modifying LR with keeping LR, NZCV, clears bit 0
case_6:
    movs    r3, #6              @ Set failure exit = 6
    ldr     r4, =0x12345679
    mov     lr, r4

    ldr     r2, =c6_target
    movs    r1, #1
    orrs    r2, r2, r1          @ check bit 0 = 1 

    @ put expected NZCV flags N=1, Z=0, C=0, V=1
    ldr     r0, =0x7FFFFFFF
    adds    r0, r0, r1          @ N=1, Z=0, C=0, V=1

    bx      r2
    b       fail_b              @ shall be skiped

    .align  1
c6_target:
    bpl     fail_b              @ N must remain 1
    beq     fail_b              @ Z must remain 0
    bcs     fail_b              @ C must remain 0
    bvc     fail_b              @ V must remain 1
    mov     r1, lr
    cmp     r1, r4              @ LR should remain 0x12345679
    bne     fail_b
    @ Case 7: MOV to PC 
    
case_7:
    movs    r3, #7              @ Set failure exit = 7
    ldr     r4, =0xABCDEF01    
    mov     lr, r4

    @ set N=0, Z=1, C=1, V=0
    movs    r0, #5
    cmp     r0, #5              @ N=0, Z=1, C=1, V=0

    ldr     r2, =c7_target      @ Thumb label with bit 0 = 1
    mov     pc, r2              
    b       fail_b             

    .align  1
c7_target:
    bmi     fail_b              @ N must remain 0
    bne     fail_b              @ Z must remain 1
    bcc     fail_b              @ C must remain 1
    bvs     fail_b              @ V must remain 0
    mov     r1, lr
    cmp     r1, r4              @ LR  remain 0xABCDEF01
    bne     fail_b
@ Case 8: ADD to PC
case_8:
    
    movs    r3, #8             

   
    ldr     r4, =0x55AA55AB
    mov     lr, r4

    
    ldr     r1, =c8_target
    ldr     r2, =c8_add_site
    adds    r2, r2, #4          
    subs    r1, r1, r2        

   
    movs    r2, #1
    orrs    r1, r1, r2         
   
    ldr     r0, =0x7FFFFFFF
    adds    r0, r0, r2         

  
c8_add_site:
    add     pc, r1
    b       fail_b
    b       fail_b

   
    .align  1
c8_target:
    bpl     fail_b              @ N must remain 1
    beq     fail_b              @ Z must remain 0
    bcs     fail_b              @ C must remain 0
    bvc     fail_b              @ V must remain 1
    mov     r0, lr
    cmp     r0, r4              @ LR must remain 0x55AA55AB
    bne     fail_b
    b       pass
fail_b:
    b       fail
    .ltorg

    
    @ Helper Functions

    @ Case 1 helper: adds 5 to R0 and returns via BX LR
    .thumb_func
fn_add5:
    adds    r0, r0, #5
    bx      lr

    @ Case 2 helper, check LR == c2_bl_site + 4 | 1
    .thumb_func
fn_check_lr:
    ldr     r1, =c2_bl_site
    adds    r1, r1, #5       
    mov     r2, lr
    cmp     r2, r1
    bne     fn_check_lr_bad
    movs    r0, #1
    bx      lr
fn_check_lr_bad:
    movs    r0, #0
    bx      lr

    @ Case 3 helper a
    .thumb_func
fn_nested_a:
    push    {lr}
    adds    r0, r0, #5          @ 10 + 5 = 15
    bl      fn_nested_b         @ 15 * 2 = 30
    adds    r0, r0, #1          @ 30 + 1 = 31
    pop     {pc}

    @ Case 3 helper b
    .thumb_func
fn_nested_b:
    lsls    r0, r0, #1          @ r0 = r0 * 2
    bx      lr

    @ Case 4 helper
    .thumb_func
fn_blx_target:
    ldr     r1, =c4_blx_site
    adds    r1, r1, #3         
    mov     r2, lr
    cmp     r2, r1             
    bne     fn_blx_bad
    @ get  N=1, Z=0, C=0, V=1
    ldr     r0, =0x7FFFFFFF
    movs    r1, #1
    adds    r0, r0, r1
    movs    r0, #1              
    ldr     r1, =0x7FFFFFFF
    movs    r2, #1
    adds    r1, r1, r2          
    bx      lr
fn_blx_bad:
    movs    r0, #0
    bx      lr

    @ Case 5 helper
    .thumb_func
fn_blx_lr_target:
    ldr     r1, =c5_blx_site
    adds    r1, r1, #3         
    mov     r2, lr
    cmp     r2, r1
    bne     fn_blx_lr_bad
    movs    r0, #1
    bx      lr
fn_blx_lr_bad:
    movs    r0, #0
    bx      lr

    .ltorg

    @ All test cases passed 
pass:
    ldr     r0, =pass_msg
    svc     #0x11               @ print
    movs    r0, #0              @ Exit status = 0
    svc     #0x00

fail:
    ldr     r0, =fail_msg
    svc     #0x11               @ print
    movs    r0, r3              @ Exit status = failing case number
    svc     #0x00

        .ltorg                 

        .section .rodata
pass_msg: .asciz "PASS\n"
fail_msg: .asciz "FAIL\n"