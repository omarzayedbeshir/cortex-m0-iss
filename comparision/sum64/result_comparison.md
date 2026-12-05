Inputs: 0xFFFFFFFF, 1, 0x100000000, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14
Output: 0x0000000200000068

| Implementation | Code size | Executed instructions | M0 cycles / CPI | M0+ cycles / CPI |
|---|---:|---:|---:|---:|
| Handwritten Thumb | 28 bytes | 119 | 187 / 1.571 | 171 / 1.437 |
| Compiled Thumb C | 24 bytes | 87 | 157 / 1.805 | 141 / 1.621 |
| Handwritten RV32I | 60 bytes | 150 | — | — |
| Compiled RV32I C | 56 bytes | 149 | — | — |

I used `readelf -SW` to measure the `.text` size of each function-only object. I compiled the C function with `-O2 -ffreestanding -fno-builtin` on both targets.

For Thumb, I counted trace instructions from the start of `sum16` through its return. For RV32I, I subtracted the RARS counter at function entry from the counter at the first instruction after the call. Both counts exclude the caller and printing.

I subtracted the Thumb driver's overhead from the cycle readings. The two moves before the call and the two moves after the return cost 4 cycles in total. The call costs 4 cycles on M0 and 3 on M0+. The second `SVC #0x31` costs 1 cycle. The total overhead is 9 cycles on M0 and 8 on M0+. CPI is the corrected cycle count divided by the function's instruction count.

| Handwritten Thumb | Handwritten RV32I |
|---|---|
| `adds r2, r2, r4` | `add t0, t0, t3` |
| `adcs r1, r5` | `sltu t5, t0, t3` |
| | `add t1, t1, t4` |
| | `add t1, t1, t5` |

Thumb uses ADDS to set the carry flag and ADCS to add that carry into the high word. RV32I uses SLTU to calculate the carry in a register, then adds it separately. That costs two extra instructions per element, or 32 across all sixteen elements. The handwritten Thumb function has one extra setup instruction to save registers, so the full functions differ by 31 instructions (150 versus 119).
