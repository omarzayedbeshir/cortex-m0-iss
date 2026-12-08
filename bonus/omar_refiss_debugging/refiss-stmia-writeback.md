# Refiss STMIA writeback differs from the handout

### Omar Beshir

## Refiss handler

From `csce2303-m0-iss-student-v1.1/refiss-v1.1.html`, lines 1193-1208:

```js
// STMIA
else if (opcode >> 11 === 0b11000) {
    const Rn = (opcode >> 8) & 0x7;
    const registers = opcode & 0xff;
    let address = this.registers[Rn];
    for (let i = 0; i < 8; i++) {
        if (registers & (1 << i)) {
            this.writeUint32(address, this.registers[i]);
            address += 4;
            deltaCycles++;
        }
    }
    // Write back
    if (!(registers & (1 << Rn))) {
        this.registers[Rn] = address;
    }
}
```

## Issue

The handout, section 4, point 8, says:

> LDM writes back unless the base register is in the list. **STM always writes back.**

Refiss does the opposite for STM: it skips writeback when `Rn` is in the
register list.

## Example

```asm
ldr   r0, =0x20000000
movs  r1, #0x2a
stmia r0!, {r0, r1}
```

Both store the original base at `[0x20000000]`, but afterward:

- Handout: `r0 = 0x20000008`
- Refiss: `r0 = 0x20000000`

So the pasted test exits `0` under the handout and `2` under refiss.
