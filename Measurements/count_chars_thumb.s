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
        ldr     r0, =test_str     
        bl      Count_Chars      
        svc     #0x12             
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