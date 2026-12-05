## Measurement

To measure only the target functions (`count_chars` and `bubble_sort`) without startup or I/O overhead, we collected our stats as follows:

* **Code Size (`.text`):** Checked using assembler/linker commands (`size` / `objdump`) for our hand-written assembly files, and taken directly from Compiler Explorer for the `-O2` C code.
* **Instruction Count:** Measured using **RARS** for RV32I and **`refiss`** for Thumb. For our simulator (`iss.py`), we generated execution traces and counted the instructions, which matched `refiss` identically.
* **Cycles & CPI (M0 & M0+):** Taken from **`refiss`** and verified in our simulator using our cycle-counting extension (`svc #0x31`). For `Thumb C`, we ran two `.dump` files (one with the function call and one without it) and subtracted the difference (plus `bl` overhead) to get the exact function cycles.



##  `count_chars` Performance Comparison

* **Input:** `"Hello world\n"` *(Note: We pressed Enter in all versions so `\n` is at the end of the input, and we excluded it from the count).*
* **Expected Result:** `11`

| Metric | Thumb Hand (`iss.py` / `refiss`) | Thumb C (`iss.py` / `refiss`) | RV32I Hand (`RARS`) | RV32I C (`RARS`) |
| :--- | :---: | :---: | :---: | :---: |
| **Input** | `"Hello world\n"` | `"Hello world\n"` | `"Hello world\n"` | `"Hello world\n"` |
| **Expected result** | 11 | 11 | 11 | 11 |
| **Code size (bytes)** | 26 (`0x1A`) | 28 (`0x1C`) | 55 (`0x37`) | 48 (`0x30`) |
| **Executed instructions** | 98 / 98 | 74 / 74 | 88 | 62 |
| **M0 cycles** | 138 / 138 | 112 / 112 | — | — |
| **M0 CPI** | 1.408 / 1.408 | 1.514 / 1.514 | — | — |
| **M0+ cycles** | 125 / 125 | 99 / 99 | — | — |
| **M0+ CPI** | 1.276 / 1.276 | 1.338 / 1.338 | — | — |

### Key Takeaways (`count_chars`)

* **Hand-Written vs. C (`-O2`):** C executed fewer instructions than our hand-written code (`74` vs. `98` on Thumb; `62` vs. `88` on RV32I) because `-O2` structured the loop with a single conditional branch at the end instead of extra jumps. On Thumb, C was faster by **26 cycles** on both cores (`112` vs. `138` on M0; `99` vs. `125` on M0+).
* **Thumb vs. RV32I:** Thumb code size was about half the size of RV32I (`26–28` bytes vs. `48–55` bytes) due to 16-bit instructions. However, RV32I used fewer instructions (`88` vs. `98` for hand; `62` vs. `74` for C) because its 3-operand instructions avoid extra `mov` instructions.
* **M0 vs. M0+:** Cortex-M0+ saved **13 cycles** on both Thumb versions (`138` $\rightarrow$ `125` for hand; `112` $\rightarrow$ `99` for C), dropping CPI from `1.408` to `1.276` (hand) and `1.514` to `1.338` (C) because taken branches cost 1 fewer cycle on M0+.
