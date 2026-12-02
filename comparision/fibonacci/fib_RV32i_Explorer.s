fib:
 addi	sp,sp,-128
 sw	s0,120(sp)
 sw	ra,124(sp)
 li	a5,1
 mv	s0,a0
 bgeu	a5,a0,3d0 <.L1>
    R_RISCV_BRANCH .L1
 sw	s4,104(sp)
 addi	s4,a0,-1
 andi	a5,s4,-2
 sw	s7,92(sp)
 sub	s7,a0,a5
 sw	s1,116(sp)
 sw	s2,112(sp)
 sw	s3,108(sp)
 sw	s5,100(sp)
.LBB18:
 mv	s3,s7
.LBE18:
 li	s1,0
.LBB37:
 li	s5,1
.LBE37:
 mv	s2,s4
.LBB85:
 beq	s0,s3,3b4 <.L46>
    R_RISCV_BRANCH .L46
.L3:
 addi	s0,s0,-2
 andi	a5,s0,-2
 sw	s6,96(sp)
 sw	s9,84(sp)
 sw	s10,80(sp)
 sw	s8,88(sp)
 sw	s11,76(sp)
 sub	s9,s4,a5
 li	s10,0
 mv	s6,s1
.L9:
 addi	s1,s2,-1
.LBB77:
 beq	s2,s9,384 <.L47>
    R_RISCV_BRANCH .L47
.L6:
 addi	s2,s2,-2
 andi	a5,s2,-2
 sub	a5,s1,a5
 mv	s7,a5
 li	s4,0
 mv	s8,s2
 mv	a5,s6
 mv	s11,s0
.L13:
 addi	s6,s1,-1
.LBB70:
 beq	s1,s7,364 <.L48>
    R_RISCV_BRANCH .L48
 addi	s1,s1,-2
 andi	a4,s1,-2
 sub	a3,s6,a4
 mv	a1,s11
 mv	a0,a5
 mv	a4,s7
 mv	a5,s9
 mv	s11,a3
 li	s2,0
 mv	a2,s10
 mv	s0,s6
 mv	s9,s3
 mv	s7,s1
 mv	a3,a1
.L17:
 addi	s10,s0,-1
.LBB64:
 beq	s0,s11,340 <.L49>
    R_RISCV_BRANCH .L49
 addi	s0,s0,-2
 andi	s6,s0,-2
 sub	s6,s10,s6
 li	s3,0
 mv	a7,a2
 mv	a1,s9
 mv	a6,s11
 mv	s9,s6
 mv	t1,a0
 mv	a2,s0
 mv	s11,s2
 mv	s6,s3
.L21:
 addi	s1,s10,-1
.LBB58:
 beq	s10,s9,320 <.L50>
    R_RISCV_BRANCH .L50
 addi	s10,s10,-2
 andi	s3,s10,-2
 sub	s3,s1,s3
 li	s0,0
.L25:
 addi	t4,s1,-1
.LBB52:
 beq	s1,s3,318 <.L51>
    R_RISCV_BRANCH .L51
 addi	t6,s1,-3
 addi	s1,s1,-2
 andi	a0,s1,-2
 sub	t2,t4,a0
 li	s2,0
 mv	t0,t2
.L29:
 addi	t3,t4,-1
.LBB45:
 beq	t4,t0,24c <.L28>
    R_RISCV_BRANCH .L28
 andi	a0,t6,-2
 sub	a0,t3,a0
 mv	t2,s3
 sw	a0,0(sp)
 mv	s3,s1
 li	t5,0
 sw	a5,4(sp)
 mv	s1,s0
.L33:
 lw	a5,0(sp)
.LBE38:
 addi	s0,t3,-1
.LBB39:
 beq	t3,a5,228 <.L42>
    R_RISCV_BRANCH .L42
 li	a5,0
.L30:
 addi	a0,s0,-1
 sw	a3,60(sp)
 sw	t6,56(sp)
 sw	t0,52(sp)
 sw	t2,48(sp)
 sw	a6,44(sp)
 sw	a4,40(sp)
 sw	a1,36(sp)
 sw	a2,32(sp)
 sw	a5,28(sp)
 sw	t5,24(sp)
 sw	t3,20(sp)
 sw	t4,16(sp)
 sw	a7,12(sp)
 sw	t1,8(sp)
 auipc	ra,0x0
    R_RISCV_CALL fib
    R_RISCV_RELAX *ABS*
 jalr	ra # 1c4 <.L30+0x3c>
.LVL18:
 lw	a5,28(sp)
 addi	s0,s0,-2
 lw	t1,8(sp)
 lw	a7,12(sp)
 lw	t4,16(sp)
 lw	t3,20(sp)
 lw	t5,24(sp)
 lw	a2,32(sp)
 lw	a1,36(sp)
 lw	a4,40(sp)
 lw	a6,44(sp)
 lw	t2,48(sp)
 lw	t0,52(sp)
 lw	t6,56(sp)
 lw	a3,60(sp)
 add	a5,a5,a0
 bltu	s5,s0,188 <.L30>
    R_RISCV_BRANCH .L30
 addi	a0,t3,-3
 andi	a0,a0,1
 add	a0,a0,a5
