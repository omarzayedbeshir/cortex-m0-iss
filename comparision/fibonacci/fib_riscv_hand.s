
.data
.text
.globl fib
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
