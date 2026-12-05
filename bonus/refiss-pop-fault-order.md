# Refiss POP checks the return address before earlier stack reads

### Omar Beshir

## Refiss handler

From `csce2303-m0-iss-student-v1.1/refiss-v1.1.html`, lines 1678-1683:

```js
} else if ((hw & 0xFF00) === 0xBD00) {           // POP {..., pc}
  const target = rd((core.SP + 4 * popcount8(hw & 0xFF)) >>> 0, 4);
  if (!(target & 1)) return fault('INVSTATE', pc);
}
bus.skipFetches = hw2 >= 0 ? 2 : 1;
core.executeInstruction();
```

## Issue

The handout, section 3, specifies `BUS` for an access to unmapped memory
and `INVSTATE` for a POP to an address with bit 0 clear.

The POP handler reads the low registers in order and then reads the word
for `pc` (lines 1090-1104). Refiss checks that last word before calling the
handler, so an even return address can hide an earlier unmapped stack read.

## Example

Set the initial `sp` to `0x1ffffffc` and leave the first word of RAM
(`0x20000000`) at zero. Execute this instruction at `0x00000100`:

```asm
pop   {r0, pc}
```

The word for `r0` is at `0x1ffffffc`, which is unmapped. The word for
`pc` is at `0x20000000` and contains zero.

- Expected: `FAULT BUS at pc=0x00000100`
- Refiss: `FAULT INVSTATE at pc=0x00000100`

Both exit with status `255`, but the fault type differs.
