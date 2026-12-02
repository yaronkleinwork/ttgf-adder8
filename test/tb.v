// Bench of the tile. It drives the tile's pins and prints them. It holds no expected values: the lines the
// source prints are the expected ones for every netlist.
//   every pair of the 8-bit operand (ui_in) and the 7-bit operand (uio_in[6:0]): 32,768 pairs, in the order
//   ui_in 0..255 (outer), uio_in[6:0] 0..127 (inner), with a reset of four clocks in the middle (after ui_in = 127).
// The clock has `PERIOD_NS (50). ui_in, uio_in and rst_n change at the falling edge. ena is 1, as on the
// shuttle. uio_in[7] is not used by the tile (on the chip that pin is the tile's own output): the bench drives
// it with a bit that changes often, so that an effect of it would show. The outputs are printed 2 ns before
// the next rising edge, every clock from the second edge under reset on. Only lines that begin with `OUT `
// are outputs; the `TB ` line is a count the bench made.
// Macros: DUT (default tt_um_yaronkleinwork_adder8), PERIOD_NS, SDF_FILE (annotate delays on SDF_SCOPE, default the instance `dut`),
//         TABLE_OUT (also print one `ROW ` line per half clock, 1 ns before its end: the pins driven and the
//         pins read; the test program tile_test.tbl is made of them).
`timescale 1ns/1ps
`ifndef DUT
`define DUT tt_um_yaronkleinwork_adder8
`endif
`ifndef PERIOD_NS
`define PERIOD_NS 50.0
`endif
`ifndef SDF_SCOPE
`define SDF_SCOPE dut
`endif

module tb;
    reg        clk = 1'b0;
    reg        rst_n = 1'b0;
    reg        ena = 1'b1;
    reg  [7:0] ui_in = 8'd0;
    reg  [7:0] uio_in = 8'd0;
    wire [7:0] uo_out;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

    `DUT dut (.ui_in(ui_in), .uo_out(uo_out), .uio_in(uio_in), .uio_out(uio_out), .uio_oe(uio_oe),
              .ena(ena), .clk(clk), .rst_n(rst_n));

    reg run = 1'b1;
    always #(`PERIOD_NS/2.0) if (run) clk = ~clk;

    integer edges = 0;          // rising edges so far
    integer lines = 0;          // OUT lines printed
    integer i, j;

    always @(posedge clk) begin
        edges = edges + 1;
        if (edges >= 2) begin
            #(`PERIOD_NS - 2.0);
            $display("OUT uo_out=%h uio_out=%h uio_oe=%h", uo_out, uio_out, uio_oe);
            lines = lines + 1;
        end
    end

`ifdef TABLE_OUT
    always @(clk) begin
        #(`PERIOD_NS/2.0 - 1.0);
        $display("ROW clk=%b rst_n=%b ena=%b ui_in=%h uio_in=%h uo_out=%h uio_out=%h uio_oe=%h",
                 clk, rst_n, ena, ui_in, uio_in, uo_out, uio_out, uio_oe);
    end
`endif

    initial begin
`ifdef SDF_FILE
        $sdf_annotate(`SDF_FILE, `SDF_SCOPE);
`endif
        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 128; j = j + 1) begin
                @(negedge clk);
                ui_in = i;
                uio_in = {i[0] ^ j[3], j[6:0]};
            end
            if (i == 127) begin
                // a reset in the middle
                @(negedge clk); rst_n = 1'b0;
                repeat (3) @(negedge clk);
                rst_n = 1'b1;
            end
        end
        repeat (4) @(negedge clk);
        @(posedge clk);
        #(`PERIOD_NS - 0.5);
        run = 1'b0;
        $display("TB lines=%0d", lines);
        $finish;
    end
endmodule
