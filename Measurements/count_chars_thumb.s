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
        svc     #0x30             @ r0 = start instructions retired
        mov     r10, r0
        svc     #0x31             @ r0 = start cycles
        mov     r8, r0            @ save start cycles in r8

        ldr     r0, =test_str     
        bl      Count_Chars 
        mov     r9, r0            @ save function value
        
        svc     #0x31             @ r0 = end cycles
        mov     r1, r8            
        subs    r0, r0, r1        @ r0 = cycles = end  - start 
        svc     #0x12             @ print 

        svc     #0x30             @ r0 = end instructions retired
        mov     r1, r10
        subs    r0, r0, r1        @ r0 = raw instructions (end - start)
        svc     #0x12             @ print raw instructions

        movs    r0, #0            
        svc     #0x00


        .thumb_func
Count_Chars:
        push    {r4}              @ 
        movs    r4, #0            @ length = 0
loop1:  ldrb    r1, [r0]          @ current char from string
        cmp     r1, #0            @  exit (end of string)
        beq     loop2
        cmp     r1, #10           @ exlude enter hit
        beq     loop2
        adds    r4, r4, #1        @ length++
        adds    r0, r0, #1        @ move to next char
        b       loop1
loop2:      movs    r0, r4            
        pop     {r4}              
        bx      lr               

        

 .section .rodata
test_str: .asciz "Hello World\n"