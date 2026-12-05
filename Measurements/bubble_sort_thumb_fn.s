.syntax unified
.cpu    cortex-m0
.thumb

.text
.thumb_func
.globl bubble_sort

bubble_sort:
        @ r0 = N, r1 = base address
        
        push {r4, r5, r6}

        subs r4, r0, #1          @ r4 = N - 1
    
    outer: 
        cmp r4, #0
        ble exit_outer
        movs r5, #0
        movs r6, r1         @ base address in r6

    inner: 
        cmp r5, r4
        bge exit_inner 
        ldr r2, [r6, #0]
        ldr r3, [r6, #4]

        cmp r2, r3
        ble no_swap 

        str r3, [r6, #0]
        str r2, [r6, #4]

    no_swap: 
        adds    r6, r6, #4        @ move to next element address
        adds    r5, r5, #1        @ j++
        b       inner

    exit_inner:
            subs    r4, r4, #1        @ decrement outer bound
            b       outer

    exit_outer:
            pop     {r4, r5, r6}
            bx      lr
