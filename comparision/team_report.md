# Section 9 · Thumb and RV32I team comparison

## Inputs and results

All four implementations of each benchmark used the same input.

- **String length** used `"Hello World\n"` and returned 11, excluding the newline.
- **Bubble sort** used 20 signed words `[42, -5, 17, 0, 99, 8, -23, 64, 11, 3, 88, -1, 27, 50, 14, -12, 73, 5, 31, 19]` and returned the array in ascending order.
- **Recursive Fibonacci** used 15 and returned 610.
- **64-bit sum** used `[0xFFFFFFFF, 1, 0x100000000, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]` and returned `0x0000000200000068`.

| Benchmark | Implementation | Code bytes | Executed instructions | M0 cycles / CPI | M0+ cycles / CPI |
|---|---|---:|---:|---:|---:|
| String length | Thumb hand | 26 | 98 | 138 / 1.408 | 125 / 1.276 |
| String length | Thumb C | 28 | 74 | 112 / 1.514 | 99 / 1.338 |
| String length | RV32I hand | 56 | 88 | — | — |
| String length | RV32I C | 48 | 62 | — | — |
| Bubble sort | Thumb hand | 42 | 2,046 | 3,272 / 1.599 | 2,941 / 1.437 |
| Bubble sort | Thumb C | 40 | 1,591 | 2,735 / 1.719 | 2,444 / 1.536 |
| Bubble sort | RV32I hand | 96 | 1,633 | — | — |
| Bubble sort | RV32I C | 60 | 1,190 | — | — |
| Fibonacci | Thumb hand | 30 | 15,780 | 35,504 / 2.250 | 30,572 / 1.937 |
| Fibonacci | Thumb C | 584 | 17,596 | 26,082 / 1.482 | 24,562 / 1.396 |
| Fibonacci | RV32I hand | 72 | 20,709 | — | — |
| Fibonacci | RV32I C | 992 | 13,377 | — | — |
| 64-bit sum | Thumb hand | 28 | 119 | 187 / 1.571 | 171 / 1.437 |
| 64-bit sum | Thumb C | 24 | 87 | 157 / 1.805 | 141 / 1.621 |
| 64-bit sum | RV32I hand | 60 | 150 | — | — |
| 64-bit sum | RV32I C | 56 | 149 | — | — |

## Measurement method

Code size is the function-only `.text` size from `readelf -SW`. C builds used `-O2 -ffreestanding -fno-builtin` with `-mcpu=cortex-m0 -mthumb` or `-march=rv32i -mabi=ilp32`. The Thumb table uses the code in the supplied benchmark dumps. Their compiled bubble-sort and Fibonacci function spans are 40 and 584 bytes. Rebuilding those C sources with the local Arm GCC 10.2.1 produced 44 and 600 bytes, respectively. The RV32I C sizes were checked with GCC 13.2.0.

Thumb instruction and cycle counts cover function entry through return, including nested calls. We checked that interval on both ISS CPU settings. When using the driver's cycle readings, subtract these instructions outside the function. Each correction includes the second `SVC #0x31`, and CPI is the corrected cycles divided by executed instructions.

- **String length and 64-bit sum:** Save the first reading, set the input pointer, call the function, save the result, and read the ending count. This costs 9 M0 cycles and 8 M0+ cycles. String length uses a pointer load and one result move. The sum uses a pointer move and two result moves.
- **Bubble sort:** Save the first reading, load the count and array address, call the function, and read the ending count. This costs 9 M0 cycles and 8 M0+ cycles.
- **Fibonacci:** Save the first reading, restore the input, call the function, save the result, and read the ending count. This costs 8 M0 cycles and 7 M0+ cycles.

For RV32I we used RARS 1.6. We counted between function entry and the caller's next instruction, or subtracted a matching driver run with a one-instruction return stub and added back that one instruction. Both methods include the function return and exclude startup and printing. Compiled Fibonacci used a temporary caller with input 15. Dashes mark cycle figures outside the two Cortex-M timing models.

## Three main differences

1. **Thumb used fewer bytes in all eight matched comparisons.** In handwritten Fibonacci, Thumb saves and restores several registers with one instruction each. RV32I uses individual loads and stores. The handwritten functions occupy 30 and 72 bytes, respectively. Thumb's common 16-bit encodings also help explain the size gap in the 64-bit sum, at 28 versus 60 bytes.

   - **Thumb:** `push {r4, r5, r6, lr}` … `pop {r4, r5, r6, pc}`
   - **RV32I:** `addi sp, sp, -16` / `sw ra, 12(sp)` / `sw a0, 8(sp)` … `lw ra, 12(sp)` / `addi sp, sp, 16` / `ret`

2. **Compiled Fibonacci traded code size for fewer recursive calls.** On Thumb, code grew from 30 to 584 bytes and executed instructions rose from 15,780 to 17,596. Recursive calls fell from 1,972 to 55 as GCC expanded recursive work into loops. M0 cycles fell by 9,422, from 35,504 to 26,082. On RV32I the compiled function grew from 72 to 992 bytes while executed instructions fell from 20,709 to 13,377.

   - **Thumb hand:** `subs r0, r4, #1` / `bl fib`
   - **RV32I hand:** `addi a0, a0, -1` / `call fib`, which expands to `auipc` / `jalr` in RARS.

3. **The cheaper instruction sequence depends on the work.** In handwritten bubble sort, RV32I compares the two values and branches in one instruction. The full function executes 413 fewer instructions than Thumb. In the handwritten 64-bit sum, Thumb's carry flag saves two instructions per addition. Across sixteen additions the carry sequences differ by 32 instructions, and the full Thumb function executes 31 fewer.

   - **Bubble-sort swap check:** Thumb `cmp r2, r3` / `ble no_swap` · RV32I `ble t0, t1, no_swap`
   - **64-bit addition:** Thumb `adds r2, r2, r4` / `adcs r1, r5` · RV32I `add t0, t0, t3` / `sltu t5, t0, t3` / `add t1, t1, t4` / `add t1, t1, t5`

Benchmark notes: [string length](string_length/res_string_length.md), [bubble sort](bubble_sort/res_bubble_sort.md), [Fibonacci](fibonacci/result_comparison.md), [64-bit sum](sum64/result_comparison.md).
