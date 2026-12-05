.syntax unified
.cpu cortex-m0
.thumb
.text

.global sum16
.type sum16, %function
.thumb_func
sum16:
    push {r4, r5} @saving to stack callee saved

    @ r0 = input pointer
    movs r1, #0 @high
    movs r2, #0 @low
    movs r3, #16 @no of elements

sum_loop:
    ldr  r4, [r0, #0] @get low of element
    ldr  r5, [r0, #4] @get high of element

    adds r2, r2, r4 @add low, set carry
    adcs r1, r5 @high ans + r5 + carry

    adds r0, #8 @add 8 to pointer to move to next element
    subs r3, #1 @decrease no of elements left
    bne  sum_loop @checks if zero flag == 0 to repeat if elements remain

    mov  r0, r2 @set r0 to low of ans
    pop  {r4, r5} @get og stored values from stack
    bx   lr @ return

.size sum16, .-sum16 @storing func size in bytes in obj file
