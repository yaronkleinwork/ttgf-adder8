module tt_um_yaronkleinwork_adder8 (clk,
    ena,
    rst_n,
    ui_in,
    uio_in,
    uio_oe,
    uio_out,
    uo_out);
 input clk;
 input ena;
 input rst_n;
 input [7:0] ui_in;
 input [7:0] uio_in;
 output [7:0] uio_oe;
 output [7:0] uio_out;
 output [7:0] uo_out;

 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire net;
 wire net1;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire \u_adder8.a_q[0] ;
 wire \u_adder8.a_q[1] ;
 wire \u_adder8.a_q[2] ;
 wire \u_adder8.a_q[3] ;
 wire \u_adder8.a_q[4] ;
 wire \u_adder8.a_q[5] ;
 wire \u_adder8.a_q[6] ;
 wire \u_adder8.a_q[7] ;
 wire \u_adder8.b_q[0] ;
 wire \u_adder8.b_q[1] ;
 wire \u_adder8.b_q[2] ;
 wire \u_adder8.b_q[3] ;
 wire \u_adder8.b_q[4] ;
 wire \u_adder8.b_q[5] ;
 wire \u_adder8.b_q[6] ;
 wire \u_adder8.b_q[7] ;
 wire ctsnet_1_0_clk;
 wire ctsnet_1_1_clk;
 wire ctsnet_2_0_clk;

 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0053_ (.I(net),
    .Z(uio_out[0]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0053__1 (.ZN(net));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0054_ (.I(net1),
    .Z(uio_out[1]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0054__2 (.ZN(net1));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0055_ (.I(net2),
    .Z(uio_out[2]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0055__3 (.ZN(net2));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0056_ (.I(net3),
    .Z(uio_out[3]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0056__4 (.ZN(net3));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0057_ (.I(net4),
    .Z(uio_out[4]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0057__5 (.ZN(net4));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0058_ (.I(net5),
    .Z(uio_out[5]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0058__6 (.ZN(net5));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0059_ (.I(net6),
    .Z(uio_out[6]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0059__7 (.ZN(net6));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0060_ (.I(net7),
    .Z(uio_oe[0]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0060__8 (.ZN(net7));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0061_ (.I(net8),
    .Z(uio_oe[1]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0061__9 (.ZN(net8));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0062_ (.I(net9),
    .Z(uio_oe[2]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0062__10 (.ZN(net9));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0063_ (.I(net10),
    .Z(uio_oe[3]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0063__11 (.ZN(net10));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0064_ (.I(net11),
    .Z(uio_oe[4]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0064__12 (.ZN(net11));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0065_ (.I(net12),
    .Z(uio_oe[5]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0065__13 (.ZN(net12));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0066_ (.I(net13),
    .Z(uio_oe[6]));
 gf180mcu_fd_sc_mcu9t5v0__tiel _0066__14 (.ZN(net13));
 gf180mcu_fd_sc_mcu9t5v0__buf_2 _0067_ (.I(net15),
    .Z(uio_oe[7]));
 gf180mcu_fd_sc_mcu9t5v0__tieh _0067__16 (.Z(net15));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0070_ (.A1(\u_adder8.a_q[0] ),
    .A2(\u_adder8.b_q[0] ),
    .Z(_0002_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0071_ (.A1(rst_n),
    .A2(_0002_),
    .Z(_0003_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0072_ (.A1(\u_adder8.a_q[0] ),
    .A2(\u_adder8.b_q[0] ),
    .Z(_0004_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0073_ (.A1(\u_adder8.a_q[1] ),
    .A2(\u_adder8.b_q[1] ),
    .Z(_0005_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0074_ (.A1(_0004_),
    .A2(_0005_),
    .Z(_0006_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0075_ (.A1(rst_n),
    .A2(_0006_),
    .Z(_0007_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _0076_ (.A1(\u_adder8.a_q[1] ),
    .A2(\u_adder8.b_q[1] ),
    .B1(_0004_),
    .B2(_0005_),
    .ZN(_0008_));
 gf180mcu_fd_sc_mcu9t5v0__clkinv_2 _0077_ (.I(_0008_),
    .ZN(_0009_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0078_ (.A1(\u_adder8.a_q[2] ),
    .A2(\u_adder8.b_q[2] ),
    .Z(_0010_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0079_ (.A1(_0009_),
    .A2(_0010_),
    .Z(_0011_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0080_ (.A1(rst_n),
    .A2(_0011_),
    .Z(_0012_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _0081_ (.A1(\u_adder8.a_q[2] ),
    .A2(\u_adder8.b_q[2] ),
    .B1(_0009_),
    .B2(_0010_),
    .ZN(_0013_));
 gf180mcu_fd_sc_mcu9t5v0__xnor2_2 _0082_ (.A1(\u_adder8.a_q[3] ),
    .A2(\u_adder8.b_q[3] ),
    .ZN(_0014_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0083_ (.A1(_0013_),
    .A2(_0014_),
    .Z(_0015_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0084_ (.A1(rst_n),
    .A2(_0015_),
    .Z(_0016_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _0085_ (.A1(\u_adder8.a_q[3] ),
    .A2(\u_adder8.b_q[3] ),
    .ZN(_0017_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _0086_ (.A1(_0013_),
    .A2(_0014_),
    .B(_0017_),
    .ZN(_0018_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0087_ (.A1(\u_adder8.a_q[4] ),
    .A2(\u_adder8.b_q[4] ),
    .Z(_0019_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0088_ (.A1(_0018_),
    .A2(_0019_),
    .Z(_0020_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0089_ (.A1(rst_n),
    .A2(_0020_),
    .Z(_0021_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _0090_ (.A1(\u_adder8.a_q[4] ),
    .A2(\u_adder8.b_q[4] ),
    .B1(_0018_),
    .B2(_0019_),
    .ZN(_0022_));
 gf180mcu_fd_sc_mcu9t5v0__xnor2_2 _0091_ (.A1(\u_adder8.a_q[5] ),
    .A2(\u_adder8.b_q[5] ),
    .ZN(_0023_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0092_ (.A1(_0022_),
    .A2(_0023_),
    .Z(_0024_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0093_ (.A1(rst_n),
    .A2(_0024_),
    .Z(_0025_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _0094_ (.A1(\u_adder8.a_q[5] ),
    .A2(\u_adder8.b_q[5] ),
    .ZN(_0026_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _0095_ (.A1(_0022_),
    .A2(_0023_),
    .B(_0026_),
    .ZN(_0027_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0096_ (.A1(\u_adder8.a_q[6] ),
    .A2(\u_adder8.b_q[6] ),
    .Z(_0028_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0097_ (.A1(_0027_),
    .A2(_0028_),
    .Z(_0029_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0098_ (.A1(rst_n),
    .A2(_0029_),
    .Z(_0030_));
 gf180mcu_fd_sc_mcu9t5v0__aoi22_2 _0099_ (.A1(\u_adder8.a_q[6] ),
    .A2(\u_adder8.b_q[6] ),
    .B1(_0027_),
    .B2(_0028_),
    .ZN(_0031_));
 gf180mcu_fd_sc_mcu9t5v0__xnor2_2 _0100_ (.A1(\u_adder8.a_q[7] ),
    .A2(\u_adder8.b_q[7] ),
    .ZN(_0032_));
 gf180mcu_fd_sc_mcu9t5v0__xor2_2 _0101_ (.A1(_0031_),
    .A2(_0032_),
    .Z(_0033_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0102_ (.A1(rst_n),
    .A2(_0033_),
    .Z(_0034_));
 gf180mcu_fd_sc_mcu9t5v0__nand2_2 _0103_ (.A1(\u_adder8.a_q[7] ),
    .A2(\u_adder8.b_q[7] ),
    .ZN(_0035_));
 gf180mcu_fd_sc_mcu9t5v0__oai21_2 _0104_ (.A1(_0031_),
    .A2(_0032_),
    .B(_0035_),
    .ZN(_0036_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0105_ (.A1(rst_n),
    .A2(_0036_),
    .Z(_0037_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0106_ (.A1(ui_in[0]),
    .A2(rst_n),
    .Z(_0038_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0107_ (.A1(ui_in[1]),
    .A2(rst_n),
    .Z(_0039_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0108_ (.A1(ui_in[2]),
    .A2(rst_n),
    .Z(_0040_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0109_ (.A1(ui_in[3]),
    .A2(rst_n),
    .Z(_0041_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0110_ (.A1(ui_in[4]),
    .A2(rst_n),
    .Z(_0042_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0111_ (.A1(ui_in[5]),
    .A2(rst_n),
    .Z(_0043_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0112_ (.A1(ui_in[6]),
    .A2(rst_n),
    .Z(_0044_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0113_ (.A1(ui_in[7]),
    .A2(rst_n),
    .Z(_0045_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0114_ (.A1(uio_in[0]),
    .A2(rst_n),
    .Z(_0046_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0115_ (.A1(uio_in[1]),
    .A2(rst_n),
    .Z(_0047_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0116_ (.A1(uio_in[2]),
    .A2(rst_n),
    .Z(_0048_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0117_ (.A1(uio_in[3]),
    .A2(rst_n),
    .Z(_0049_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0118_ (.A1(uio_in[4]),
    .A2(rst_n),
    .Z(_0050_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0119_ (.A1(uio_in[5]),
    .A2(rst_n),
    .Z(_0051_));
 gf180mcu_fd_sc_mcu9t5v0__and2_2 _0120_ (.A1(uio_in[6]),
    .A2(rst_n),
    .Z(_0052_));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_clk (.I(clk));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ena (.I(ena));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_rst_n (.I(rst_n));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_0 (.I(ui_in[0]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_1 (.I(ui_in[1]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_2 (.I(ui_in[2]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_3 (.I(ui_in[3]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_4 (.I(ui_in[4]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_5 (.I(ui_in[5]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_6 (.I(ui_in[6]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_ui_in_7 (.I(ui_in[7]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_0 (.I(uio_in[0]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_1 (.I(uio_in[1]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_2 (.I(uio_in[2]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_3 (.I(uio_in[3]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_4 (.I(uio_in[4]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_5 (.I(uio_in[5]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_6 (.I(uio_in[6]));
 gf180mcu_fd_sc_mcu9t5v0__antenna diode_uio_in_7 (.I(uio_in[7]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[0]  (.CLK(ctsnet_1_1_clk),
    .D(_0038_),
    .Q(\u_adder8.a_q[0] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[1]  (.CLK(ctsnet_1_1_clk),
    .D(_0039_),
    .Q(\u_adder8.a_q[1] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[2]  (.CLK(ctsnet_1_1_clk),
    .D(_0040_),
    .Q(\u_adder8.a_q[2] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[3]  (.CLK(ctsnet_1_1_clk),
    .D(_0041_),
    .Q(\u_adder8.a_q[3] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[4]  (.CLK(ctsnet_1_1_clk),
    .D(_0042_),
    .Q(\u_adder8.a_q[4] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[5]  (.CLK(ctsnet_1_1_clk),
    .D(_0043_),
    .Q(\u_adder8.a_q[5] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[6]  (.CLK(ctsnet_1_0_clk),
    .D(_0044_),
    .Q(\u_adder8.a_q[6] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.a_q_reg[7]  (.CLK(ctsnet_1_0_clk),
    .D(_0045_),
    .Q(\u_adder8.a_q[7] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[0]  (.CLK(ctsnet_1_1_clk),
    .D(_0046_),
    .Q(\u_adder8.b_q[0] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[1]  (.CLK(ctsnet_1_1_clk),
    .D(_0047_),
    .Q(\u_adder8.b_q[1] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[2]  (.CLK(ctsnet_1_1_clk),
    .D(_0048_),
    .Q(\u_adder8.b_q[2] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[3]  (.CLK(ctsnet_1_1_clk),
    .D(_0049_),
    .Q(\u_adder8.b_q[3] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[4]  (.CLK(ctsnet_1_0_clk),
    .D(_0050_),
    .Q(\u_adder8.b_q[4] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[5]  (.CLK(ctsnet_1_1_clk),
    .D(_0051_),
    .Q(\u_adder8.b_q[5] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[6]  (.CLK(ctsnet_1_0_clk),
    .D(_0052_),
    .Q(\u_adder8.b_q[6] ));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.b_q_reg[7]  (.CLK(ctsnet_1_0_clk),
    .D(net14),
    .Q(\u_adder8.b_q[7] ));
 gf180mcu_fd_sc_mcu9t5v0__tiel \u_adder8.b_q_reg[7]_15  (.ZN(net14));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[0]  (.CLK(ctsnet_1_1_clk),
    .D(_0003_),
    .Q(uo_out[0]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[1]  (.CLK(ctsnet_1_0_clk),
    .D(_0007_),
    .Q(uo_out[1]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[2]  (.CLK(ctsnet_1_0_clk),
    .D(_0012_),
    .Q(uo_out[2]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[3]  (.CLK(ctsnet_1_0_clk),
    .D(_0016_),
    .Q(uo_out[3]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[4]  (.CLK(ctsnet_1_0_clk),
    .D(_0021_),
    .Q(uo_out[4]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[5]  (.CLK(ctsnet_1_0_clk),
    .D(_0025_),
    .Q(uo_out[5]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[6]  (.CLK(ctsnet_1_0_clk),
    .D(_0030_),
    .Q(uo_out[6]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[7]  (.CLK(ctsnet_1_0_clk),
    .D(_0034_),
    .Q(uo_out[7]));
 gf180mcu_fd_sc_mcu9t5v0__dffq_2 \u_adder8.sum_reg[8]  (.CLK(ctsnet_1_0_clk),
    .D(_0037_),
    .Q(uio_out[7]));
 gf180mcu_fd_sc_mcu9t5v0__clkbuf_12 ctsbuf_1_0_clk (.I(ctsnet_2_0_clk),
    .Z(ctsnet_1_0_clk));
 gf180mcu_fd_sc_mcu9t5v0__clkbuf_12 ctsbuf_1_1_clk (.I(ctsnet_2_0_clk),
    .Z(ctsnet_1_1_clk));
 gf180mcu_fd_sc_mcu9t5v0__clkbuf_8 ctsbuf_2_0_clk (.I(clk),
    .Z(ctsnet_2_0_clk));
endmodule
