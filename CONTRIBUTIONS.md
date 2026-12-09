# Contributions

## CP1

### Omar Zayed (member C)
- Wrote `prog2.s` and `prog2.dump` (Thumb rewrite of the second RARS HW3 program).
- Extended the starter dump loader to track section bounds and report out-of-range ROM/RAM addresses with the dump path and line number.
- Added command-line argument parsing and the initial `--disasm` driver for the `.text` section.

### Mohammed Al-Kaf (member A)
- Wrote `prog1.s` and `prog1.dump` (Thumb rewrite of the first RARS HW3 program).
- Designed the instruction representation (`Op` enum and `INSTRUCTION` dataclass in `instruction.py`) with Youssef.
- Wrote the Thumb instruction decoder (`decode` in `decoder.py`) covering all 43 required ARMv6-M instructions.
- Wrote the disassembler (`disasm`, `register`, `register_list`) to match GNU `objdump` formatting for `--disasm`.

### Youssef Bawahab (member B)
- Wrote `prog3.s` and `prog3.dump` (Thumb rewrite of the fourth RARS HW3 program).
- Wrote the CPU class, instructions (shared with Mohammed).


## CP2

### Omar Zayed (member C)
- Implemented `PUTHEX`, `GETCHAR`, and `GETINT`, and updated `EXIT` so it could be traced before the simulator returned the guest's status.
- Added instruction tracing for register changes, memory writes, and NZCV. Routed fetch and execution faults through the simulator's fault handler.
- Updated reset to initialize the CPU object's registers, flags, and retired-instruction count and to align the initial stack pointer. Also aligned stack pointer writes in `ADD` and `MOV`.
- Fixed memory-operation dispatch argument order and decoding for `ADC`, `RSB`, and stack-pointer adjustments.
- Added the `GETCHAR`-based version of Program 2 for CP2 and wrote unit tests for console output, shared input and EOF, and exit status.

### Mohammed Al-Kaf (member A)
- Implemented address calculation (`Address`) in `Memory.py` for immediate-offset, SP-relative, PC-relative, and register-offset addressing modes.
- Implemented word load and store operations (`load`, `store`)
- Implemented stack operations for `PUSH` and `POP`.

### Youssef Bawahab (member B)
- Developing the `alu.py` with arithmetic, logic, shifts, flags, and branches, including `BL`, `BX`, and `BLX`.
- Handling the PC and next called instructions' addresses.
- Updated the CPU with the execute function and handling calling.


## CP3

### Omar Zayed (member C)
- Implemented `READ` and `WRITE`, including descriptor checks and buffer validation. `READ` shares the console input cursor, and `WRITE` supports both stdout and stderr.
- Implemented `INSTRET` with a 64-bit count that includes the current SVC, and `DUMP_REGS` with labeled registers and NZCV on stderr.
- Added six regression tests covering `READ` bounds and shared input, writes into ROM by `READ`, `WRITE` buffer validation, `INSTRET`, `DUMP_REGS`, and reset-fault tracing.

### Mohammed Al-Kaf (member A)
- Worked with Youssef to account for memory accesses during load/store operations in the cycle counter.
- Added four corner-case tests with their expected outputs and exit statuses:
  - Fault precedence verifying that an address that is both unaligned and unmapped raises `UNALIGNED` per the handout (`test_unaligned_unmapped`).
  - Base register writeback behavior for load/store multiple (`LDMIA`/`STMIA`) instructions (`test_ldm_stm_wb`).
  - PC-relative addressing and alignment with ARMv6-M rules (`test_pc_relative`).
  - Bus overflow edge case when iterating past the upper memory boundary (`test_bus_overflow`).

### Youssef Bawahab (member B)
- Working on counting CYCLES extension by adding `instrCycles()` into CPU, and editing `BL`, conditional `B`, unconditional `B`, `BX`, `BLX`, and `ADD` or `MOV` to PC.
- Edited `iss.py` to correctly handle `reset()` call and have a centralized CPU class with `reset()`, `instrCycles`, and flags inside it.
- Added 4 tests with their expected output and exit status, aimed at the corners: `0xFFFFFFFF + 1` and its carry, signed overflow on `ADDS` and `SUBS`, register shifts, function calls, and branch tests.

## Final

### Omar Zayed (member C)
- Implemented the `CYCLES` service and completed cycle accounting for Cortex-M0 and Cortex-M0+, including CPU-specific taken-branch penalties, the extra cycle for `BL`, and the one-cycle cost of each SVC.
- Implemented the debugging services `TRACE_ON`, `TRACE_OFF`, `DUMP_MEM`, and `RAND`, including repeatable random sequences through `--seed`.
- Wrote four assembly regression tests with prebuilt dumps and expected results for trace toggling, a memory dump crossing a mapped boundary, seeded random output, and cycle counting.
- Wrote the C and hand-written Thumb and RV32I implementations for summing sixteen 64-bit integers. Measured code size and executed instructions for all four versions and CPI for the Thumb versions on both cores. Consolidated the four benchmarks into the team comparison report.
- Documented a discrepancy between refiss and the handout for `STMIA` base-register writeback.

  ### Yousef Bawahab (memeber B)
  - wrote fib function in thumb and risc_v both handwritten and compiled.
  - Measured and analyzed code size, INSTRET, cycle counts, and CPI, and documented the Fibonacci comparison results
  - Adding reflection on the questions in section 9 in the handout. 
  - Contributed to the bonus hospital registration program, focusing on patient registration and queue management.

   ### Mohammed Al-Kaf (memeber A)
  - wrote count_chars (string length) and bubble sort programs in RISCV and Thumb, and compare it with compiled c -02 versions_.
  - Analyze the results of comparison:	RISCV VS thumb, hand-written vs compiled, size, executed instructions, CPI and cycles. 
  - Individual Reflection required in section 9 in the handout. 
  - Contributed to the bonus hospital registration program, focusing on input handling, overflow-safe integer parsing, and string validation.