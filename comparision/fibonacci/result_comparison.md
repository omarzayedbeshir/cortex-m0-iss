
##  Final results

**Input:** 15. **Expected Fibonacci result:** 610.

| Metric | Thumb Hand | Thumb C | RV32I Hand | RV32I C |
| :--- | ---: | ---: | ---: | ---: |
| Input | 15 | 15 | 15 | 15 |
| Expected result | 610 | 610 | 610 | 610 |
| Code size (bytes) | 42 (x2A) | 584(0x248) | 72(0x48) | 992(0x3E0) |
| Executed instructions | 22682 | 17596 | 20709 | 13377 |
| M0 cycles | 40434 | 26082 | | |
| M0 CPI | 1.783 | 1.482 | | |
| M0+ cycles | 35502 | 24562 | | |
| M0+ CPI | 1.565 | 1.396 | | |



## Analysis  Fibonacci, input = 15

| Aspect of comparison | Thumb (Cortex-M0/M0+) | RISC-V (RV32I) |
|---|---|---|
| **1. Instruction encoding and code density** | Most instructions occupy 16 bits, except instructions such as `BL` with 32 bits which result in better code density. | All RV32I  instructions occupy 32 bits, resulting in larger code size. |
| Handwritten code size | 42 bytes | 72 bytes |
| Compiled code size | 584 bytes | 992 bytes |
| **Analysis** | Thumb requires 41.67% less storage for handwritten assembly and 41.13% less storage for compiled C, which make it better for embedded systems. | Despite having fewer instructions, RV32I requires more instruction memory because of the fixed 32-bit encoding. |
| **2. Conditional branching and retired instructions** | Comparison and conditional branching are performed separately. | Comparison and conditional branching are combined into a single instruction without using flags register. |
| Base-case instruction sequence | `MOVS R1, #2` | `li t0, 2` |
| | `CMP R0, R1` | `bltu a0, t0, fib_done` |
| | `BLT fib_done` | — |
| Instructions per base-case check | 3 instructions | 2 instructions |
| Total base-case check instructions | 3 × 1,973 = 5,919 | 2 × 1,973 = 3,946 |
| Handwritten INSTRET | 22,682 | 20,709 |
| Compiled INSTRET | 17,596 | 13,377 |
| **Analysis** | The extra comparison instruction results in an additional instruction per function invocation. Across 1,973 invocations, this results in 1,973 additional retired instructions in the handwritten thumb. | Combining comparison and branching reduces the handwritten instruction count by 8.70%. The compiled implementation also executes 23.98% fewer instructions than compiled Thumb.|
| **3. Compiler optimization and recursive function calls** | The handwritten implementation uses two `BL` instructions per non-base case. Each `BL` occupies 4 bytes and excute as one instruction. | The handwritten implementation uses two `call` per non-base case. Each expands into `AUIPC` and `JALR` |
| Recursive call sequence (excerpt) | `SUBS R0, #1` | `addi a0, a0, -1` |
| | `BL fib` | `call fib` |
| Machine instructions per sequence | 2 instructions | 3 instructions |
| Sequence size | 6 bytes | 12 bytes |
| Compiler optimization | GCC uses recursive inlining and loop transformations. Actual function invocations decrease from 1,973 to 56, and recursive `BL` executions decrease from 1,972 to 55. | GCC uses recursive inlining and loop transformations, reducing function-call overhead and the number of dynamically executed instructions. |
| Code size increase | 42 → 584 bytes (13.90×) | 72 → 992 bytes (13.78×) |
| INSTRET reduction | 22,682 → 17,596 (22.42%) | 20,709 → 13,377 (35.40%) |
| Taken branches | 4,932 → 1,520 (69.18% reduction) | N/A |
| Cortex-M0 cycles | 40,434 → 26,082 (35.50% reduction) | N/A |
| Cortex-M0+ cycles | 35,502 → 24,562 (30.82% reduction) | N/A |
| Cortex-M0 CPI | 1.783 → 1.482 | N/A |
| Cortex-M0+ CPI | 1.565 → 1.396 | N/A |
| **Analysis** | Compiler optimization significantly reduces recursive calls and branch penalties, resulting in fewer cycles and lower CPI. However, recursive inlining increases static code size considerably. | Compiler optimization give a greater percentage reduction in retired instructions than Thumb.|

### Overall Conclusion

Thumb demonstrates superior code density, while RV32I achieves lower dynamic instruction counts in our Fibonacci experiment. Compiler optimization improves execution efficiency on account of code size. These results demonstrate that code size, retired instructions, and execution cycles are distinct performance metrics, and improving one does not necessarily improve the others.

