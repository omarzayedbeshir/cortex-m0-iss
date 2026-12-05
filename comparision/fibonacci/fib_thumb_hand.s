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

        SUB SP, SP, #16 
        MOV R2, LR
        STR R2, [SP, #0]  
        STR R0, [SP, #4] 
        SUBS R0, #1      
        BL fib   

        STR R0, [SP, #8]
        LDR R0, [SP, #4]

        SUBS R0, #2 
        BL fib 
       
        LDR R3, [SP, #8]
        ADDS R0, R0, R3

        LDR R3, [SP, #0]
        MOV LR, R3
        ADD SP, SP, #16

        fib_done:
            BX LR



