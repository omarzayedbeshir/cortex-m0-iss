        .syntax unified
        .cpu    cortex-m0
        .thumb

        .text
        .thumb_func
        .global fib

      fib: 
        MOVS R1, #2
        CMP R0, R1
        BLT fib_done

        PUSH    {R4, R5, R6, LR}    @save registers
        MOVS    R4, R0
        SUBS    R0, R4, #1      @n-1      
        BL fib   
        MOVS    R5, R0          @save fib(n-1) in R5
        SUBS    R0, R4, #2      @n-2
        BL fib 
        
        ADDS    R0, R0, R5      @ fib(n - 2) + fib(n - 1)
        POP     {R4, R5, R6, PC}

        fib_done:
            BX LR



