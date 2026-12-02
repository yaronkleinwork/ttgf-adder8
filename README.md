![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# Registered 8-bit adder (Tiny Tapeout, GF180MCU, custom layout)

- [Read the documentation for the project](docs/info.md)

A one-tile project for Tiny Tapeout's GF180MCU shuttle, handed in as a ready-made layout:

| File | What |
|---|---|
| `gds/tt_um_yaronkleinwork_adder8.gds` | the layout, top cell `tt_um_yaronkleinwork_adder8` |
| `lef/tt_um_yaronkleinwork_adder8.lef` | its cell description: the outline, the 43 pins, the supply stripes `VDPWR` and `VGND` |
| `src/project.v` | the Verilog of the design (the top with the shuttle's ports, and the adder) |
| `info.yaml`, `docs/info.md` | the project's description and pinout |
| `test/` | the bench, the test program as a table and as a script for the demo board, the gate netlist of the layout |

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that aims to make it easier and cheaper than ever to get your digital
designs manufactured on a real chip. To learn more and get started, visit https://tinytapeout.com.
