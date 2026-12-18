// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 17 19:15:15 2026
// Host        : <host> running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -sdf_anno true -force
//               results/runs/P1_hybrid_64_L-_rebuilt_T5.0_S1/post_route.v
// Design      : top_hybrid_64
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "15400ee7" *) 
(* NotValidForBitStream *)
module top_hybrid_64
   (clk,
    x_in,
    y_out);
  input clk;
  input [63:0]x_in;
  output [6:0]y_out;

  wire clk;
  wire \dut/c100 ;
  wire \dut/c102 ;
  wire \dut/c106 ;
  wire \dut/c108 ;
  wire \dut/c110 ;
  wire \dut/c114 ;
  wire \dut/c116 ;
  wire \dut/c118 ;
  wire \dut/c120 ;
  wire \dut/c122 ;
  wire \dut/c86 ;
  wire \dut/c88 ;
  wire \dut/c90 ;
  wire \dut/c94 ;
  wire \dut/c98 ;
  wire \dut/k62 ;
  wire \dut/k65 ;
  wire \dut/k68 ;
  wire \dut/o15 ;
  wire \dut/o18 ;
  wire \dut/o21 ;
  wire \dut/o27 ;
  wire \dut/o3 ;
  wire \dut/o30 ;
  wire \dut/o33 ;
  wire \dut/o36 ;
  wire \dut/o39 ;
  wire \dut/o42 ;
  wire \dut/o45 ;
  wire \dut/o51 ;
  wire \dut/o54 ;
  wire \dut/o57 ;
  wire \dut/o6 ;
  wire \dut/o60 ;
  wire \dut/o63 ;
  wire \dut/o66 ;
  wire \dut/o69 ;
  wire \dut/o72 ;
  wire \dut/o75 ;
  wire \dut/o78 ;
  wire \dut/o81 ;
  wire \dut/o9 ;
  wire [4:0]\dut/opa ;
  wire [2:0]\dut/opb ;
  wire \dut/s1 ;
  wire \dut/s10 ;
  wire \dut/s101 ;
  wire \dut/s103 ;
  wire \dut/s107 ;
  wire \dut/s109 ;
  wire \dut/s111 ;
  wire \dut/s113 ;
  wire \dut/s119 ;
  wire \dut/s121 ;
  wire \dut/s13 ;
  wire \dut/s16 ;
  wire \dut/s19 ;
  wire \dut/s22 ;
  wire \dut/s25 ;
  wire \dut/s28 ;
  wire \dut/s31 ;
  wire \dut/s34 ;
  wire \dut/s37 ;
  wire \dut/s4 ;
  wire \dut/s40 ;
  wire \dut/s43 ;
  wire \dut/s46 ;
  wire \dut/s49 ;
  wire \dut/s52 ;
  wire \dut/s55 ;
  wire \dut/s67 ;
  wire \dut/s7 ;
  wire \dut/s70 ;
  wire \dut/s73 ;
  wire \dut/s76 ;
  wire \dut/s79 ;
  wire \dut/s82 ;
  wire \dut/s87 ;
  wire \dut/s89 ;
  wire \dut/s91 ;
  wire \dut/s93 ;
  wire \dut/s97 ;
  wire \dut/s99 ;
  wire \dut/u_c60/s1 ;
  wire \dut/u_c63/s1 ;
  wire \dut/u_c66/s1 ;
  wire \dut/u_c69/s1 ;
  wire \dut/u_c72/s1 ;
  wire [63:0]x_in;
  wire [63:0]x_q;
  wire [6:0]y;
  wire [6:0]y_out;
  wire \y_out[1]_i_13_n_0 ;
  wire \y_out[1]_i_14_n_0 ;
  wire \y_out[1]_i_15_n_0 ;
  wire \y_out[1]_i_16_n_0 ;
  wire \y_out[1]_i_21_n_0 ;
  wire \y_out[1]_i_22_n_0 ;
  wire \y_out[1]_i_26_n_0 ;
  wire \y_out[1]_i_30_n_0 ;
  wire \y_out[1]_i_31_n_0 ;
  wire \y_out[1]_i_42_n_0 ;
  wire \y_out[1]_i_43_n_0 ;
  wire \y_out[1]_i_44_n_0 ;
  wire \y_out[1]_i_45_n_0 ;
  wire \y_out[1]_i_46_n_0 ;
  wire \y_out[1]_i_51_n_0 ;
  wire \y_out[1]_i_52_n_0 ;
  wire \y_out[1]_i_54_n_0 ;
  wire \y_out[1]_i_55_n_0 ;
  wire \y_out[1]_i_56_n_0 ;
  wire \y_out[1]_i_7_n_0 ;
  wire \y_out[2]_i_2_n_0 ;
  wire \y_out[3]_i_10_n_0 ;
  wire \y_out[3]_i_13_n_0 ;
  wire \y_out[3]_i_14_n_0 ;
  wire \y_out[3]_i_15_n_0 ;
  wire \y_out[3]_i_16_n_0 ;
  wire \y_out[3]_i_5_n_0 ;
  wire \y_out[6]_i_35_n_0 ;
  wire \y_out[6]_i_36_n_0 ;
  wire \y_out[6]_i_38_n_0 ;
  wire \y_out[6]_i_39_n_0 ;
  wire \y_out[6]_i_46_n_0 ;
  wire \y_out[6]_i_47_n_0 ;
  wire \y_out[6]_i_6_n_0 ;

