.syntax unified
.cpu    cortex-m0
.thumb

.text
.thumb_func
.globl Count_Chars

Count_Chars:
        push    {r4}              @ 
        movs    r4, #0            @ length = 0
loop1:  ldrb    r1, [r0]          @ current char from string
        cmp     r1, #0            @  exit (end of string)
        beq     loop2
        cmp     r1, #10           @ exlude enter hit
        beq     2f
        adds    r4, r4, #1        @ length++
        adds    r0, r0, #1        @ move to next char
        b       loop1
loop2:      movs    r0, r4            
        pop     {r4}              
        bx      lr 