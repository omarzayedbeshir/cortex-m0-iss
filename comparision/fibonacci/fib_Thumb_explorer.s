fib:
 push	{r4, r5, r6, r7, lr}
 mov	lr, fp
 mov	r7, sl
 mov	r6, r9
 mov	r5, r8
 push	{r5, r6, r7, lr}
 movs	r4, r0
 sub	sp, #84	@ 0x54
 cmp	r0, #1
 bhi.n	16 <fib+0x16>
 b.n	238 <fib+0x238>
 subs	r6, r0, #1
 movs	r3, #1
 movs	r2, r6
 bics	r2, r3
 subs	r3, r0, r2
 mov	sl, r3
 movs	r3, #0
 movs	r5, r6
 mov	r9, r3
 cmp	r4, sl
 bne.n	2e <fib+0x2e>
 b.n	234 <fib+0x234>
 subs	r4, #2
 movs	r3, r4
 movs	r2, #1
 bics	r3, r2
 subs	r3, r5, r3
 mov	fp, r3
 movs	r7, #0
 mov	r3, r9
 mov	r8, r4
 movs	r6, r7
 movs	r4, r5
 mov	r9, sl
 mov	r5, fp
 str	r3, [sp, #44]	@ 0x2c
 subs	r3, r4, #1
 cmp	r4, r5
 bne.n	52 <fib+0x52>
 b.n	21a <fib+0x21a>
 subs	r4, #2
 movs	r2, r4
 movs	r1, #1
 bics	r2, r1
 subs	r2, r3, r2
 str	r2, [sp, #72]	@ 0x48
 movs	r2, #0
 mov	sl, r9
 str	r6, [sp, #48]	@ 0x30
 str	r4, [sp, #52]	@ 0x34
 movs	r6, r2
 movs	r4, r3
 mov	r9, r5
 ldr	r3, [sp, #72]	@ 0x48
 subs	r5, r4, #1
 cmp	r4, r3
 bne.n	76 <fib+0x76>
 b.n	200 <fib+0x200>
 subs	r4, #2
 movs	r1, r4
 movs	r3, #1
 bics	r1, r3
 subs	r3, r5, r1
 movs	r1, #0
 mov	fp, r9
 str	r4, [sp, #56]	@ 0x38
 mov	r9, r8
 movs	r4, r5
 mov	r8, r1
 str	r3, [sp, #76]	@ 0x4c
 ldr	r3, [sp, #76]	@ 0x4c
 subs	r5, r4, #1
 cmp	r4, r3
 bne.n	98 <fib+0x98>
 b.n	1f4 <fib+0x1f4>
 subs	r4, #2
 movs	r3, #1
 movs	r7, r4
 bics	r7, r3
 subs	r3, r5, r7
 str	r3, [sp, #32]
 mov	r3, r8
 movs	r7, #0
 mov	r8, sl
 mov	sl, fp
 str	r6, [sp, #60]	@ 0x3c
 str	r3, [sp, #64]	@ 0x40
 str	r4, [sp, #68]	@ 0x44
 ldr	r3, [sp, #32]
 subs	r6, r5, #1
 cmp	r5, r3
 bne.n	bc <fib+0xbc>
 b.n	1e4 <fib+0x1e4>
 subs	r5, #2
 movs	r3, r5
 movs	r2, #1
 bics	r3, r2
 subs	r3, r6, r3
 str	r3, [sp, #36]	@ 0x24
 movs	r3, #0
 movs	r4, r5
 mov	fp, r3
 subs	r3, r6, #1
 str	r3, [sp, #8]
 ldr	r3, [sp, #36]	@ 0x24
 cmp	r6, r3
 bne.n	da <fib+0xda>
 b.n	1dc <fib+0x1dc>
 subs	r3, r6, #3
 subs	r6, #2
 movs	r2, #1
 str	r3, [sp, #16]
 movs	r3, r6
 bics	r3, r2
 ldr	r2, [sp, #8]
 movs	r5, r4
 subs	r3, r2, r3
 str	r3, [sp, #40]	@ 0x28
 movs	r3, #0
 str	r3, [sp, #4]
 ldr	r3, [sp, #8]
 ldr	r2, [sp, #40]	@ 0x28
 subs	r4, r3, #1
 cmp	r3, r2
 beq.n	16e <fib+0x16e>
 movs	r2, #1
 ldr	r3, [sp, #16]
 bics	r3, r2
 subs	r3, r4, r3
 str	r3, [sp, #28]
 movs	r3, #0
 str	r3, [sp, #12]
 subs	r3, r4, #1
 str	r3, [sp, #20]
 ldr	r3, [sp, #28]
 cmp	r4, r3
 beq.n	150 <fib+0x150>
 movs	r3, #0
 str	r3, [sp, #24]
 ldr	r3, [sp, #20]
 subs	r0, r3, #1
 bl	0 <fib>
    R_ARM_THM_CALL fib
 ldr	r2, [sp, #24]
 ldr	r3, [sp, #20]
 mov	ip, r2
 add	ip, r0
 mov	r2, ip
 subs	r3, #2
 str	r3, [sp, #20]
 str	r2, [sp, #24]
 cmp	r3, #1
 bhi.n	118 <fib+0x118>
 movs	r2, #1
 subs	r3, r4, #3
 ands	r3, r2
 ldr	r2, [sp, #24]
 subs	r4, #2
 mov	ip, r2
 ldr	r2, [sp, #12]
 add	r3, ip
 mov	ip, r2
 add	ip, r3
 mov	r3, ip
 str	r3, [sp, #12]
 cmp	r4, #1
 bne.n	10a <fib+0x10a>
 ldr	r2, [sp, #4]
 ldr	r4, [sp, #12]
 mov	ip, r2
 adds	r4, #1
 add	ip, r4
 mov	r2, ip
 ldr	r3, [sp, #8]
 str	r2, [sp, #4]
 ldr	r2, [sp, #16]
 subs	r3, #2
 subs	r2, #2
 str	r3, [sp, #8]
 str	r2, [sp, #16]
 cmp	r3, #1
 bne.n	f2 <fib+0xf2>
 ldr	r3, [sp, #4]
 movs	r4, r5
 adds	r3, #1
 add	fp, r3
 cmp	r6, #1
 bhi.n	ce <fib+0xce>
 movs	r5, r4
 add	r6, fp
 adds	r7, r7, r6
 cmp	r5, #1
 bhi.n	b2 <fib+0xb2>
 ldr	r3, [sp, #64]	@ 0x40
 mov	fp, sl
 mov	sl, r8
 mov	r8, r3
 ldr	r6, [sp, #60]	@ 0x3c
 ldr	r4, [sp, #68]	@ 0x44
 adds	r7, r5, r7
 add	r8, r7
 cmp	r4, #1
 bls.n	19a <fib+0x19a>
 b.n	8e <fib+0x8e>
 mov	r1, r8
 movs	r5, r4
 mov	r8, r9
 mov	r9, fp
 ldr	r4, [sp, #56]	@ 0x38
 adds	r1, r5, r1
 adds	r6, r6, r1
 cmp	r4, #1
 bls.n	1ae <fib+0x1ae>
 b.n	6c <fib+0x6c>
 movs	r2, r6
 movs	r3, r4
 ldr	r6, [sp, #48]	@ 0x30
 ldr	r4, [sp, #52]	@ 0x34
 adds	r2, r3, r2
 mov	r5, r9
 adds	r6, r6, r2
 mov	r9, sl
 cmp	r4, #1
 bls.n	1c4 <fib+0x1c4>
 b.n	4a <fib+0x4a>
 ldr	r3, [sp, #44]	@ 0x2c
 movs	r5, r4
 mov	sl, r9
 mov	r4, r8
 mov	r9, r3
 adds	r7, r5, r6
 add	r9, r7
 cmp	r4, #1
 bhi.n	22c <fib+0x22c>
 movs	r0, r4
 add	r0, r9
 b.n	238 <fib+0x238>
 mov	r6, fp
 movs	r5, r4
 adds	r6, #1
 b.n	17e <fib+0x17e>
 ldr	r3, [sp, #64]	@ 0x40
 mov	fp, sl
 ldr	r6, [sp, #60]	@ 0x3c
 mov	sl, r8
 ldr	r4, [sp, #68]	@ 0x44
 mov	r8, r3
 adds	r7, #1
 b.n	192 <fib+0x192>
 mov	r1, r8
 ldr	r4, [sp, #56]	@ 0x38
 mov	r8, r9
 adds	r1, #1
 mov	r9, fp
 b.n	1a6 <fib+0x1a6>
 movs	r2, r6
 ldr	r4, [sp, #52]	@ 0x34
 ldr	r6, [sp, #48]	@ 0x30
 adds	r2, #1
 mov	r5, r9
 adds	r6, r6, r2
 mov	r9, sl
 cmp	r4, #1
 bls.n	1c4 <fib+0x1c4>
 subs	r3, r4, #1
 cmp	r4, r5
 beq.n	21a <fib+0x21a>
 b.n	52 <fib+0x52>
 ldr	r3, [sp, #44]	@ 0x2c
 movs	r7, r6
 mov	sl, r9
 mov	r4, r8
 mov	r9, r3
 adds	r7, #1
 add	r9, r7
 cmp	r4, #1
 bls.n	1d6 <fib+0x1d6>
 subs	r5, r4, #1
 cmp	r4, sl
 beq.n	234 <fib+0x234>
 b.n	2e <fib+0x2e>
 mov	r0, r9
 adds	r0, #1
 add	sp, #84	@ 0x54
 pop	{r4, r5, r6, r7}
 mov	fp, r7
 mov	sl, r6
 mov	r9, r5
 mov	r8, r4
 pop	{r4, r5, r6, r7, pc}
 nop			@ (mov r8, r8)