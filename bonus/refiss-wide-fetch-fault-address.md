# Refiss reports the wrong address for a second-halfword fetch fault

### Omar Beshir

## Refiss handler

From `csce2303-m0-iss-student-v1.1/refiss-v1.1.html`, lines 1641-1646:

```js
let hw, hw2 = -1;
try {
  hw = rd(pc, 2);
  if (isWide(hw)) { hw2 = rd(pc + 2, 2); if (!isBL(hw, hw2)) return fault('UNDEFINED', pc); }
  else if (!legal16(hw)) return fault('UNDEFINED', pc);
} catch (f) { if (f instanceof Fault) return fault(f.kind, pc); throw f; }
```

## Issue

The handout, section 3, says:

> For an instruction fault, print the address of that instruction; a failed instruction fetch reports the attempted fetch address.

Refiss fetches the second halfword at `pc + 2`, but the fault handler
reports `pc` for either fetch. If the first halfword is readable and
the second is unmapped, the message gives the first halfword's address.

## Example

Set the reset vector to `0x000fffff` so execution starts at
`0x000ffffe`. Put the halfword `0xf000` there. That is the last
halfword in ROM, and the wide-instruction prefix makes Refiss fetch the
next halfword at `0x00100000`, which is unmapped.

- Handout: `FAULT BUS at pc=0x00100000`
- Refiss: `FAULT BUS at pc=0x000ffffe`

Both exit with status `255` before retiring any instruction. The fault
address differs.
