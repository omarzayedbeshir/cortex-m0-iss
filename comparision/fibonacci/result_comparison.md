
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




## Tools and compiler flags

The experiment was performed on Linux (WSL) using Python 3, the project's ISS, GNU Arm and RISC-V cross-compilers, GNU binutils, and RARS.

The RV32I compiler-generated assembly used GCC 13.2.0 (13.2.0-11ubuntu1+12). Record the exact Arm GCC and RARS versions from the original measurement environment before submission.

**C compilation flags:**

| Target | Flags |
| :--- | :--- |
| Thumb | `-mcpu=cortex-m0 -mthumb -O2 -ffreestanding -fno-builtin` |
| RV32I | `-march=rv32i -mabi=ilp32 -O2 -ffreestanding -fno-builtin` |

All commands below are executed from `comparision/fibonacci/`, with `iss.py` located two directories above it.

---

## 1. Build the four implementations

### 1.1 Handwritten Thumb

Build the function-only object for code-size measurement:

```bash
arm-none-eabi-gcc -mcpu=cortex-m0 -mthumb -c fib_thumb_hand.s -o fib_thumb_hand.o
```

Build the complete executable and memory dump:

```bash
arm-none-eabi-gcc -mcpu=cortex-m0 -mthumb -nostdlib \
  -Wl,--section-start=.vectors=0 -Wl,-Ttext=0x100 \
  -Wl,-Tdata=0x20000000 \
  fib_Thumb_cycles.s -o fib_Thumb_cycles.elf

arm-none-eabi-readelf -x .vectors -x .text -x .rodata -x .data \
  fib_Thumb_cycles.elf > fib_Thumb_cycles.dump
```

### 1.2 Compiler-generated Thumb

Compile the C function separately so its object can also be used for size measurement:

```bash
arm-none-eabi-gcc -mcpu=cortex-m0 -mthumb -O2 -ffreestanding -fno-builtin \
  -c fib.c -o fib_thumb_c.o

arm-none-eabi-gcc -mcpu=cortex-m0 -mthumb \
  -c fib_thumb_c_cycles.s -o fib_thumb_c_cycles.o

arm-none-eabi-gcc -mcpu=cortex-m0 -mthumb -nostdlib \
  -Wl,--section-start=.vectors=0 -Wl,-Ttext=0x100 \
  -Wl,-Tdata=0x20000000 \
  fib_thumb_c_cycles.o fib_thumb_c.o -o fib_thumb_c_cycles.elf

arm-none-eabi-readelf -x .vectors -x .text -x .rodata -x .data \
  fib_thumb_c_cycles.elf > fib_thumb_c_cycles.dump
```

> A warning about a missing `.data` section is harmless for these programs if the other required sections are present.

### 1.3 Handwritten RV32I

Build the function-only object for size measurement:

```bash
riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 \
  -c fib_riscv_hand.s -o fib_riscv_hand.o
```

For execution, open `fib_risc_hand_rars.s` in RARS, assemble it, and run with input 15.

### 1.4 Compiler-generated RV32I

Build the function-only object and generate the original GNU assembly:

```bash
riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -O2 \
  -ffreestanding -fno-builtin -c fib.c -o fib_riscv_c.o

riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -O2 \
  -ffreestanding -fno-builtin -S fib.c -o fib_riscv_c.s
```

The submitted `fib_riscv_c_rars.s` is the RARS-compatible version of the generated assembly with a caller. GNU-specific metadata directives were removed and the input/output harness was added. RARS may use equivalent encodings for pseudo-instructions such as `mv`; the instruction count is unchanged by that substitution.

Open `fib_riscv_c_rars.s` in RARS, assemble it, and run with input 15. Check that the result is 610.

---

## 2. Code-size measurement

Use the `.text` section size of the function-only relocatable objects, not the linked executable or the memory dump. This excludes startup, the caller, measurement instructions and I/O.

```bash
arm-none-eabi-readelf -SW fib_thumb_hand.o
arm-none-eabi-readelf -SW fib_thumb_c.o
riscv64-unknown-elf-readelf -SW fib_riscv_hand.o
riscv64-unknown-elf-readelf -SW fib_riscv_c.o
```

