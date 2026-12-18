// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 17 19:41:01 2026
// Host        : <host> running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -sdf_anno true -force results/runs/P1_rca_64_L-_rebuilt_T7.0_S1/post_route.v
// Design      : top_rca_64
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "2cc5445f" *) 
(* NotValidForBitStream *)
module top_rca_64
   (clk,
    x_in,
    y_out);
  input clk;
  input [63:0]x_in;
  output [6:0]y_out;

  wire clk;
  wire [63:0]x_in;
  wire [63:0]x_q;
  wire [6:0]y;
  wire [6:0]y_out;
  wire \y_out[0]_i_10_n_0 ;
  wire \y_out[0]_i_11_n_0 ;
  wire \y_out[0]_i_2_n_0 ;
  wire \y_out[0]_i_3_n_0 ;
  wire \y_out[0]_i_4_n_0 ;
  wire \y_out[0]_i_5_n_0 ;
  wire \y_out[0]_i_6_n_0 ;
  wire \y_out[0]_i_7_n_0 ;
  wire \y_out[0]_i_8_n_0 ;
  wire \y_out[0]_i_9_n_0 ;
  wire \y_out[1]_i_10_n_0 ;
  wire \y_out[1]_i_11_n_0 ;
  wire \y_out[1]_i_12_n_0 ;
  wire \y_out[1]_i_13_n_0 ;
  wire \y_out[1]_i_14_n_0 ;
  wire \y_out[1]_i_15_n_0 ;
  wire \y_out[1]_i_16_n_0 ;
  wire \y_out[1]_i_17_n_0 ;
  wire \y_out[1]_i_18_n_0 ;
  wire \y_out[1]_i_19_n_0 ;
  wire \y_out[1]_i_20_n_0 ;
  wire \y_out[1]_i_21_n_0 ;
  wire \y_out[1]_i_22_n_0 ;
  wire \y_out[1]_i_23_n_0 ;
  wire \y_out[1]_i_2_n_0 ;
  wire \y_out[1]_i_3_n_0 ;
  wire \y_out[1]_i_4_n_0 ;
  wire \y_out[1]_i_5_n_0 ;
  wire \y_out[1]_i_6_n_0 ;
  wire \y_out[1]_i_7_n_0 ;
  wire \y_out[1]_i_8_n_0 ;
  wire \y_out[1]_i_9_n_0 ;
  wire \y_out[2]_i_10_n_0 ;
  wire \y_out[2]_i_11_n_0 ;
  wire \y_out[2]_i_12_n_0 ;
  wire \y_out[2]_i_13_n_0 ;
  wire \y_out[2]_i_14_n_0 ;
  wire \y_out[2]_i_2_n_0 ;
  wire \y_out[2]_i_3_n_0 ;
  wire \y_out[2]_i_4_n_0 ;
  wire \y_out[2]_i_5_n_0 ;
  wire \y_out[2]_i_6_n_0 ;
  wire \y_out[2]_i_7_n_0 ;
  wire \y_out[2]_i_8_n_0 ;
  wire \y_out[2]_i_9_n_0 ;
  wire \y_out[5]_i_10_n_0 ;
  wire \y_out[5]_i_11_n_0 ;
  wire \y_out[5]_i_12_n_0 ;
  wire \y_out[5]_i_13_n_0 ;
  wire \y_out[5]_i_14_n_0 ;
  wire \y_out[5]_i_15_n_0 ;
  wire \y_out[5]_i_16_n_0 ;
  wire \y_out[5]_i_17_n_0 ;
  wire \y_out[5]_i_18_n_0 ;
  wire \y_out[5]_i_19_n_0 ;
  wire \y_out[5]_i_20_n_0 ;
  wire \y_out[5]_i_21_n_0 ;
  wire \y_out[5]_i_2_n_0 ;
  wire \y_out[5]_i_3_n_0 ;
  wire \y_out[5]_i_4_n_0 ;
  wire \y_out[5]_i_5_n_0 ;
  wire \y_out[5]_i_6_n_0 ;
  wire \y_out[5]_i_7_n_0 ;
  wire \y_out[5]_i_8_n_0 ;
  wire \y_out[5]_i_9_n_0 ;
  wire \y_out[6]_i_10_n_0 ;
  wire \y_out[6]_i_11_n_0 ;
  wire \y_out[6]_i_12_n_0 ;
  wire \y_out[6]_i_13_n_0 ;
  wire \y_out[6]_i_14_n_0 ;
  wire \y_out[6]_i_15_n_0 ;
  wire \y_out[6]_i_16_n_0 ;
  wire \y_out[6]_i_17_n_0 ;
  wire \y_out[6]_i_18_n_0 ;
  wire \y_out[6]_i_19_n_0 ;
  wire \y_out[6]_i_20_n_0 ;
  wire \y_out[6]_i_21_n_0 ;
  wire \y_out[6]_i_22_n_0 ;
  wire \y_out[6]_i_23_n_0 ;
  wire \y_out[6]_i_24_n_0 ;
  wire \y_out[6]_i_25_n_0 ;
  wire \y_out[6]_i_26_n_0 ;
  wire \y_out[6]_i_27_n_0 ;
  wire \y_out[6]_i_28_n_0 ;
  wire \y_out[6]_i_29_n_0 ;
  wire \y_out[6]_i_2_n_0 ;
  wire \y_out[6]_i_30_n_0 ;
  wire \y_out[6]_i_31_n_0 ;
  wire \y_out[6]_i_32_n_0 ;
  wire \y_out[6]_i_33_n_0 ;
  wire \y_out[6]_i_34_n_0 ;
  wire \y_out[6]_i_35_n_0 ;
  wire \y_out[6]_i_36_n_0 ;
  wire \y_out[6]_i_37_n_0 ;
  wire \y_out[6]_i_38_n_0 ;
  wire \y_out[6]_i_39_n_0 ;
  wire \y_out[6]_i_3_n_0 ;
  wire \y_out[6]_i_40_n_0 ;
  wire \y_out[6]_i_41_n_0 ;
  wire \y_out[6]_i_42_n_0 ;
  wire \y_out[6]_i_43_n_0 ;
  wire \y_out[6]_i_44_n_0 ;
  wire \y_out[6]_i_45_n_0 ;
  wire \y_out[6]_i_46_n_0 ;
  wire \y_out[6]_i_47_n_0 ;
  wire \y_out[6]_i_48_n_0 ;
  wire \y_out[6]_i_49_n_0 ;
  wire \y_out[6]_i_4_n_0 ;
  wire \y_out[6]_i_50_n_0 ;
  wire \y_out[6]_i_51_n_0 ;
  wire \y_out[6]_i_52_n_0 ;
  wire \y_out[6]_i_53_n_0 ;
  wire \y_out[6]_i_54_n_0 ;
  wire \y_out[6]_i_55_n_0 ;
  wire \y_out[6]_i_56_n_0 ;
  wire \y_out[6]_i_57_n_0 ;
  wire \y_out[6]_i_58_n_0 ;
  wire \y_out[6]_i_59_n_0 ;
  wire \y_out[6]_i_5_n_0 ;
  wire \y_out[6]_i_60_n_0 ;
  wire \y_out[6]_i_6_n_0 ;
  wire \y_out[6]_i_7_n_0 ;
  wire \y_out[6]_i_8_n_0 ;
  wire \y_out[6]_i_9_n_0 ;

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
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_1 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[1]_i_2_n_0 ),
        .I3(\y_out[1]_i_3_n_0 ),
        .O(y[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_10 
       (.I0(x_q[34]),
        .I1(x_q[35]),
        .I2(x_q[32]),
        .I3(x_q[33]),
        .O(\y_out[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_11 
       (.I0(x_q[38]),
        .I1(x_q[39]),
        .I2(x_q[36]),
        .I3(x_q[37]),
        .O(\y_out[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_2 
       (.I0(\y_out[0]_i_4_n_0 ),
        .I1(\y_out[0]_i_5_n_0 ),
        .I2(\y_out[0]_i_6_n_0 ),
        .I3(\y_out[0]_i_7_n_0 ),
        .O(\y_out[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_3 
       (.I0(\y_out[0]_i_8_n_0 ),
        .I1(\y_out[0]_i_9_n_0 ),
        .I2(\y_out[0]_i_10_n_0 ),
        .I3(\y_out[0]_i_11_n_0 ),
        .O(\y_out[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_4 
       (.I0(x_q[58]),
        .I1(x_q[59]),
        .I2(x_q[56]),
        .I3(x_q[57]),
        .O(\y_out[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_5 
       (.I0(x_q[62]),
        .I1(x_q[63]),
        .I2(x_q[60]),
        .I3(x_q[61]),
        .O(\y_out[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_6 
       (.I0(x_q[50]),
        .I1(x_q[51]),
        .I2(x_q[48]),
        .I3(x_q[49]),
        .O(\y_out[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_7 
       (.I0(x_q[54]),
        .I1(x_q[55]),
        .I2(x_q[52]),
        .I3(x_q[53]),
        .O(\y_out[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_8 
       (.I0(x_q[42]),
        .I1(x_q[43]),
        .I2(x_q[40]),
        .I3(x_q[41]),
        .O(\y_out[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_9 
       (.I0(x_q[46]),
        .I1(x_q[47]),
        .I2(x_q[44]),
        .I3(x_q[45]),
        .O(\y_out[0]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h7887877887787887)) 
    \y_out[1]_i_1 
       (.I0(\y_out[1]_i_2_n_0 ),
        .I1(\y_out[1]_i_3_n_0 ),
        .I2(\y_out[1]_i_4_n_0 ),
        .I3(\y_out[1]_i_5_n_0 ),
        .I4(\y_out[1]_i_6_n_0 ),
        .I5(\y_out[1]_i_7_n_0 ),
        .O(y[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_10 
       (.I0(x_q[18]),
        .I1(x_q[19]),
        .I2(x_q[16]),
        .I3(x_q[17]),
        .O(\y_out[1]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_11 
       (.I0(x_q[22]),
        .I1(x_q[23]),
        .I2(x_q[20]),
        .I3(x_q[21]),
        .O(\y_out[1]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_12 
       (.I0(x_q[10]),
        .I1(x_q[11]),
        .I2(x_q[8]),
        .I3(x_q[9]),
        .O(\y_out[1]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_13 
       (.I0(x_q[14]),
        .I1(x_q[15]),
        .I2(x_q[12]),
        .I3(x_q[13]),
        .O(\y_out[1]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_14 
       (.I0(x_q[2]),
        .I1(x_q[3]),
        .I2(x_q[0]),
        .I3(x_q[1]),
        .O(\y_out[1]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_15 
       (.I0(x_q[6]),
        .I1(x_q[7]),
        .I2(x_q[4]),
        .I3(x_q[5]),
        .O(\y_out[1]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hA99595569556566A)) 
    \y_out[1]_i_16 
       (.I0(\y_out[6]_i_31_n_0 ),
        .I1(x_q[13]),
        .I2(x_q[12]),
        .I3(x_q[15]),
        .I4(x_q[14]),
        .I5(\y_out[1]_i_12_n_0 ),
        .O(\y_out[1]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hF99F)) 
    \y_out[1]_i_17 
       (.I0(\y_out[1]_i_12_n_0 ),
        .I1(\y_out[1]_i_13_n_0 ),
        .I2(\y_out[1]_i_14_n_0 ),
        .I3(\y_out[1]_i_15_n_0 ),
        .O(\y_out[1]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hA99595569556566A)) 
    \y_out[1]_i_18 
       (.I0(\y_out[6]_i_28_n_0 ),
        .I1(x_q[5]),
        .I2(x_q[4]),
        .I3(x_q[7]),
        .I4(x_q[6]),
        .I5(\y_out[1]_i_14_n_0 ),
        .O(\y_out[1]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h566A6AA96AA9A995)) 
    \y_out[1]_i_19 
       (.I0(\y_out[1]_i_22_n_0 ),
        .I1(x_q[29]),
        .I2(x_q[28]),
        .I3(x_q[31]),
        .I4(x_q[30]),
        .I5(\y_out[1]_i_8_n_0 ),
        .O(\y_out[1]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_2 
       (.I0(\y_out[1]_i_8_n_0 ),
        .I1(\y_out[1]_i_9_n_0 ),
        .I2(\y_out[1]_i_10_n_0 ),
        .I3(\y_out[1]_i_11_n_0 ),
        .O(\y_out[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA99595569556566A)) 
    \y_out[1]_i_20 
       (.I0(\y_out[1]_i_23_n_0 ),
        .I1(x_q[21]),
        .I2(x_q[20]),
        .I3(x_q[23]),
        .I4(x_q[22]),
        .I5(\y_out[1]_i_10_n_0 ),
        .O(\y_out[1]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'hF99F)) 
    \y_out[1]_i_21 
       (.I0(\y_out[1]_i_8_n_0 ),
        .I1(\y_out[1]_i_9_n_0 ),
        .I2(\y_out[1]_i_10_n_0 ),
        .I3(\y_out[1]_i_11_n_0 ),
        .O(\y_out[1]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[1]_i_22 
       (.I0(x_q[26]),
        .I1(x_q[27]),
        .I2(x_q[24]),
        .I3(x_q[25]),
        .O(\y_out[1]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[1]_i_23 
       (.I0(x_q[17]),
        .I1(x_q[16]),
        .I2(x_q[19]),
        .I3(x_q[18]),
        .O(\y_out[1]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_3 
       (.I0(\y_out[1]_i_12_n_0 ),
        .I1(\y_out[1]_i_13_n_0 ),
        .I2(\y_out[1]_i_14_n_0 ),
        .I3(\y_out[1]_i_15_n_0 ),
        .O(\y_out[1]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \y_out[1]_i_4 
       (.I0(\y_out[1]_i_3_n_0 ),
        .I1(\y_out[1]_i_2_n_0 ),
        .I2(\y_out[0]_i_3_n_0 ),
        .I3(\y_out[0]_i_2_n_0 ),
        .O(\y_out[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \y_out[1]_i_5 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[2]_i_6_n_0 ),
        .I3(\y_out[2]_i_5_n_0 ),
        .O(\y_out[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_6 
       (.I0(\y_out[1]_i_16_n_0 ),
        .I1(\y_out[1]_i_17_n_0 ),
        .I2(\y_out[1]_i_18_n_0 ),
        .O(\y_out[1]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_7 
       (.I0(\y_out[1]_i_19_n_0 ),
        .I1(\y_out[1]_i_20_n_0 ),
        .I2(\y_out[1]_i_21_n_0 ),
        .O(\y_out[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_8 
       (.I0(x_q[26]),
        .I1(x_q[27]),
        .I2(x_q[24]),
        .I3(x_q[25]),
        .O(\y_out[1]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_9 
       (.I0(x_q[30]),
        .I1(x_q[31]),
        .I2(x_q[28]),
        .I3(x_q[29]),
        .O(\y_out[1]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \y_out[2]_i_1 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\y_out[2]_i_3_n_0 ),
        .I2(\y_out[2]_i_4_n_0 ),
        .O(y[2]));
  LUT6 #(
    .INIT(64'h566A6AA96AA9A995)) 
    \y_out[2]_i_10 
       (.I0(\y_out[6]_i_53_n_0 ),
        .I1(x_q[45]),
        .I2(x_q[44]),
        .I3(x_q[47]),
        .I4(x_q[46]),
        .I5(\y_out[0]_i_8_n_0 ),
        .O(\y_out[2]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \y_out[2]_i_11 
       (.I0(\y_out[0]_i_8_n_0 ),
        .I1(\y_out[0]_i_9_n_0 ),
        .I2(\y_out[0]_i_10_n_0 ),
        .I3(\y_out[0]_i_11_n_0 ),
        .O(\y_out[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hE8818117177E7EE8)) 
    \y_out[2]_i_12 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[39]),
        .I3(x_q[38]),
        .I4(\y_out[0]_i_10_n_0 ),
        .I5(\y_out[6]_i_50_n_0 ),
        .O(\y_out[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hF660099F099FF660)) 
    \y_out[2]_i_13 
       (.I0(\y_out[1]_i_9_n_0 ),
        .I1(\y_out[1]_i_8_n_0 ),
        .I2(\y_out[1]_i_10_n_0 ),
        .I3(\y_out[1]_i_11_n_0 ),
        .I4(\y_out[1]_i_23_n_0 ),
        .I5(\y_out[6]_i_48_n_0 ),
        .O(\y_out[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h9666999699969666)) 
    \y_out[2]_i_14 
       (.I0(\y_out[6]_i_28_n_0 ),
        .I1(\y_out[6]_i_29_n_0 ),
        .I2(\y_out[1]_i_15_n_0 ),
        .I3(\y_out[1]_i_14_n_0 ),
        .I4(\y_out[1]_i_13_n_0 ),
        .I5(\y_out[1]_i_12_n_0 ),
        .O(\y_out[2]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h000087788778FFFF)) 
    \y_out[2]_i_2 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[2]_i_5_n_0 ),
        .I3(\y_out[2]_i_6_n_0 ),
        .I4(\y_out[2]_i_7_n_0 ),
        .I5(\y_out[1]_i_4_n_0 ),
        .O(\y_out[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF880077F077FF880)) 
    \y_out[2]_i_3 
       (.I0(\y_out[1]_i_2_n_0 ),
        .I1(\y_out[1]_i_3_n_0 ),
        .I2(\y_out[1]_i_6_n_0 ),
        .I3(\y_out[1]_i_7_n_0 ),
        .I4(\y_out[6]_i_16_n_0 ),
        .I5(\y_out[6]_i_15_n_0 ),
        .O(\y_out[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h870FF08778F00F78)) 
    \y_out[2]_i_4 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[2]_i_8_n_0 ),
        .I3(\y_out[2]_i_5_n_0 ),
        .I4(\y_out[2]_i_6_n_0 ),
        .I5(\y_out[2]_i_9_n_0 ),
        .O(\y_out[2]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[2]_i_5 
       (.I0(\y_out[2]_i_10_n_0 ),
        .I1(\y_out[2]_i_11_n_0 ),
        .I2(\y_out[2]_i_12_n_0 ),
        .O(\y_out[2]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[2]_i_6 
       (.I0(\y_out[6]_i_41_n_0 ),
        .I1(\y_out[6]_i_42_n_0 ),
        .I2(\y_out[6]_i_43_n_0 ),
        .O(\y_out[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    \y_out[2]_i_7 
       (.I0(\y_out[2]_i_13_n_0 ),
        .I1(\y_out[1]_i_19_n_0 ),
        .I2(\y_out[1]_i_16_n_0 ),
        .I3(\y_out[2]_i_14_n_0 ),
        .I4(\y_out[1]_i_2_n_0 ),
        .I5(\y_out[1]_i_3_n_0 ),
        .O(\y_out[2]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96669996)) 
    \y_out[2]_i_8 
       (.I0(\y_out[6]_i_40_n_0 ),
        .I1(\y_out[6]_i_44_n_0 ),
        .I2(\y_out[6]_i_43_n_0 ),
        .I3(\y_out[6]_i_42_n_0 ),
        .I4(\y_out[6]_i_41_n_0 ),
        .O(\y_out[2]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h99969666)) 
    \y_out[2]_i_9 
       (.I0(\y_out[6]_i_35_n_0 ),
        .I1(\y_out[6]_i_34_n_0 ),
        .I2(\y_out[2]_i_10_n_0 ),
        .I3(\y_out[2]_i_12_n_0 ),
        .I4(\y_out[2]_i_11_n_0 ),
        .O(\y_out[2]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_1 
       (.I0(\y_out[5]_i_2_n_0 ),
        .I1(\y_out[5]_i_4_n_0 ),
        .I2(\y_out[5]_i_3_n_0 ),
        .O(y[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h17E8E817)) 
    \y_out[4]_i_1 
       (.I0(\y_out[5]_i_4_n_0 ),
        .I1(\y_out[5]_i_3_n_0 ),
        .I2(\y_out[5]_i_2_n_0 ),
        .I3(\y_out[5]_i_6_n_0 ),
        .I4(\y_out[5]_i_7_n_0 ),
        .O(y[4]));
  LUT6 #(
    .INIT(64'hFFE8FF00FFFFFFE8)) 
    \y_out[5]_i_1 
       (.I0(\y_out[5]_i_2_n_0 ),
        .I1(\y_out[5]_i_3_n_0 ),
        .I2(\y_out[5]_i_4_n_0 ),
        .I3(\y_out[5]_i_5_n_0 ),
        .I4(\y_out[5]_i_6_n_0 ),
        .I5(\y_out[5]_i_7_n_0 ),
        .O(y[5]));
  LUT6 #(
    .INIT(64'hFFFF008E8E008E00)) 
    \y_out[5]_i_10 
       (.I0(\y_out[2]_i_8_n_0 ),
        .I1(\y_out[2]_i_9_n_0 ),
        .I2(\y_out[5]_i_14_n_0 ),
        .I3(\y_out[5]_i_15_n_0 ),
        .I4(\y_out[6]_i_19_n_0 ),
        .I5(\y_out[6]_i_20_n_0 ),
        .O(\y_out[5]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h000017FFFF17FF17)) 
    \y_out[5]_i_11 
       (.I0(\y_out[6]_i_15_n_0 ),
        .I1(\y_out[6]_i_16_n_0 ),
        .I2(\y_out[5]_i_16_n_0 ),
        .I3(\y_out[5]_i_17_n_0 ),
        .I4(\y_out[6]_i_4_n_0 ),
        .I5(\y_out[6]_i_3_n_0 ),
        .O(\y_out[5]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \y_out[5]_i_12 
       (.I0(\y_out[5]_i_18_n_0 ),
        .I1(x_q[54]),
        .I2(x_q[55]),
        .I3(x_q[52]),
        .I4(x_q[53]),
        .I5(\y_out[6]_i_21_n_0 ),
        .O(\y_out[5]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \y_out[5]_i_13 
       (.I0(\y_out[6]_i_8_n_0 ),
        .I1(\y_out[5]_i_19_n_0 ),
        .I2(x_q[22]),
        .I3(x_q[23]),
        .I4(x_q[20]),
        .I5(x_q[21]),
        .O(\y_out[5]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h6006F66FF66FF66F)) 
    \y_out[5]_i_14 
       (.I0(\y_out[6]_i_41_n_0 ),
        .I1(\y_out[5]_i_20_n_0 ),
        .I2(\y_out[5]_i_21_n_0 ),
        .I3(\y_out[2]_i_10_n_0 ),
        .I4(\y_out[0]_i_3_n_0 ),
        .I5(\y_out[0]_i_2_n_0 ),
        .O(\y_out[5]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hBFBFBFABBFABABAB)) 
    \y_out[5]_i_15 
       (.I0(\y_out[6]_i_19_n_0 ),
        .I1(\y_out[6]_i_35_n_0 ),
        .I2(\y_out[6]_i_34_n_0 ),
        .I3(\y_out[2]_i_11_n_0 ),
        .I4(\y_out[2]_i_12_n_0 ),
        .I5(\y_out[2]_i_10_n_0 ),
        .O(\y_out[5]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h6000F666F6666000)) 
    \y_out[5]_i_16 
       (.I0(\y_out[1]_i_19_n_0 ),
        .I1(\y_out[2]_i_13_n_0 ),
        .I2(\y_out[1]_i_3_n_0 ),
        .I3(\y_out[1]_i_2_n_0 ),
        .I4(\y_out[2]_i_14_n_0 ),
        .I5(\y_out[1]_i_16_n_0 ),
        .O(\y_out[5]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h00000000B222BBB2)) 
    \y_out[5]_i_17 
       (.I0(\y_out[6]_i_14_n_0 ),
        .I1(\y_out[6]_i_13_n_0 ),
        .I2(\y_out[1]_i_18_n_0 ),
        .I3(\y_out[1]_i_17_n_0 ),
        .I4(\y_out[1]_i_16_n_0 ),
        .I5(\y_out[6]_i_4_n_0 ),
        .O(\y_out[5]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[5]_i_18 
       (.I0(x_q[50]),
        .I1(x_q[51]),
        .I2(x_q[48]),
        .I3(x_q[49]),
        .O(\y_out[5]_i_18_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[5]_i_19 
       (.I0(x_q[18]),
        .I1(x_q[19]),
        .I2(x_q[16]),
        .I3(x_q[17]),
        .O(\y_out[5]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hD4)) 
    \y_out[5]_i_2 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\y_out[2]_i_3_n_0 ),
        .I2(\y_out[2]_i_4_n_0 ),
        .O(\y_out[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6999666966696999)) 
    \y_out[5]_i_20 
       (.I0(\y_out[6]_i_58_n_0 ),
        .I1(\y_out[6]_i_60_n_0 ),
        .I2(\y_out[0]_i_7_n_0 ),
        .I3(\y_out[0]_i_6_n_0 ),
        .I4(\y_out[0]_i_5_n_0 ),
        .I5(\y_out[0]_i_4_n_0 ),
        .O(\y_out[5]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h9666999699969666)) 
    \y_out[5]_i_21 
       (.I0(\y_out[6]_i_50_n_0 ),
        .I1(\y_out[6]_i_51_n_0 ),
        .I2(\y_out[0]_i_11_n_0 ),
        .I3(\y_out[0]_i_10_n_0 ),
        .I4(\y_out[0]_i_9_n_0 ),
        .I5(\y_out[0]_i_8_n_0 ),
        .O(\y_out[5]_i_21_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[5]_i_3 
       (.I0(\y_out[5]_i_8_n_0 ),
        .I1(\y_out[6]_i_6_n_0 ),
        .I2(\y_out[6]_i_5_n_0 ),
        .O(\y_out[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[5]_i_4 
       (.I0(\y_out[5]_i_9_n_0 ),
        .I1(\y_out[6]_i_17_n_0 ),
        .I2(\y_out[6]_i_18_n_0 ),
        .O(\y_out[5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h807F8080)) 
    \y_out[5]_i_5 
       (.I0(\y_out[6]_i_22_n_0 ),
        .I1(\y_out[6]_i_21_n_0 ),
        .I2(\y_out[5]_i_10_n_0 ),
        .I3(\y_out[5]_i_11_n_0 ),
        .I4(\y_out[6]_i_2_n_0 ),
        .O(\y_out[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00171717FFE8E8E8)) 
    \y_out[5]_i_6 
       (.I0(\y_out[6]_i_17_n_0 ),
        .I1(\y_out[6]_i_18_n_0 ),
        .I2(\y_out[5]_i_9_n_0 ),
        .I3(\y_out[6]_i_19_n_0 ),
        .I4(\y_out[6]_i_20_n_0 ),
        .I5(\y_out[5]_i_12_n_0 ),
        .O(\y_out[5]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFF2B2B2B00D4D4D4)) 
    \y_out[5]_i_7 
       (.I0(\y_out[5]_i_8_n_0 ),
        .I1(\y_out[6]_i_6_n_0 ),
        .I2(\y_out[6]_i_5_n_0 ),
        .I3(\y_out[6]_i_4_n_0 ),
        .I4(\y_out[6]_i_3_n_0 ),
        .I5(\y_out[5]_i_13_n_0 ),
        .O(\y_out[5]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \y_out[5]_i_8 
       (.I0(\y_out[6]_i_9_n_0 ),
        .I1(\y_out[6]_i_8_n_0 ),
        .O(\y_out[5]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \y_out[5]_i_9 
       (.I0(\y_out[6]_i_22_n_0 ),
        .I1(\y_out[6]_i_21_n_0 ),
        .O(\y_out[5]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h808080AA00000000)) 
    \y_out[6]_i_1 
       (.I0(\y_out[6]_i_2_n_0 ),
        .I1(\y_out[6]_i_3_n_0 ),
        .I2(\y_out[6]_i_4_n_0 ),
        .I3(\y_out[6]_i_5_n_0 ),
        .I4(\y_out[6]_i_6_n_0 ),
        .I5(\y_out[6]_i_7_n_0 ),
        .O(y[6]));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_10 
       (.I0(x_q[10]),
        .I1(x_q[11]),
        .I2(x_q[8]),
        .I3(x_q[9]),
        .O(\y_out[6]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_11 
       (.I0(x_q[2]),
        .I1(x_q[3]),
        .I2(x_q[0]),
        .I3(x_q[1]),
        .O(\y_out[6]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'hD4)) 
    \y_out[6]_i_12 
       (.I0(\y_out[1]_i_16_n_0 ),
        .I1(\y_out[1]_i_17_n_0 ),
        .I2(\y_out[1]_i_18_n_0 ),
        .O(\y_out[6]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h555555559AAA5999)) 
    \y_out[6]_i_13 
       (.I0(\y_out[6]_i_27_n_0 ),
        .I1(\y_out[6]_i_28_n_0 ),
        .I2(\y_out[1]_i_15_n_0 ),
        .I3(\y_out[1]_i_14_n_0 ),
        .I4(\y_out[6]_i_29_n_0 ),
        .I5(\y_out[6]_i_11_n_0 ),
        .O(\y_out[6]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAAA9A9A9A9999999)) 
    \y_out[6]_i_14 
       (.I0(\y_out[6]_i_30_n_0 ),
        .I1(\y_out[6]_i_10_n_0 ),
        .I2(\y_out[6]_i_31_n_0 ),
        .I3(\y_out[1]_i_13_n_0 ),
        .I4(\y_out[1]_i_12_n_0 ),
        .I5(\y_out[6]_i_32_n_0 ),
        .O(\y_out[6]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hA665599A)) 
    \y_out[6]_i_15 
       (.I0(\y_out[6]_i_24_n_0 ),
        .I1(\y_out[1]_i_19_n_0 ),
        .I2(\y_out[1]_i_20_n_0 ),
        .I3(\y_out[1]_i_21_n_0 ),
        .I4(\y_out[6]_i_25_n_0 ),
        .O(\y_out[6]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hA665599A)) 
    \y_out[6]_i_16 
       (.I0(\y_out[6]_i_14_n_0 ),
        .I1(\y_out[1]_i_16_n_0 ),
        .I2(\y_out[1]_i_17_n_0 ),
        .I3(\y_out[1]_i_18_n_0 ),
        .I4(\y_out[6]_i_13_n_0 ),
        .O(\y_out[6]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hF880FFF0F000F880)) 
    \y_out[6]_i_17 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[2]_i_8_n_0 ),
        .I3(\y_out[2]_i_9_n_0 ),
        .I4(\y_out[2]_i_6_n_0 ),
        .I5(\y_out[2]_i_5_n_0 ),
        .O(\y_out[6]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'h5555A665)) 
    \y_out[6]_i_18 
       (.I0(\y_out[6]_i_20_n_0 ),
        .I1(\y_out[6]_i_33_n_0 ),
        .I2(\y_out[6]_i_34_n_0 ),
        .I3(\y_out[6]_i_35_n_0 ),
        .I4(\y_out[6]_i_19_n_0 ),
        .O(\y_out[6]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_19 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[39]),
        .I3(x_q[38]),
        .I4(\y_out[6]_i_36_n_0 ),
        .O(\y_out[6]_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \y_out[6]_i_2 
       (.I0(\y_out[6]_i_8_n_0 ),
        .I1(\y_out[6]_i_9_n_0 ),
        .O(\y_out[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_20 
       (.I0(x_q[45]),
        .I1(x_q[44]),
        .I2(x_q[47]),
        .I3(x_q[46]),
        .I4(\y_out[6]_i_37_n_0 ),
        .O(\y_out[6]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_21 
       (.I0(x_q[61]),
        .I1(x_q[60]),
        .I2(x_q[63]),
        .I3(x_q[62]),
        .I4(\y_out[6]_i_38_n_0 ),
        .O(\y_out[6]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hFFEFEFEEEEAEAEAA)) 
    \y_out[6]_i_22 
       (.I0(\y_out[6]_i_39_n_0 ),
        .I1(\y_out[6]_i_40_n_0 ),
        .I2(\y_out[6]_i_41_n_0 ),
        .I3(\y_out[6]_i_42_n_0 ),
        .I4(\y_out[6]_i_43_n_0 ),
        .I5(\y_out[6]_i_44_n_0 ),
        .O(\y_out[6]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_23 
       (.I0(x_q[26]),
        .I1(x_q[27]),
        .I2(x_q[24]),
        .I3(x_q[25]),
        .O(\y_out[6]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h9A999999AA9A9A9A)) 
    \y_out[6]_i_24 
       (.I0(\y_out[6]_i_45_n_0 ),
        .I1(\y_out[6]_i_23_n_0 ),
        .I2(\y_out[1]_i_22_n_0 ),
        .I3(\y_out[1]_i_9_n_0 ),
        .I4(\y_out[1]_i_8_n_0 ),
        .I5(\y_out[6]_i_46_n_0 ),
        .O(\y_out[6]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h555555559AAA5999)) 
    \y_out[6]_i_25 
       (.I0(\y_out[6]_i_47_n_0 ),
        .I1(\y_out[1]_i_23_n_0 ),
        .I2(\y_out[1]_i_11_n_0 ),
        .I3(\y_out[1]_i_10_n_0 ),
        .I4(\y_out[6]_i_48_n_0 ),
        .I5(\y_out[5]_i_19_n_0 ),
        .O(\y_out[6]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_26 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[23]),
        .I3(x_q[22]),
        .I4(\y_out[5]_i_19_n_0 ),
        .O(\y_out[6]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_27 
       (.I0(x_q[6]),
        .I1(x_q[7]),
        .I2(x_q[4]),
        .I3(x_q[5]),
        .O(\y_out[6]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_28 
       (.I0(x_q[1]),
        .I1(x_q[0]),
        .I2(x_q[3]),
        .I3(x_q[2]),
        .O(\y_out[6]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_29 
       (.I0(x_q[6]),
        .I1(x_q[7]),
        .I2(x_q[4]),
        .I3(x_q[5]),
        .O(\y_out[6]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_3 
       (.I0(x_q[15]),
        .I1(x_q[14]),
        .I2(x_q[13]),
        .I3(x_q[12]),
        .I4(\y_out[6]_i_10_n_0 ),
        .O(\y_out[6]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_30 
       (.I0(x_q[12]),
        .I1(x_q[13]),
        .I2(x_q[14]),
        .I3(x_q[15]),
        .O(\y_out[6]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_31 
       (.I0(x_q[9]),
        .I1(x_q[8]),
        .I2(x_q[10]),
        .I3(x_q[11]),
        .O(\y_out[6]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_32 
       (.I0(x_q[15]),
        .I1(x_q[14]),
        .I2(x_q[13]),
        .I3(x_q[12]),
        .O(\y_out[6]_i_32_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_33 
       (.I0(\y_out[2]_i_10_n_0 ),
        .I1(\y_out[2]_i_12_n_0 ),
        .I2(\y_out[2]_i_11_n_0 ),
        .O(\y_out[6]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAA999A9999999)) 
    \y_out[6]_i_34 
       (.I0(\y_out[6]_i_49_n_0 ),
        .I1(\y_out[6]_i_36_n_0 ),
        .I2(\y_out[0]_i_11_n_0 ),
        .I3(\y_out[0]_i_10_n_0 ),
        .I4(\y_out[6]_i_50_n_0 ),
        .I5(\y_out[6]_i_51_n_0 ),
        .O(\y_out[6]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hAA9A9A9A9A999999)) 
    \y_out[6]_i_35 
       (.I0(\y_out[6]_i_52_n_0 ),
        .I1(\y_out[6]_i_37_n_0 ),
        .I2(\y_out[6]_i_53_n_0 ),
        .I3(\y_out[0]_i_9_n_0 ),
        .I4(\y_out[0]_i_8_n_0 ),
        .I5(\y_out[6]_i_54_n_0 ),
        .O(\y_out[6]_i_35_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_36 
       (.I0(x_q[34]),
        .I1(x_q[35]),
        .I2(x_q[32]),
        .I3(x_q[33]),
        .O(\y_out[6]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_37 
       (.I0(x_q[42]),
        .I1(x_q[43]),
        .I2(x_q[40]),
        .I3(x_q[41]),
        .O(\y_out[6]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_38 
       (.I0(x_q[58]),
        .I1(x_q[59]),
        .I2(x_q[56]),
        .I3(x_q[57]),
        .O(\y_out[6]_i_38_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_39 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[55]),
        .I3(x_q[54]),
        .I4(\y_out[5]_i_18_n_0 ),
        .O(\y_out[6]_i_39_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_4 
       (.I0(x_q[5]),
        .I1(x_q[4]),
        .I2(x_q[7]),
        .I3(x_q[6]),
        .I4(\y_out[6]_i_11_n_0 ),
        .O(\y_out[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5555555595A9A9A9)) 
    \y_out[6]_i_40 
       (.I0(\y_out[6]_i_55_n_0 ),
        .I1(\y_out[6]_i_56_n_0 ),
        .I2(\y_out[6]_i_57_n_0 ),
        .I3(\y_out[0]_i_5_n_0 ),
        .I4(\y_out[0]_i_4_n_0 ),
        .I5(\y_out[6]_i_38_n_0 ),
        .O(\y_out[6]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'hA99595569556566A)) 
    \y_out[6]_i_41 
       (.I0(\y_out[6]_i_57_n_0 ),
        .I1(x_q[61]),
        .I2(x_q[60]),
        .I3(x_q[63]),
        .I4(x_q[62]),
        .I5(\y_out[0]_i_4_n_0 ),
        .O(\y_out[6]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h0660)) 
    \y_out[6]_i_42 
       (.I0(\y_out[0]_i_4_n_0 ),
        .I1(\y_out[0]_i_5_n_0 ),
        .I2(\y_out[0]_i_6_n_0 ),
        .I3(\y_out[0]_i_7_n_0 ),
        .O(\y_out[6]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'hE8818117177E7EE8)) 
    \y_out[6]_i_43 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[55]),
        .I3(x_q[54]),
        .I4(\y_out[0]_i_6_n_0 ),
        .I5(\y_out[6]_i_58_n_0 ),
        .O(\y_out[6]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h55555555599A9A9A)) 
    \y_out[6]_i_44 
       (.I0(\y_out[6]_i_59_n_0 ),
        .I1(\y_out[6]_i_60_n_0 ),
        .I2(\y_out[6]_i_58_n_0 ),
        .I3(\y_out[0]_i_7_n_0 ),
        .I4(\y_out[0]_i_6_n_0 ),
        .I5(\y_out[5]_i_18_n_0 ),
        .O(\y_out[6]_i_44_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_45 
       (.I0(x_q[30]),
        .I1(x_q[31]),
        .I2(x_q[28]),
        .I3(x_q[29]),
        .O(\y_out[6]_i_45_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_46 
       (.I0(x_q[29]),
        .I1(x_q[28]),
        .I2(x_q[31]),
        .I3(x_q[30]),
        .O(\y_out[6]_i_46_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_47 
       (.I0(x_q[22]),
        .I1(x_q[23]),
        .I2(x_q[20]),
        .I3(x_q[21]),
        .O(\y_out[6]_i_47_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_48 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[23]),
        .I3(x_q[22]),
        .O(\y_out[6]_i_48_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_49 
       (.I0(x_q[38]),
        .I1(x_q[39]),
        .I2(x_q[36]),
        .I3(x_q[37]),
        .O(\y_out[6]_i_49_n_0 ));
  LUT5 #(
    .INIT(32'h9A99AA9A)) 
    \y_out[6]_i_5 
       (.I0(\y_out[6]_i_3_n_0 ),
        .I1(\y_out[6]_i_4_n_0 ),
        .I2(\y_out[6]_i_12_n_0 ),
        .I3(\y_out[6]_i_13_n_0 ),
        .I4(\y_out[6]_i_14_n_0 ),
        .O(\y_out[6]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_50 
       (.I0(x_q[33]),
        .I1(x_q[32]),
        .I2(x_q[35]),
        .I3(x_q[34]),
        .O(\y_out[6]_i_50_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_51 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .I3(x_q[39]),
        .O(\y_out[6]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_52 
       (.I0(x_q[46]),
        .I1(x_q[47]),
        .I2(x_q[44]),
        .I3(x_q[45]),
        .O(\y_out[6]_i_52_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_53 
       (.I0(x_q[41]),
        .I1(x_q[40]),
        .I2(x_q[43]),
        .I3(x_q[42]),
        .O(\y_out[6]_i_53_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_54 
       (.I0(x_q[45]),
        .I1(x_q[44]),
        .I2(x_q[46]),
        .I3(x_q[47]),
        .O(\y_out[6]_i_54_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_55 
       (.I0(x_q[62]),
        .I1(x_q[63]),
        .I2(x_q[60]),
        .I3(x_q[61]),
        .O(\y_out[6]_i_55_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_56 
       (.I0(x_q[62]),
        .I1(x_q[63]),
        .I2(x_q[60]),
        .I3(x_q[61]),
        .O(\y_out[6]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_57 
       (.I0(x_q[57]),
        .I1(x_q[56]),
        .I2(x_q[59]),
        .I3(x_q[58]),
        .O(\y_out[6]_i_57_n_0 ));
  LUT4 #(
    .INIT(16'h7EE8)) 
    \y_out[6]_i_58 
       (.I0(x_q[49]),
        .I1(x_q[48]),
        .I2(x_q[51]),
        .I3(x_q[50]),
        .O(\y_out[6]_i_58_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \y_out[6]_i_59 
       (.I0(x_q[54]),
        .I1(x_q[55]),
        .I2(x_q[52]),
        .I3(x_q[53]),
        .O(\y_out[6]_i_59_n_0 ));
  LUT6 #(
    .INIT(64'h000F077F077F0FFF)) 
    \y_out[6]_i_6 
       (.I0(\y_out[1]_i_2_n_0 ),
        .I1(\y_out[1]_i_3_n_0 ),
        .I2(\y_out[6]_i_15_n_0 ),
        .I3(\y_out[6]_i_16_n_0 ),
        .I4(\y_out[1]_i_7_n_0 ),
        .I5(\y_out[1]_i_6_n_0 ),
        .O(\y_out[6]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8117)) 
    \y_out[6]_i_60 
       (.I0(x_q[54]),
        .I1(x_q[55]),
        .I2(x_q[52]),
        .I3(x_q[53]),
        .O(\y_out[6]_i_60_n_0 ));
  LUT6 #(
    .INIT(64'hF888000000000000)) 
    \y_out[6]_i_7 
       (.I0(\y_out[6]_i_17_n_0 ),
        .I1(\y_out[6]_i_18_n_0 ),
        .I2(\y_out[6]_i_19_n_0 ),
        .I3(\y_out[6]_i_20_n_0 ),
        .I4(\y_out[6]_i_21_n_0 ),
        .I5(\y_out[6]_i_22_n_0 ),
        .O(\y_out[6]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \y_out[6]_i_8 
       (.I0(x_q[29]),
        .I1(x_q[28]),
        .I2(x_q[31]),
        .I3(x_q[30]),
        .I4(\y_out[6]_i_23_n_0 ),
        .O(\y_out[6]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h00000000B222BBB2)) 
    \y_out[6]_i_9 
       (.I0(\y_out[6]_i_24_n_0 ),
        .I1(\y_out[6]_i_25_n_0 ),
        .I2(\y_out[1]_i_21_n_0 ),
        .I3(\y_out[1]_i_20_n_0 ),
        .I4(\y_out[1]_i_19_n_0 ),
        .I5(\y_out[6]_i_26_n_0 ),
        .O(\y_out[6]_i_9_n_0 ));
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