.LBE39:
 addi	t3,t3,-2
 add	t5,t5,a0
 bne	t3,s5,178 <.L33>
    R_RISCV_BRANCH .L33
.L42:
 addi	t5,t5,1
.LBE45:
 addi	t4,t4,-2
.LBB46:
 mv	s0,s1
 lw	a5,4(sp)
 mv	s1,s3
 add	s2,s2,t5
.LBB47:
 mv	s3,t2
.LBE47:
 addi	t6,t6,-2
 bne	t4,s5,150 <.L29>
    R_RISCV_BRANCH .L29
.L28:
 addi	s2,s2,1
.LVL22:
 add	s0,s0,s2
.LBE52:
 bltu	s5,s1,130 <.L25>
    R_RISCV_BRANCH .L25
 add	s0,s1,s0
.L23:
 add	s6,s6,s0
.LBE58:
 bltu	s5,s10,118 <.L21>
    R_RISCV_BRANCH .L21
 mv	s2,s11
 mv	s0,a2
 mv	a0,t1
 mv	a2,a7
 mv	s9,a1
 mv	s11,a6
 add	s3,s10,s6
.L19:
 add	s2,s2,s3
.LBE64:
 bltu	s5,s0,e0 <.L17>
    R_RISCV_BRANCH .L17
 mv	s1,s7
 mv	s3,s9
 mv	s10,a2
 mv	s9,a5
 mv	s7,a4
.LVL25:
 mv	a5,a0
 mv	s11,a3
 add	s2,s0,s2
.L15:
 add	s4,s4,s2
.LBE70:
 bltu	s5,s1,a0 <.L13>
    R_RISCV_BRANCH .L13
 add	s4,s1,s4
 mv	s2,s8
 mv	s6,a5
 mv	s0,s11
 add	s10,s10,s4
.LBE77:
 bltu	s5,s2,78 <.L9>
    R_RISCV_BRANCH .L9
.L53:
 mv	s1,s6
 add	s10,s2,s10
 add	s1,s1,s10
.LBE85:
 bltu	s5,s0,394 <.L52>
    R_RISCV_BRANCH .L52
.L37:
 add	a0,s0,s1
 lw	ra,124(sp)
 lw	s0,120(sp)
 lw	s1,116(sp)
 lw	s2,112(sp)
 lw	s3,108(sp)
 lw	s4,104(sp)
 lw	s5,100(sp)
 lw	s6,96(sp)
 lw	s7,92(sp)
 lw	s8,88(sp)
 lw	s9,84(sp)
 lw	s10,80(sp)
 lw	s11,76(sp)
 addi	sp,sp,128
 ret
.L51:
 addi	s0,s0,1
.LBE53:
 j	25c <.L23>
    R_RISCV_JAL .L23
.L50:
 mv	s2,s11
 mv	s0,a2
 mv	a0,t1
 mv	a2,a7
 mv	s9,a1
 mv	s11,a6
.LVL31:
 addi	s3,s6,1
.LBE59:
 j	280 <.L19>
    R_RISCV_JAL .L19
.L49:
 mv	s1,s7
 mv	s3,s9
 mv	s10,a2
.LVL33:
 mv	s9,a5
 mv	s7,a4
.LVL34:
 mv	a5,a0
 mv	s11,a3
.LVL35:
 addi	s2,s2,1
.LBE65:
 j	2a8 <.L15>
    R_RISCV_JAL .L15
.L48:
 addi	s4,s4,1
 mv	s2,s8
 mv	s6,a5
.LVL37:
 mv	s0,s11
.LBE71:
 add	s10,s10,s4
.LBE78:
 bgeu	s5,s2,2c8 <.L53>
    R_RISCV_BRANCH .L53
 addi	s1,s2,-1
.LBB79:
 bne	s2,s9,80 <.L6>
    R_RISCV_BRANCH .L6
.L47:
 mv	s1,s6
.LVL40:
 addi	s10,s10,1
.LBE79:
 add	s1,s1,s10
.LBE86:
 bgeu	s5,s0,2d8 <.L37>
    R_RISCV_BRANCH .L37
.L52:
 addi	s4,s0,-1
 lw	s6,96(sp)
 lw	s8,88(sp)
 lw	s9,84(sp)
 lw	s10,80(sp)
 lw	s11,76(sp)
 mv	s2,s4
.LBB87:
 bne	s0,s3,50 <.L3>
    R_RISCV_BRANCH .L3
.L46:
 addi	a0,s1,1
.LBE87:
 lw	s2,112(sp)
 lw	s1,116(sp)
 lw	s3,108(sp)
 lw	s4,104(sp)
 lw	s5,100(sp)
 lw	s7,92(sp)
.L1:
 lw	ra,124(sp)
 lw	s0,120(sp)
 addi	sp,sp,128
 ret