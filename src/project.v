// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 yaronkleinwork

// A registered 8-bit adder behind Tiny Tapeout's ports.
// a = ui_in, b = {0, uio_in[6:0]}; two clocks later the sum's low eight bits stand on uo_out and its carry
// on uio_out[7]. uio[7] is the only bidirectional pin the project drives (uio_oe = 1000_0000); every unused
// output is low. ena and uio_in[7] are not used. The reset is synchronous and active low.
module tt_um_yaronkleinwork_adder8 (
    input  wire       VGND,
    input  wire       VDPWR,
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    wire [8:0] sum;

    tt_um_yaronkleinwork_adder8_core u_adder8 (
        .clk   (clk),
        .rst_n (rst_n),
        .a     (ui_in),
        .b     ({1'b0, uio_in[6:0]}),
        .sum   (sum)
    );

    assign uo_out  = sum[7:0];
    assign uio_out = {sum[8], 7'b0000000};
    assign uio_oe  = 8'b10000000;
endmodule

// A registered 8-bit adder.
// Both inputs and the sum are registered; the reset is synchronous and active low.
module tt_um_yaronkleinwork_adder8_core (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] a,
    input  wire [7:0] b,
    output reg  [8:0] sum
);
    reg [7:0] a_q;
    reg [7:0] b_q;

    always @(posedge clk) begin
        if (!rst_n) begin
            a_q <= 8'd0;
            b_q <= 8'd0;
            sum <= 9'd0;
        end else begin
            a_q <= a;
            b_q <= b;
            sum <= {1'b0, a_q} + {1'b0, b_q};
        end
    end
endmodule
