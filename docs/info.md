## How it works

A registered adder. `a` is the eight dedicated inputs `ui[7:0]`, `b` is the seven bidirectional pins
`uio[6:0]` used as inputs. On every rising clock edge both operands are taken into registers and the sum of
the two operands taken one edge earlier is taken into a third register. So the 9-bit sum of a pair stands
at the outputs two clocks after the pair was applied: its low eight bits on `uo[7:0]`, its carry on `uio[7]`,
the one bidirectional pin the project drives.

The reset `rst_n` is synchronous and active low: one rising edge with `rst_n` low clears the three registers
and the outputs read 0. `ena` and `uio_in[7]` are not used.

The layout was handed in ready-made (a custom GDS): 129 standard cells of the kit's 9-track library
`gf180mcu_fd_sc_mcu9t5v0` (25 of them flip-flops, 19 antenna diodes at the inputs) with their wires on
Metal1 to Metal4, in the outline of one tile. The gate netlist of the layout is `test/tile_netlist.v`.

## How to test

Hold `rst_n` low for at least one clock, then release it. Change `ui[7:0]` and `uio[6:0]` while the clock
is low; two rising edges later read `uo[7:0]` and `uio[7]`: together they are `ui + uio[6:0]`.
For one: `ui = 200`, `uio[6:0] = 100` gives `uo = 44` and `uio[7] = 1` (300 = 256 + 44).

The clock may be anything up to a few megahertz on the demo board (the layout was timed at 50 ns with
the inputs changing at the falling edge; the design itself is static and can be stepped by hand).

`test/board_test.py` runs every pair of operands (32,768) with a reset in the middle on the demo board's
MicroPython firmware and compares each sum; `test/tile_test.tbl` is the same program as a plain table, one
row per half clock; `test/tb.v` is the Verilog bench both were made from.

## External hardware

None.
