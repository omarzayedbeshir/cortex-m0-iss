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
      LDR R0, =prompt	@get address of msg in R0
	  SVC #0x11
      @ Read num
      SVC  #0x15
      MOV R1, R0
      @check for negative num
	   CMP R1, #0
	   BLT exit
      MOV R4, R0
      SVC #0x31 	@read initial cycles
      MOV R5, R0 	@INTIAL SYCLE COUNT
      MOV R0, R4
      @call Fib function
      BL fib
      MOV R4, R0
      SVC #0x31 
      MOV R7, R0
      SUBS R7, R7, R5

      @print result
      LDR R0, =result
	  SVC #0x11 
      MOV R0, R4
	  SVC #0x12 

	@print cycles difference
	LDR R0,=cycles_msg
	SVC #0x11
	MOV R0, R7
	SVC #0x12  

     exit:						
        MOVS R0, #0                 @ Return 0 
        SVC  #0x00

      fib: 
        MOVS R1, #2
        CMP R0, R1
        BLT fib_done

        SUB SP, SP, #16 
        MOV R2, LR
        STR R2, [SP, #0]  @store ra
        STR R0, [SP, #4]  @store r0
        SUBS R0, #1       @r0-1
        BL fib            @call fib

        STR R0, [SP, #8]  @store rsult of fib(n-1)
        LDR R0, [SP, #4]  @load actuall n value in r0

        SUBS R0, #2 
        BL fib 
       
        LDR R3, [SP, #8] @load fib(n-1) result
        ADDS R0, R0, R3   @sum fib(n-1)+ fib(n-2)

        LDR R3, [SP, #0] @laod return 
        MOV LR, R3
        ADD SP, SP, #16

        fib_done:
            BX LR



    .section .rodata
prompt: .asciz "Enter  a postive number: \n"
result: .asciz "Fibonacci: "
cycles_msg: .asciz "\nCycles: "
