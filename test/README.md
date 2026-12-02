# Tests of tt_um_yaronkleinwork_adder8

| File | What |
|---|---|
| `tb.v` | the bench: drives the tile's pins and prints them (`OUT ` lines); it holds no expected values. Every pair of the 8-bit and the 7-bit operand, a reset in the middle |
| `tile_test.tbl` | the same program as a plain table: one row per half clock with the pins to set and the pins to read |
| `board_test.py` | the same program for the demo board's MicroPython firmware; on a PC it replays the table |
| `tile_netlist.v` | the gate netlist of the layout (cells of `gf180mcu_fd_sc_mcu9t5v0`), without supply pins |
| `tile.sdc` | the constraints the layout was timed with |

The source in Icarus Verilog:

    iverilog -g2005 -DDUT=tt_um_yaronkleinwork_adder8 -o tb.vvp -s tb tb.v ../src/project.v && vvp -n tb.vvp | grep -c '^OUT '

(32,780 lines.) With `-DTABLE_OUT` the bench also prints the table's rows. The netlist needs the kit's
Verilog models of the cells (`gf180mcu_fd_sc_mcu9t5v0.v` and its `primitives.v`) beside it in place of `project.v`.

The table against the board's script, on a PC: `python3 board_test.py tile_test.tbl`.
