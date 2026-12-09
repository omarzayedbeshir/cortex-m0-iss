# Popcount32 bonus results

Measured on Cortex-M0 with GNU Arm GCC 10.2.1 at `-O2`.

| Input | Handwritten Thumb instructions | GCC instructions |
| --- | ---: | ---: |
| `0x00000000` | 4 | 5 |
| `0x80000000` | 9 | 166 |
| `0xFFFFFFFF` | 133 | 166 |

**Function size** — 18 bytes for handwritten Thumb, 22 bytes for GCC.

I assembled both versions and ran `arm-none-eabi-nm -S` on the object files.
The second column on the `popcount32` line gives the function size in hex.
I counted the instructions executed inside `popcount32` using the simulator trace.