initial begin
 $sdf_annotate("post_route.sdf",,,,"tool_control");
end
  FDRE \x_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[0]),
        .Q(x_q[0]),
        .R(1'b0));
  FDRE \x_q_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[10]),
        .Q(x_q[10]),
        .R(1'b0));
  FDRE \x_q_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[11]),
        .Q(x_q[11]),
        .R(1'b0));
  FDRE \x_q_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[12]),
        .Q(x_q[12]),
        .R(1'b0));
  FDRE \x_q_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[13]),
        .Q(x_q[13]),
        .R(1'b0));
  FDRE \x_q_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[14]),
        .Q(x_q[14]),
        .R(1'b0));
  FDRE \x_q_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[15]),
        .Q(x_q[15]),
        .R(1'b0));
  FDRE \x_q_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[16]),
        .Q(x_q[16]),
        .R(1'b0));
  FDRE \x_q_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[17]),
        .Q(x_q[17]),
        .R(1'b0));
  FDRE \x_q_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[18]),
        .Q(x_q[18]),
        .R(1'b0));
  FDRE \x_q_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[19]),
        .Q(x_q[19]),
        .R(1'b0));
  FDRE \x_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[1]),
        .Q(x_q[1]),
        .R(1'b0));
  FDRE \x_q_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[20]),
        .Q(x_q[20]),
        .R(1'b0));
  FDRE \x_q_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[21]),
        .Q(x_q[21]),
        .R(1'b0));
  FDRE \x_q_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[22]),
        .Q(x_q[22]),
        .R(1'b0));
  FDRE \x_q_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[23]),
        .Q(x_q[23]),
        .R(1'b0));
  FDRE \x_q_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[24]),
        .Q(x_q[24]),
        .R(1'b0));
  FDRE \x_q_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[25]),
        .Q(x_q[25]),
        .R(1'b0));
  FDRE \x_q_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[26]),
        .Q(x_q[26]),
        .R(1'b0));
  FDRE \x_q_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[27]),
        .Q(x_q[27]),
        .R(1'b0));
  FDRE \x_q_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[28]),
        .Q(x_q[28]),
        .R(1'b0));
  FDRE \x_q_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[29]),
        .Q(x_q[29]),
        .R(1'b0));
  FDRE \x_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[2]),
        .Q(x_q[2]),
        .R(1'b0));
  FDRE \x_q_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[30]),
        .Q(x_q[30]),
        .R(1'b0));
  FDRE \x_q_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[31]),
        .Q(x_q[31]),
        .R(1'b0));
  FDRE \x_q_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[32]),
        .Q(x_q[32]),
        .R(1'b0));
  FDRE \x_q_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[33]),
        .Q(x_q[33]),
        .R(1'b0));
  FDRE \x_q_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[34]),
        .Q(x_q[34]),
        .R(1'b0));
  FDRE \x_q_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[35]),
        .Q(x_q[35]),
        .R(1'b0));
  FDRE \x_q_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[36]),
        .Q(x_q[36]),
        .R(1'b0));
  FDRE \x_q_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[37]),
        .Q(x_q[37]),
        .R(1'b0));
  FDRE \x_q_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[38]),
        .Q(x_q[38]),
        .R(1'b0));
  FDRE \x_q_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[39]),
        .Q(x_q[39]),
        .R(1'b0));
  FDRE \x_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[3]),
        .Q(x_q[3]),
        .R(1'b0));
  FDRE \x_q_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[40]),
        .Q(x_q[40]),
        .R(1'b0));
  FDRE \x_q_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[41]),
        .Q(x_q[41]),
        .R(1'b0));
  FDRE \x_q_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[42]),
        .Q(x_q[42]),
        .R(1'b0));
  FDRE \x_q_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[43]),
        .Q(x_q[43]),
        .R(1'b0));
  FDRE \x_q_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[44]),
        .Q(x_q[44]),
        .R(1'b0));
  FDRE \x_q_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[45]),
        .Q(x_q[45]),
        .R(1'b0));
  FDRE \x_q_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[46]),
        .Q(x_q[46]),
        .R(1'b0));
  FDRE \x_q_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[47]),
        .Q(x_q[47]),
        .R(1'b0));
  FDRE \x_q_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[48]),
        .Q(x_q[48]),
        .R(1'b0));
  FDRE \x_q_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[49]),
        .Q(x_q[49]),
        .R(1'b0));
  FDRE \x_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[4]),
        .Q(x_q[4]),
        .R(1'b0));
  FDRE \x_q_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[50]),
        .Q(x_q[50]),
        .R(1'b0));
  FDRE \x_q_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[51]),
        .Q(x_q[51]),
        .R(1'b0));
  FDRE \x_q_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[52]),
        .Q(x_q[52]),
        .R(1'b0));
  FDRE \x_q_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[53]),
        .Q(x_q[53]),
        .R(1'b0));
  FDRE \x_q_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[54]),
        .Q(x_q[54]),
        .R(1'b0));
  FDRE \x_q_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[55]),
        .Q(x_q[55]),
        .R(1'b0));
  FDRE \x_q_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[56]),
        .Q(x_q[56]),
        .R(1'b0));
  FDRE \x_q_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[57]),
        .Q(x_q[57]),
        .R(1'b0));
  FDRE \x_q_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[58]),
        .Q(x_q[58]),
        .R(1'b0));
  FDRE \x_q_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[59]),
        .Q(x_q[59]),
        .R(1'b0));
  FDRE \x_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[5]),
        .Q(x_q[5]),
        .R(1'b0));
  FDRE \x_q_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[60]),
        .Q(x_q[60]),
        .R(1'b0));
  FDRE \x_q_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[61]),
        .Q(x_q[61]),
        .R(1'b0));
  FDRE \x_q_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[62]),
        .Q(x_q[62]),
        .R(1'b0));
  FDRE \x_q_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[63]),
        .Q(x_q[63]),
        .R(1'b0));
  FDRE \x_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[6]),
        .Q(x_q[6]),
        .R(1'b0));
  FDRE \x_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[7]),
        .Q(x_q[7]),
        .R(1'b0));
  FDRE \x_q_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[8]),
        .Q(x_q[8]),
        .R(1'b0));
  FDRE \x_q_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[9]),
        .Q(x_q[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_1 
       (.I0(\dut/opa [0]),
        .I1(\dut/u_c60/s1 ),
        .I2(x_q[63]),
        .I3(x_q[61]),
        .I4(x_q[62]),
        .I5(x_q[60]),
        .O(y[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_2 
       (.I0(\dut/s49 ),
        .I1(\dut/s55 ),
        .I2(\dut/s52 ),
        .O(\dut/opa [0]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_3 
       (.I0(\dut/s37 ),
        .I1(x_q[59]),
        .I2(x_q[57]),
        .I3(x_q[58]),
        .I4(x_q[56]),
        .I5(\dut/s40 ),
        .O(\dut/u_c60/s1 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_4 
       (.I0(x_q[51]),
        .I1(x_q[49]),
        .I2(x_q[50]),
        .I3(x_q[48]),
        .O(\dut/s37 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_5 
       (.I0(x_q[55]),
        .I1(x_q[53]),
        .I2(x_q[54]),
        .I3(x_q[52]),
        .O(\dut/s40 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \y_out[1]_i_1 
       (.I0(\dut/c86 ),
        .I1(\dut/s89 ),
        .I2(\dut/s87 ),
        .I3(\dut/s93 ),
        .I4(\dut/s91 ),
        .I5(\y_out[1]_i_7_n_0 ),
        .O(y[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_10 
       (.I0(\dut/s34 ),
        .I1(\dut/s28 ),
        .I2(\dut/s31 ),
        .I3(\dut/s25 ),
        .O(\dut/s55 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[1]_i_11 
       (.I0(x_q[52]),
        .I1(x_q[54]),
        .I2(x_q[53]),
        .I3(x_q[55]),
        .I4(\dut/s37 ),
        .I5(\dut/s43 ),
        .O(\dut/o60 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[1]_i_12 
       (.I0(x_q[4]),
        .I1(x_q[6]),
        .I2(x_q[5]),
        .I3(x_q[7]),
        .I4(\y_out[1]_i_42_n_0 ),
        .I5(\y_out[1]_i_43_n_0 ),
        .O(\dut/u_c63/s1 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_13 
       (.I0(x_q[15]),
        .I1(x_q[13]),
        .I2(x_q[14]),
        .I3(x_q[12]),
        .O(\y_out[1]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_14 
       (.I0(x_q[31]),
        .I1(x_q[29]),
        .I2(x_q[30]),
        .I3(x_q[28]),
        .O(\y_out[1]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hE81717E817E8E817)) 
    \y_out[1]_i_15 
       (.I0(\dut/s31 ),
        .I1(\dut/s25 ),
        .I2(\dut/s28 ),
        .I3(\y_out[1]_i_44_n_0 ),
        .I4(\y_out[1]_i_45_n_0 ),
        .I5(\y_out[1]_i_46_n_0 ),
        .O(\y_out[1]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_16 
       (.I0(\dut/s46 ),
        .I1(\dut/s40 ),
        .I2(\dut/s43 ),
        .I3(\dut/s37 ),
        .O(\y_out[1]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_17 
       (.I0(x_q[15]),
        .I1(x_q[13]),
        .I2(x_q[14]),
        .I3(x_q[12]),
        .O(\dut/s10 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_18 
       (.I0(x_q[7]),
        .I1(x_q[5]),
        .I2(x_q[6]),
        .I3(x_q[4]),
        .O(\dut/s4 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_19 
       (.I0(x_q[11]),
        .I1(x_q[9]),
        .I2(x_q[10]),
        .I3(x_q[8]),
        .O(\dut/s7 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_2 
       (.I0(\dut/s52 ),
        .I1(\dut/s49 ),
        .I2(\dut/s55 ),
        .O(\dut/c86 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_20 
       (.I0(x_q[3]),
        .I1(x_q[1]),
        .I2(x_q[2]),
        .I3(x_q[0]),
        .O(\dut/s1 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_21 
       (.I0(\dut/s22 ),
        .I1(\dut/s16 ),
        .I2(\dut/s19 ),
        .I3(\dut/s13 ),
        .O(\y_out[1]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_22 
       (.I0(\dut/s34 ),
        .I1(\dut/s28 ),
        .I2(\dut/s31 ),
        .I3(\dut/s25 ),
        .O(\y_out[1]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_23 
       (.I0(x_q[30]),
        .I1(x_q[28]),
        .I2(x_q[29]),
        .I3(\dut/o18 ),
        .I4(\dut/o21 ),
        .I5(\dut/o15 ),
        .O(\dut/s76 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_24 
       (.I0(x_q[62]),
        .I1(x_q[60]),
        .I2(x_q[61]),
        .I3(\dut/o42 ),
        .I4(\dut/o45 ),
        .I5(\dut/o39 ),
        .O(\dut/s82 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_25 
       (.I0(x_q[46]),
        .I1(x_q[44]),
        .I2(x_q[45]),
        .I3(\dut/o30 ),
        .I4(\dut/o33 ),
        .I5(\dut/o27 ),
        .O(\dut/s79 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_26 
       (.I0(x_q[47]),
        .I1(x_q[45]),
        .I2(x_q[46]),
        .I3(x_q[44]),
        .O(\y_out[1]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[1]_i_27 
       (.I0(x_q[36]),
        .I1(x_q[38]),
        .I2(x_q[37]),
        .I3(x_q[39]),
        .I4(\y_out[1]_i_51_n_0 ),
        .I5(\y_out[1]_i_52_n_0 ),
        .O(\dut/u_c69/s1 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[1]_i_28 
       (.I0(x_q[20]),
        .I1(x_q[22]),
        .I2(x_q[21]),
        .I3(x_q[23]),
        .I4(\dut/s13 ),
        .I5(\dut/s19 ),
        .O(\dut/o54 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_29 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/o6 ),
        .I4(\dut/o9 ),
        .I5(\dut/o3 ),
        .O(\dut/s73 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \y_out[1]_i_3 
       (.I0(\dut/o60 ),
        .I1(\dut/u_c63/s1 ),
        .I2(\y_out[1]_i_13_n_0 ),
        .I3(\y_out[1]_i_14_n_0 ),
        .I4(\y_out[1]_i_15_n_0 ),
        .I5(\y_out[1]_i_16_n_0 ),
        .O(\dut/s89 ));
  LUT6 #(
    .INIT(64'hE81717E817E8E817)) 
    \y_out[1]_i_30 
       (.I0(\dut/s7 ),
        .I1(\dut/s1 ),
        .I2(\dut/s4 ),
        .I3(\y_out[1]_i_54_n_0 ),
        .I4(\y_out[1]_i_55_n_0 ),
        .I5(\y_out[1]_i_56_n_0 ),
        .O(\y_out[1]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_31 
       (.I0(x_q[63]),
        .I1(x_q[61]),
        .I2(x_q[62]),
        .I3(x_q[60]),
        .O(\y_out[1]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_32 
       (.I0(\dut/s46 ),
        .I1(\dut/s40 ),
        .I2(\dut/s43 ),
        .I3(\dut/s37 ),
        .O(\dut/opb [0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_33 
       (.I0(x_q[31]),
        .I1(x_q[29]),
        .I2(x_q[30]),
        .I3(x_q[28]),
        .O(\dut/s22 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_34 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[22]),
        .I3(x_q[20]),
        .O(\dut/s16 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_35 
       (.I0(x_q[27]),
        .I1(x_q[25]),
        .I2(x_q[26]),
        .I3(x_q[24]),
        .O(\dut/s19 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_36 
       (.I0(x_q[19]),
        .I1(x_q[17]),
        .I2(x_q[18]),
        .I3(x_q[16]),
        .O(\dut/s13 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_37 
       (.I0(x_q[47]),
        .I1(x_q[45]),
        .I2(x_q[46]),
        .I3(x_q[44]),
        .O(\dut/s34 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_38 
       (.I0(x_q[39]),
        .I1(x_q[37]),
        .I2(x_q[38]),
        .I3(x_q[36]),
        .O(\dut/s28 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_39 
       (.I0(x_q[43]),
        .I1(x_q[41]),
        .I2(x_q[42]),
        .I3(x_q[40]),
        .O(\dut/s31 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[1]_i_4 
       (.I0(\dut/s10 ),
        .I1(\dut/s4 ),
        .I2(\dut/s7 ),
        .I3(\dut/s1 ),
        .I4(\y_out[1]_i_21_n_0 ),
        .I5(\y_out[1]_i_22_n_0 ),
        .O(\dut/s87 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_40 
       (.I0(x_q[35]),
        .I1(x_q[33]),
        .I2(x_q[34]),
        .I3(x_q[32]),
        .O(\dut/s25 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_41 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(x_q[56]),
        .O(\dut/s43 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_42 
       (.I0(x_q[3]),
        .I1(x_q[1]),
        .I2(x_q[2]),
        .I3(x_q[0]),
        .O(\y_out[1]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_43 
       (.I0(x_q[11]),
        .I1(x_q[9]),
        .I2(x_q[10]),
        .I3(x_q[8]),
        .O(\y_out[1]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_44 
       (.I0(x_q[27]),
        .I1(x_q[25]),
        .I2(x_q[26]),
        .I3(x_q[24]),
        .O(\y_out[1]_i_44_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_45 
       (.I0(x_q[19]),
        .I1(x_q[17]),
        .I2(x_q[18]),
        .I3(x_q[16]),
        .O(\y_out[1]_i_45_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_46 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[22]),
        .I3(x_q[20]),
        .O(\y_out[1]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_47 
       (.I0(x_q[63]),
        .I1(x_q[61]),
        .I2(x_q[62]),
        .I3(x_q[60]),
        .O(\dut/s46 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_48 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[22]),
        .O(\dut/o18 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_49 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[54]),
        .O(\dut/o42 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_5 
       (.I0(\dut/s76 ),
        .I1(\dut/s82 ),
        .I2(\dut/s79 ),
        .O(\dut/s93 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_50 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .O(\dut/o30 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_51 
       (.I0(x_q[35]),
        .I1(x_q[33]),
        .I2(x_q[34]),
        .I3(x_q[32]),
        .O(\y_out[1]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_52 
       (.I0(x_q[43]),
        .I1(x_q[41]),
        .I2(x_q[42]),
        .I3(x_q[40]),
        .O(\y_out[1]_i_52_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_53 
       (.I0(x_q[5]),
        .I1(x_q[4]),
        .I2(x_q[6]),
        .O(\dut/o6 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_54 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(x_q[56]),
        .O(\y_out[1]_i_54_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_55 
       (.I0(x_q[51]),
        .I1(x_q[49]),
        .I2(x_q[50]),
        .I3(x_q[48]),
        .O(\y_out[1]_i_55_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_56 
       (.I0(x_q[55]),
        .I1(x_q[53]),
        .I2(x_q[54]),
        .I3(x_q[52]),
        .O(\y_out[1]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_6 
       (.I0(\y_out[1]_i_26_n_0 ),
        .I1(\dut/u_c69/s1 ),
        .I2(\dut/o54 ),
        .I3(\dut/s73 ),
        .I4(\y_out[1]_i_30_n_0 ),
        .I5(\y_out[1]_i_31_n_0 ),
        .O(\dut/s91 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[1]_i_7 
       (.I0(\dut/opb [0]),
        .I1(\dut/s52 ),
        .I2(\dut/s55 ),
        .I3(\dut/s49 ),
        .O(\y_out[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_8 
       (.I0(\dut/s22 ),
        .I1(\dut/s16 ),
        .I2(\dut/s19 ),
        .I3(\dut/s13 ),
        .O(\dut/s52 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_9 
       (.I0(\dut/s10 ),
        .I1(\dut/s4 ),
        .I2(\dut/s7 ),
        .I3(\dut/s1 ),
        .O(\dut/s49 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[2]_i_1 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\dut/opb [2]),
        .I2(\dut/opa [2]),
        .O(y[2]));
  LUT6 #(
    .INIT(64'h0000000096696996)) 
    \y_out[2]_i_2 
       (.I0(\dut/s91 ),
        .I1(\dut/s93 ),
        .I2(\dut/s87 ),
        .I3(\dut/s89 ),
        .I4(\dut/c86 ),
        .I5(\y_out[1]_i_7_n_0 ),
        .O(\y_out[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[2]_i_3 
       (.I0(x_q[54]),
        .I1(x_q[52]),
        .I2(x_q[53]),
        .I3(\dut/o39 ),
        .I4(\dut/o45 ),
        .O(\dut/opb [2]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[2]_i_4 
       (.I0(\dut/c116 ),
        .I1(\dut/s111 ),
        .I2(\dut/s107 ),
        .I3(\dut/s109 ),
        .I4(\dut/c106 ),
        .O(\dut/opa [2]));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[2]_i_5 
       (.I0(x_q[49]),
        .I1(x_q[48]),
        .I2(x_q[50]),
        .O(\dut/o39 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[2]_i_6 
       (.I0(x_q[57]),
        .I1(x_q[56]),
        .I2(x_q[58]),
        .O(\dut/o45 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[3]_i_1 
       (.I0(\dut/c118 ),
        .I1(\dut/s121 ),
        .I2(\dut/s119 ),
        .I3(\y_out[3]_i_5_n_0 ),
        .I4(\dut/opa [3]),
        .O(y[3]));
  LUT6 #(
    .INIT(64'hA99A9AA995595995)) 
    \y_out[3]_i_10 
       (.I0(\dut/s111 ),
        .I1(\dut/s93 ),
        .I2(\dut/s87 ),
        .I3(\dut/s89 ),
        .I4(\dut/c86 ),
        .I5(\dut/s91 ),
        .O(\y_out[3]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[3]_i_11 
       (.I0(\dut/s91 ),
        .I1(\dut/c86 ),
        .I2(\dut/s89 ),
        .I3(\dut/s87 ),
        .I4(\dut/s93 ),
        .O(\dut/c116 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \y_out[3]_i_12 
       (.I0(\y_out[6]_i_38_n_0 ),
        .I1(\y_out[3]_i_13_n_0 ),
        .I2(\y_out[3]_i_14_n_0 ),
        .I3(\dut/o78 ),
        .I4(\dut/o69 ),
        .I5(\y_out[3]_i_15_n_0 ),
        .O(\dut/s111 ));
  LUT6 #(
    .INIT(64'h9090906F906F6F6F)) 
    \y_out[3]_i_13 
       (.I0(\y_out[3]_i_16_n_0 ),
        .I1(\dut/o30 ),
        .I2(\dut/o36 ),
        .I3(\y_out[6]_i_47_n_0 ),
        .I4(\y_out[1]_i_42_n_0 ),
        .I5(\y_out[1]_i_43_n_0 ),
        .O(\y_out[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hE8E8E817E8171717)) 
    \y_out[3]_i_14 
       (.I0(\dut/o33 ),
        .I1(\dut/o27 ),
        .I2(\dut/o30 ),
        .I3(\dut/o9 ),
        .I4(\dut/o3 ),
        .I5(\dut/o6 ),
        .O(\y_out[3]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hE8E8E817E8171717)) 
    \y_out[3]_i_15 
       (.I0(\y_out[1]_i_56_n_0 ),
        .I1(\y_out[1]_i_55_n_0 ),
        .I2(\y_out[1]_i_54_n_0 ),
        .I3(\y_out[1]_i_46_n_0 ),
        .I4(\y_out[1]_i_45_n_0 ),
        .I5(\y_out[1]_i_44_n_0 ),
        .O(\y_out[3]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hE8E8E817E8171717)) 
    \y_out[3]_i_16 
       (.I0(x_q[42]),
        .I1(x_q[40]),
        .I2(x_q[41]),
        .I3(x_q[34]),
        .I4(x_q[32]),
        .I5(x_q[33]),
        .O(\y_out[3]_i_16_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_17 
       (.I0(x_q[45]),
        .I1(x_q[44]),
        .I2(x_q[46]),
        .O(\dut/o36 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_2 
       (.I0(\dut/s107 ),
        .I1(\dut/c106 ),
        .I2(\dut/s109 ),
        .O(\dut/c118 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[3]_i_3 
       (.I0(\dut/o78 ),
        .I1(\dut/o75 ),
        .I2(\dut/o81 ),
        .I3(\dut/s113 ),
        .I4(\dut/c102 ),
        .O(\dut/s121 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[3]_i_4 
       (.I0(\dut/s101 ),
        .I1(\dut/s99 ),
        .I2(\dut/s103 ),
        .I3(\dut/c108 ),
        .I4(\dut/c110 ),
        .O(\dut/s119 ));
  LUT6 #(
    .INIT(64'hE88E8EE88EE8E88E)) 
    \y_out[3]_i_5 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\dut/opb [2]),
        .I2(\y_out[3]_i_10_n_0 ),
        .I3(\dut/s107 ),
        .I4(\dut/s109 ),
        .I5(\dut/c106 ),
        .O(\y_out[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_6 
       (.I0(\dut/s107 ),
        .I1(\dut/s109 ),
        .I2(\dut/c106 ),
        .I3(\dut/c116 ),
        .I4(\dut/s111 ),
        .O(\dut/opa [3]));
  LUT5 #(
    .INIT(32'hA995566A)) 
    \y_out[3]_i_7 
       (.I0(\dut/c88 ),
        .I1(\dut/s70 ),
        .I2(\dut/s67 ),
        .I3(\dut/s73 ),
        .I4(\dut/c90 ),
        .O(\dut/s107 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_8 
       (.I0(\dut/s87 ),
        .I1(\dut/c86 ),
        .I2(\dut/s89 ),
        .O(\dut/c106 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[3]_i_9 
       (.I0(\dut/c94 ),
        .I1(\dut/s97 ),
        .I2(\dut/k65 ),
        .I3(\dut/k68 ),
        .I4(\dut/k62 ),
        .O(\dut/s109 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[4]_i_1 
       (.I0(\dut/c120 ),
        .I1(\dut/c114 ),
        .I2(\dut/c122 ),
        .I3(\y_out[6]_i_6_n_0 ),
        .I4(\dut/opa [4]),
        .O(y[4]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h177E7EE8)) 
    \y_out[5]_i_1 
       (.I0(\dut/opa [4]),
        .I1(\y_out[6]_i_6_n_0 ),
        .I2(\dut/c114 ),
        .I3(\dut/c120 ),
        .I4(\dut/c122 ),
        .O(y[5]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE8808000)) 
    \y_out[6]_i_1 
       (.I0(\dut/opa [4]),
        .I1(\dut/c122 ),
        .I2(\dut/c114 ),
        .I3(\dut/c120 ),
        .I4(\y_out[6]_i_6_n_0 ),
        .O(y[6]));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_10 
       (.I0(\dut/o69 ),
        .I1(\dut/o66 ),
        .I2(\dut/o72 ),
        .O(\dut/c102 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_11 
       (.I0(\dut/k65 ),
        .I1(\dut/k62 ),
        .I2(\dut/k68 ),
        .I3(\dut/c100 ),
        .I4(\dut/c98 ),
        .O(\dut/s113 ));
  LUT6 #(
    .INIT(64'hEAAEAEEA80080880)) 
    \y_out[6]_i_12 
       (.I0(\dut/u_c66/s1 ),
        .I1(x_q[31]),
        .I2(x_q[29]),
        .I3(x_q[30]),
        .I4(x_q[28]),
        .I5(\dut/o57 ),
        .O(\dut/k65 ));
  LUT6 #(
    .INIT(64'hEAAEAEEA80080880)) 
    \y_out[6]_i_13 
       (.I0(\dut/u_c63/s1 ),
        .I1(x_q[15]),
        .I2(x_q[13]),
        .I3(x_q[14]),
        .I4(x_q[12]),
        .I5(\dut/o60 ),
        .O(\dut/k62 ));
  LUT6 #(
    .INIT(64'hEAAEAEEA80080880)) 
    \y_out[6]_i_14 
       (.I0(\dut/u_c69/s1 ),
        .I1(x_q[47]),
        .I2(x_q[45]),
        .I3(x_q[46]),
        .I4(x_q[44]),
        .I5(\dut/o54 ),
        .O(\dut/k68 ));
  LUT5 #(
    .INIT(32'h00B2B2FF)) 
    \y_out[6]_i_15 
       (.I0(\dut/o51 ),
        .I1(\y_out[1]_i_31_n_0 ),
        .I2(\dut/u_c72/s1 ),
        .I3(\y_out[6]_i_35_n_0 ),
        .I4(\y_out[6]_i_36_n_0 ),
        .O(\dut/c98 ));
  LUT3 #(
    .INIT(8'h2B)) 
    \y_out[6]_i_16 
       (.I0(\dut/o63 ),
        .I1(\y_out[6]_i_38_n_0 ),
        .I2(\y_out[6]_i_39_n_0 ),
        .O(\dut/c100 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_17 
       (.I0(\dut/o66 ),
        .I1(\dut/o72 ),
        .I2(\dut/o69 ),
        .O(\dut/s101 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_18 
       (.I0(\y_out[6]_i_38_n_0 ),
        .I1(\dut/o63 ),
        .I2(\y_out[6]_i_39_n_0 ),
        .O(\dut/s99 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_19 
       (.I0(\dut/o75 ),
        .I1(\dut/o81 ),
        .I2(\dut/o78 ),
        .O(\dut/s103 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_2 
       (.I0(\dut/s119 ),
        .I1(\dut/c118 ),
        .I2(\dut/s121 ),
        .O(\dut/opa [4]));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_20 
       (.I0(\dut/k65 ),
        .I1(\dut/k68 ),
        .I2(\dut/k62 ),
        .I3(\dut/c94 ),
        .I4(\dut/s97 ),
        .O(\dut/c110 ));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    \y_out[6]_i_21 
       (.I0(\dut/c90 ),
        .I1(\dut/c88 ),
        .I2(\dut/s70 ),
        .I3(\dut/s67 ),
        .I4(\dut/s73 ),
        .O(\dut/c108 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_22 
       (.I0(x_q[17]),
        .I1(x_q[16]),
        .I2(x_q[18]),
        .O(\dut/o15 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_23 
       (.I0(x_q[25]),
        .I1(x_q[24]),
        .I2(x_q[26]),
        .O(\dut/o21 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_24 
       (.I0(x_q[1]),
        .I1(x_q[0]),
        .I2(x_q[2]),
        .O(\dut/o3 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_25 
       (.I0(x_q[9]),
        .I1(x_q[8]),
        .I2(x_q[10]),
        .O(\dut/o9 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_26 
       (.I0(x_q[33]),
        .I1(x_q[32]),
        .I2(x_q[34]),
        .O(\dut/o27 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_27 
       (.I0(x_q[41]),
        .I1(x_q[40]),
        .I2(x_q[42]),
        .O(\dut/o33 ));
  LUT6 #(
    .INIT(64'h000096009600FFFF)) 
    \y_out[6]_i_28 
       (.I0(x_q[40]),
        .I1(x_q[42]),
        .I2(x_q[41]),
        .I3(x_q[43]),
        .I4(\y_out[1]_i_51_n_0 ),
        .I5(\y_out[6]_i_46_n_0 ),
        .O(\dut/o69 ));
  LUT6 #(
    .INIT(64'h000096009600FFFF)) 
    \y_out[6]_i_29 
       (.I0(x_q[24]),
        .I1(x_q[26]),
        .I2(x_q[25]),
        .I3(x_q[27]),
        .I4(\y_out[1]_i_45_n_0 ),
        .I5(\y_out[1]_i_46_n_0 ),
        .O(\dut/o66 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_3 
       (.I0(\dut/o78 ),
        .I1(\dut/o75 ),
        .I2(\dut/o81 ),
        .I3(\dut/c102 ),
        .I4(\dut/s113 ),
        .O(\dut/c122 ));
  LUT6 #(
    .INIT(64'h000096009600FFFF)) 
    \y_out[6]_i_30 
       (.I0(x_q[56]),
        .I1(x_q[58]),
        .I2(x_q[57]),
        .I3(x_q[59]),
        .I4(\y_out[1]_i_55_n_0 ),
        .I5(\y_out[1]_i_56_n_0 ),
        .O(\dut/o72 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[6]_i_31 
       (.I0(x_q[20]),
        .I1(x_q[22]),
        .I2(x_q[21]),
        .I3(x_q[23]),
        .I4(\y_out[1]_i_45_n_0 ),
        .I5(\y_out[1]_i_44_n_0 ),
        .O(\dut/u_c66/s1 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_32 
       (.I0(x_q[36]),
        .I1(x_q[38]),
        .I2(x_q[37]),
        .I3(x_q[39]),
        .I4(\dut/s25 ),
        .I5(\dut/s31 ),
        .O(\dut/o57 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_33 
       (.I0(x_q[4]),
        .I1(x_q[6]),
        .I2(x_q[5]),
        .I3(x_q[7]),
        .I4(\dut/s1 ),
        .I5(\dut/s7 ),
        .O(\dut/o51 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[6]_i_34 
       (.I0(x_q[52]),
        .I1(x_q[54]),
        .I2(x_q[53]),
        .I3(x_q[55]),
        .I4(\y_out[1]_i_55_n_0 ),
        .I5(\y_out[1]_i_54_n_0 ),
        .O(\dut/u_c72/s1 ));
  LUT6 #(
    .INIT(64'h17FFFF17FF1717FF)) 
    \y_out[6]_i_35 
       (.I0(x_q[30]),
        .I1(x_q[28]),
        .I2(x_q[29]),
        .I3(\dut/o18 ),
        .I4(\dut/o21 ),
        .I5(\dut/o15 ),
        .O(\y_out[6]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h17FFFF17FF1717FF)) 
    \y_out[6]_i_36 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/o6 ),
        .I4(\dut/o9 ),
        .I5(\dut/o3 ),
        .O(\y_out[6]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h000096009600FFFF)) 
    \y_out[6]_i_37 
       (.I0(x_q[8]),
        .I1(x_q[10]),
        .I2(x_q[9]),
        .I3(x_q[11]),
        .I4(\y_out[1]_i_42_n_0 ),
        .I5(\y_out[6]_i_47_n_0 ),
        .O(\dut/o63 ));
  LUT6 #(
    .INIT(64'h17FFFF17FF1717FF)) 
    \y_out[6]_i_38 
       (.I0(x_q[62]),
        .I1(x_q[60]),
        .I2(x_q[61]),
        .I3(\dut/o42 ),
        .I4(\dut/o45 ),
        .I5(\dut/o39 ),
        .O(\y_out[6]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h17FFFF17FF1717FF)) 
    \y_out[6]_i_39 
       (.I0(x_q[46]),
        .I1(x_q[44]),
        .I2(x_q[45]),
        .I3(\dut/o30 ),
        .I4(\dut/o33 ),
        .I5(\dut/o27 ),
        .O(\y_out[6]_i_39_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_4 
       (.I0(\dut/k65 ),
        .I1(\dut/k62 ),
        .I2(\dut/k68 ),
        .I3(\dut/c98 ),
        .I4(\dut/c100 ),
        .O(\dut/c114 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_40 
       (.I0(\dut/s79 ),
        .I1(\dut/s76 ),
        .I2(\dut/s82 ),
        .O(\dut/c94 ));
  LUT5 #(
    .INIT(32'h9A5965A6)) 
    \y_out[6]_i_41 
       (.I0(\y_out[6]_i_36_n_0 ),
        .I1(\dut/u_c72/s1 ),
        .I2(\y_out[1]_i_31_n_0 ),
        .I3(\dut/o51 ),
        .I4(\y_out[6]_i_35_n_0 ),
        .O(\dut/s97 ));
  LUT6 #(
    .INIT(64'h69FF0069006969FF)) 
    \y_out[6]_i_42 
       (.I0(\dut/o60 ),
        .I1(\dut/u_c63/s1 ),
        .I2(\y_out[1]_i_13_n_0 ),
        .I3(\y_out[1]_i_16_n_0 ),
        .I4(\y_out[1]_i_14_n_0 ),
        .I5(\y_out[1]_i_15_n_0 ),
        .O(\dut/c90 ));
  LUT6 #(
    .INIT(64'h000082288228FFFF)) 
    \y_out[6]_i_43 
       (.I0(\dut/s10 ),
        .I1(\dut/s4 ),
        .I2(\dut/s7 ),
        .I3(\dut/s1 ),
        .I4(\y_out[1]_i_22_n_0 ),
        .I5(\y_out[1]_i_21_n_0 ),
        .O(\dut/c88 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[6]_i_44 
       (.I0(x_q[60]),
        .I1(x_q[62]),
        .I2(x_q[61]),
        .I3(x_q[63]),
        .I4(\dut/u_c72/s1 ),
        .I5(\dut/o51 ),
        .O(\dut/s70 ));
  LUT6 #(
    .INIT(64'h960069FF69FF9600)) 
    \y_out[6]_i_45 
       (.I0(x_q[44]),
        .I1(x_q[46]),
        .I2(x_q[45]),
        .I3(x_q[47]),
        .I4(\dut/u_c69/s1 ),
        .I5(\dut/o54 ),
        .O(\dut/s67 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[6]_i_46 
       (.I0(x_q[39]),
        .I1(x_q[37]),
        .I2(x_q[38]),
        .I3(x_q[36]),
        .O(\y_out[6]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h7DD7)) 
    \y_out[6]_i_47 
       (.I0(x_q[7]),
        .I1(x_q[5]),
        .I2(x_q[6]),
        .I3(x_q[4]),
        .O(\y_out[6]_i_47_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_5 
       (.I0(\dut/s101 ),
        .I1(\dut/s99 ),
        .I2(\dut/s103 ),
        .I3(\dut/c110 ),
        .I4(\dut/c108 ),
        .O(\dut/c120 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[6]_i_6 
       (.I0(\y_out[3]_i_5_n_0 ),
        .I1(\dut/c118 ),
        .I2(\dut/s121 ),
        .I3(\dut/s119 ),
        .I4(\dut/opa [3]),
        .O(\y_out[6]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_7 
       (.I0(x_q[22]),
        .I1(x_q[20]),
        .I2(x_q[21]),
        .I3(\dut/o15 ),
        .I4(\dut/o21 ),
        .O(\dut/o78 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_8 
       (.I0(x_q[6]),
        .I1(x_q[4]),
        .I2(x_q[5]),
        .I3(\dut/o3 ),
        .I4(\dut/o9 ),
        .O(\dut/o75 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_9 
       (.I0(x_q[38]),
        .I1(x_q[36]),
        .I2(x_q[37]),
        .I3(\dut/o27 ),
        .I4(\dut/o33 ),
        .O(\dut/o81 ));
  FDRE \y_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(y[0]),
        .Q(y_out[0]),
        .R(1'b0));
  FDRE \y_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(y[1]),
        .Q(y_out[1]),
        .R(1'b0));
  FDRE \y_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(y[2]),
        .Q(y_out[2]),
        .R(1'b0));
  FDRE \y_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(y[3]),
        .Q(y_out[3]),
        .R(1'b0));
  FDRE \y_out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(y[4]),
        .Q(y_out[4]),
        .R(1'b0));
  FDRE \y_out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(y[5]),
        .Q(y_out[5]),
        .R(1'b0));
  FDRE \y_out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(y[6]),
        .Q(y_out[6]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
