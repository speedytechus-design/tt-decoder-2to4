<!---
This file is used to generate your project datasheet.
-->

## How it works

This is the 2-to-4 decoder from Lab 5 of the Verilog to Digital Chip lab manual (Part 1). The two select inputs A (MSB) and B choose one of four outputs. Both the enable and the outputs are active low:

- E = 0 enables the decoder. The output selected by AB goes LOW and the other three stay HIGH.
- E = 1 disables the decoder and all four outputs are HIGH.

The equations are D0 = (A'B'E')', D1 = (A'BE')', D2 = (AB'E')' and D3 = (ABE')'. The design is purely combinational, so the clock and reset are not used.

| E | A | B | D3 | D2 | D1 | D0 |
|---|---|---|----|----|----|----|
| 0 | 0 | 0 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 | 1 | 1 |
| 1 | x | x | 1 | 1 | 1 | 1 |

## How to test

Set ui[2] (E) low and step ui[0] (A) and ui[1] (B) through 00, 01, 10 and 11. Exactly one of uo[0] to uo[3] goes low each time, in that order. Set E high and all four outputs go high. The cocotb test in test/test.py checks all eight input combinations.

## External hardware

None. Switches on the inputs and LEDs on the outputs are enough to see it work.
