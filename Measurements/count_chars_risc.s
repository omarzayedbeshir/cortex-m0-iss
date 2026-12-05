.data 
test_str: .asciz "Hello World\n"

.text 
.globl main

main: 
    la a0, test_str
    call Count_Chars		

    li a7, 1
    ecall

    # Terminate Program 
    li a7, 10
    ecall 

Count_Chars: 
	addi sp, sp, -4
	sw s0, 0(sp)
	
	add s0, zero, zero  # length = 0
	
	loop: 
	lb t0, 0(a0) # current char from string 
	beq t0, zero, exit 	# end of string
	li t1, 10 
	beq t0, t1, exit

	addi s0, s0, 1
	addi a0, a0, 1 # move to next char
	j loop
	
	exit: 
	add a0, s0, zero

	lw s0, 0(sp)	
	addi sp, sp, 4
	ret