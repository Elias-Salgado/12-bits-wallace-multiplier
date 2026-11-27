<!---
This file is used to generate the project's documentation page.
-->

## How it works

A 12x12-bit unsigned combinational multiplier with a Wallace tree
reduction structure (99 full adders, 11 half adders, 5 stages) and a
final two-row adder. Operands A and B are stored in registers, and the
24-bit product is registered at the output. Since the chip has only
8 input pins and 8 output pins, data is transferred byte by byte.

**Write operation** (`ui_in` = data, `uio[0]` = WR, `uio[2:1]` = WADDR).
Data is captured on the rising edge of WR:

| WADDR | Operation |
|---|---|
| 0 | `A[7:0]  = ui_in` |
| 1 | `A[11:8] = ui_in[3:0]`, `B[3:0] = ui_in[7:4]` |
| 2 | `B[11:4] = ui_in` |

**Read operation** (`uio[4:3]` = RSEL, result available at `uo_out`):

| RSEL | uo_out |
|---|---|
| 0 | `P[7:0]` |
| 1 | `P[15:8]` |
| 2 | `P[23:16]` |
| 3 | 0 |

The product is valid 2 clock cycles after the last write operation.

## How to test

1. Reset the design (`rst_n` = 0 for a few clock cycles).
2. Write the 3 bytes (WADDR 0, 1, 2), each with a pulse on WR
   (at least 1 clock cycle).
3. Wait 2 clock cycles.
4. Set RSEL to 0, 1, and 2 sequentially and read the 3 bytes
   of the product.

## External hardware

None required. A microcontroller (the Tiny Tapeout board includes
an RP2040) can be used to control the pins.