Read the Size column of the `.text` row and convert the hexadecimal value to decimal bytes.

| Implementation | Hexadecimal size | Decimal bytes |
| :--- | :---: | ---: |
| Thumb handwritten | `0x2a` | 42 |
| Thumb compiled C | `0x248` | 584 |
| RV32I handwritten | `0x48` | 72 |
| RV32I compiled C | `0x3e0` | 992 |

---

## 3. Running the Thumb implementations

```bash
echo 15 | python3 ../../iss.py --cpu m0 fib_Thumb_cycles.dump; echo
echo 15 | python3 ../../iss.py --cpu m0plus fib_Thumb_cycles.dump; echo
echo 15 | python3 ../../iss.py --cpu m0 fib_thumb_c_cycles.dump; echo
echo 15 | python3 ../../iss.py --cpu m0plus fib_thumb_c_cycles.dump; echo
```

Each execution should return Fibonacci 610 and print the raw cycle difference.

---

## 4. Retired instruction measurement (INSTRET)

### 4.1 Thumb — execution traces

Generate traces using the submitted measurement-enabled dumps:

```bash
echo 15 | python3 ../../iss.py --cpu m0 --trace fib_hand.trace fib_Thumb_cycles.dump; echo
echo 15 | python3 ../../iss.py --cpu m0 --trace fib_c.trace fib_thumb_c_cycles.dump; echo
```

Generate disassembly to identify the outer caller's `BL fib` and the instruction immediately following it:

```bash
arm-none-eabi-objdump -d fib_Thumb_cycles.elf
arm-none-eabi-objdump -d fib_thumb_c_cycles.elf
```

For each trace, identify the line number of the first executed instruction of `fib` immediately after the outer call, and the line number of the first caller instruction after the final return. Count every trace line between these boundaries, including the function's final return and all nested calls, but excluding the outer call and all caller instructions.

The function instruction count is the second line number minus the first line number. Alternatively, extract that inclusive function interval with `sed -n 'START,ENDp'` (replace START and END with the actual first and last function trace line numbers) and count it using `wc -l`.

The original measurements used non-instrumented callers with seven instructions before and seven after the function.

### 4.2 RV32I — RARS

1. Open the complete handwritten or compiled RARS program and assemble it.
2. Open **Tools > Instruction Counter** and connect it to the program.
3. Record the final counter value and subtract the initial value, ensuring the first function instruction and final return are counted but the outer call and following caller instruction are not.
4. Resume execution and verify the printed result.

**Recorded RARS counter differences:**

---

## 5. Cycle measurement and overhead correction

The Thumb callers use `SVC #0x31` before and after the outer call. This service returns the cycle count in `R0` (low 32 bits) and `R1` (high 32 bits), including the service instruction itself.

The raw difference includes the following instructions outside the measured function:

| Instruction | M0 cycles | M0+ cycles |
| :--- | ---: | ---: |
| Save initial cycle count (`MOV R5, R0`) | 1 | 1 |
| Restore input (`MOV R0, R4`) | 1 | 1 |
| Outer `BL fib` | 4 | 3 |
| Save Fibonacci result (`MOV R4, R0`) | 1 | 1 |
| Second `SVC #0x31` | 1 | 1 |
| **Total overhead** | **8** | **7** |

**Corrected cycles = raw cycle difference - measurement overhead.**

**CPI = corrected cycles / function INSTRET.**

| Implementation | CPU | Raw cycles | Overhead | Corrected cycles |
| :--- | :---: | ---: | ---: | ---: |
| Thumb handwritten | M0 | 40,442 | 8 | 40,434 |
| Thumb handwritten | M0+ | 35,509 | 7 | 35,502 |
| Thumb compiled C | M0 | 26,090 | 8 | 26,082 |
| Thumb compiled C | M0+ | 24,569 | 7 | 24,562 |

All four raw cycle readings were obtained from the project ISS and matched the trace-derived predictions. The course timing model adds one cycle per retired instruction, one per data-memory access, a taken-branch penalty of two cycles on M0 or one on M0+, and one additional cycle for BL. SVC always takes one cycle. These are simulated course-model cycles, not physical hardware measurements.

---
