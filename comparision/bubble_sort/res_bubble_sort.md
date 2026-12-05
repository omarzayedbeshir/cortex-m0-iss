
## Measurement

To measure only the target functions (`count_chars` and `bubble_sort`) without startup or I/O overhead, we collected our stats as follows:

* **Code Size (`.text`):** Checked using assembler/linker commands (`size` / `objdump`) for our hand-written assembly files, and taken directly from Compiler Explorer for the `-O2` C code.
* **Instruction Count:** Measured using **RARS** for RV32I and **`refiss`** for Thumb. For our simulator (`iss.py`), we generated execution traces and counted the instructions, which matched `refiss` identically.
* **Cycles & CPI (M0 & M0+):** Taken from **`refiss`** and verified in our simulator using our cycle-counting extension (`svc #0x31`). For `Thumb C`, we ran two `.dump` files (one with the function call and one without it) and subtracted the difference (plus `bl` overhead) to get the exact function cycles.


##  `bubble_sort` Performance Comparison

* **Input:** `n = 20`, `arr = [42, -5, 17, 0, 99, 8, -23, 64, 11, 3, 88, -1, 27, 50, 14, -12, 73, 5, 31, 19]`
* **Expected Result:** `[-23, -12, -5, -1, 0, 3, 5, 8, 11, 14, 17, 19, 27, 31, 42, 50, 64, 73, 88, 99]`

| Metric | Thumb Hand (`iss.py` / `refiss`) | Thumb C (`iss.py` / `refiss`) | RV32I Hand (`RARS`) | RV32I C (`RARS`) |
| :--- | :---: | :---: | :---: | :---: |
| **Input** | 20 words | 20 words | 20 words | 20 words |
| **Expected result** | Sorted array | Sorted array | Sorted array | Sorted array |
| **Code size (bytes)** | 42 (`0x2A`) | 40 (`0x28`) | 96 (`0x60`) | 60 (`0x3C`) |
| **Executed instructions** | 2046 / 2046 | 1591 / 1591 | 1634 | 1191 |
| **M0 cycles** | 3272 / 3272 | 2735 / 2735 | — | — |
| **M0 CPI** | 1.599 / 1.599 | 1.719 / 1.719 | — | — |
| **M0+ cycles** | 2941 / 2941 | 2444 / 2444 | — | — |
| **M0+ CPI** | 1.437 / 1.437 | 1.536 / 1.536 | — | — |

### Key Takeaways (`bubble_sort`)

* **Hand-Written vs. C (`-O2`):** C beat our hand-written code by **455 instructions** on Thumb (`1,591` vs. `2,046`) and **443 instructions** on RV32I (`1,191` vs. `1,634`) because `-O2` incremented pointers directly in the inner loop instead of recalculating array index offsets every time.
* **Cycles vs. CPI:** Even though `Thumb C` had a higher CPI than `Thumb Hand` (`1.719` vs. `1.599` on M0) since 2-cycle `ldr`/`str` memory instructions made up a bigger part of its shorter instruction count, `Thumb C` still finished **537 cycles faster** on M0 (`2,735` vs. `3,272`) and **497 cycles faster** on M0+ (`2,444` vs. `2,941`).
* **Thumb vs. RV32I:** Thumb kept a much smaller code size (`40–42` bytes vs. `60–96` bytes), while RV32I executed about **400 fewer instructions** (`1,634` vs. `2,046` for hand; `1,191` vs. `1,591` for C) because RV32I combines compare-and-branch into one instruction (`blt`/`bge`).
* **M0 vs. M0+:** Cortex-M0+ saved **331 cycles** on `Thumb Hand` (`3,272` $\rightarrow$ `2,941`) and **291 cycles** on `Thumb C` (`2,735` $\rightarrow$ `2,444`), lowering CPI from `1.599` to `1.437` (hand) and `1.719` to `1.536` (C).