# Assumes 0 <= n <= 46 so fib(n) fits the signed 32-bit return type.
.data
prompt: .asciz "Enter n: "
result: .asciz "Fibonacci: "
newline: .asciz "\n"
.text
.globl main
main:
	la a0, prompt
	li a7, 4
	ecall
	li a7, 5
	ecall
	call fib
	mv s0, a0
	la a0, result
	li a7, 4
	ecall
	mv a0, s0
	li a7, 1
	ecall
	la a0, newline
	li a7, 4
	ecall
	li a7, 10
	ecall
	# a0 = n; returns a0 = fib(n)
	fib:
		li t0, 2
		bltu a0, t0, fib_done
		addi sp, sp, -16
		sw ra, 12(sp)
		sw a0, 8(sp)
		addi a0, a0, -1
		call fib
		sw a0, 4(sp)
		lw a0, 8(sp)
		addi a0, a0, -2
		call fib
		lw t0, 4(sp)
		add a0, a0, t0
		lw ra, 12(sp)
		addi sp, sp, 16
		fib_done:
			ret