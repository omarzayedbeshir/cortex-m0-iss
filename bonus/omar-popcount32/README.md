# Compare function sizes

Run from the repository root.

```sh
arm-none-eabi-as -mcpu=cortex-m0 -mthumb bonus/omar-popcount32/omar_popcount32_gcc_o2.s -o /tmp/popcount-gcc.o
arm-none-eabi-as -mcpu=cortex-m0 -mthumb bonus/omar-popcount32/omar_popcount32_thumb.s -o /tmp/popcount-thumb.o
arm-none-eabi-nm -S /tmp/popcount-gcc.o /tmp/popcount-thumb.o
```

The second column for `popcount32` is its size in hex bytes.
