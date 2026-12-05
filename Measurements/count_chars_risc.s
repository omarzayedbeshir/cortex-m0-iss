.data 
msg: .asciz "Enter a string \n"
newLine: .asciz "\n"
size: .space 100

.text 
.globl main

main: 

# Enter a string: 
la a0, msg
call print_string

# indicate size of string
la a0, size 
li a1, 100 


call read_string
la a0, size

call Count_Chars		

li a7, 1
ecall


# Terminate Program 
li, a7, 10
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
	addi, a0, a0, 1 # move to next char
	j loop
	
	exit: 

	add a0, s0, zero

	lw s0, 0(sp)	
	addi sp, sp , 4
	ret


print_string:
li a7, 4
ecall 
jalr x0, ra, 0

read_string: 
li a7, 8
ecall 
jalr, x0, ra, 0
