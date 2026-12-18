// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 17 19:42:42 2026
// Host        : <host> running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -sdf_anno true -force results/runs/P1_csa_64_L-_rebuilt_T7.0_S1/post_route.v
// Design      : top_csa_64
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "17a35d30" *) 
(* NotValidForBitStream *)
module top_csa_64
   (clk,
    x_in,
    y_out);
  input clk;
  input [63:0]x_in;
  output [6:0]y_out;

  wire clk;
  wire \dut/c100 ;
  wire \dut/c102 ;
  wire \dut/c104 ;
  wire \dut/c106 ;
  wire \dut/c108 ;
  wire \dut/c110 ;
  wire \dut/c12 ;
  wire \dut/c14 ;
  wire \dut/c16 ;
  wire \dut/c18 ;
  wire \dut/c2 ;
  wire \dut/c20 ;
  wire \dut/c22 ;
  wire \dut/c24 ;
  wire \dut/c26 ;
  wire \dut/c28 ;
  wire \dut/c30 ;
  wire \dut/c32 ;
  wire \dut/c34 ;
  wire \dut/c36 ;
  wire \dut/c38 ;
  wire \dut/c42 ;
  wire \dut/c44 ;
  wire \dut/c46 ;
  wire \dut/c48 ;
  wire \dut/c50 ;
  wire \dut/c52 ;
  wire \dut/c54 ;
  wire \dut/c56 ;
  wire \dut/c58 ;
  wire \dut/c6 ;
  wire \dut/c60 ;
  wire \dut/c62 ;
  wire \dut/c64 ;
  wire \dut/c66 ;
  wire \dut/c68 ;
  wire \dut/c70 ;
  wire \dut/c72 ;
  wire \dut/c74 ;
  wire \dut/c76 ;
  wire \dut/c78 ;
  wire \dut/c8 ;
  wire \dut/c80 ;
  wire \dut/c82 ;
  wire \dut/c84 ;
  wire \dut/c88 ;
  wire \dut/c90 ;
  wire \dut/c92 ;
  wire \dut/c96 ;
  wire \dut/c98 ;
  wire \dut/s1 ;
  wire \dut/s101 ;
  wire \dut/s105 ;
  wire \dut/s107 ;
  wire \dut/s11 ;
  wire \dut/s13 ;
  wire \dut/s15 ;
  wire \dut/s17 ;
  wire \dut/s19 ;
  wire \dut/s21 ;
  wire \dut/s23 ;
  wire \dut/s25 ;
  wire \dut/s27 ;
  wire \dut/s29 ;
  wire \dut/s3 ;
  wire \dut/s31 ;
  wire \dut/s33 ;
  wire \dut/s35 ;
  wire \dut/s37 ;
  wire \dut/s41 ;
  wire \dut/s49 ;
  wire \dut/s5 ;
  wire \dut/s51 ;
  wire \dut/s53 ;
  wire \dut/s55 ;
  wire \dut/s57 ;
  wire \dut/s59 ;
  wire \dut/s61 ;
  wire \dut/s63 ;
  wire \dut/s65 ;
  wire \dut/s67 ;
  wire \dut/s69 ;
  wire \dut/s7 ;
  wire \dut/s71 ;
  wire \dut/s81 ;
  wire \dut/s83 ;
  wire \dut/s85 ;
  wire \dut/s89 ;
  wire \dut/s9 ;
  wire \dut/s91 ;
  wire \dut/s95 ;
  wire \dut/s97 ;
  wire \dut/s99 ;
  wire opb;
  wire [63:0]x_in;
  wire [62:0]x_q;
  wire [6:0]y;
  wire [6:0]y_out;
  wire \y_out[0]_i_13_n_0 ;
  wire \y_out[0]_i_16_n_0 ;
  wire \y_out[0]_i_18_n_0 ;
  wire \y_out[2]_i_2_n_0 ;
  wire \y_out[3]_i_11_n_0 ;
  wire \y_out[3]_i_17_n_0 ;
  wire \y_out[3]_i_19_n_0 ;
  wire \y_out[3]_i_20_n_0 ;
  wire \y_out[3]_i_2_n_0 ;
  wire \y_out[6]_i_45_n_0 ;
  wire \y_out[6]_i_58_n_0 ;
  wire \y_out[6]_i_5_n_0 ;
  wire \y_out[6]_i_61_n_0 ;
  wire \y_out[6]_i_63_n_0 ;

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
        .Q(opb),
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
       (.I0(\dut/s53 ),
        .I1(\dut/s49 ),
        .I2(\dut/s51 ),
        .I3(\dut/s71 ),
        .I4(\dut/s55 ),
        .I5(opb),
        .O(y[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_10 
       (.I0(x_q[34]),
        .I1(x_q[33]),
        .I2(x_q[35]),
        .O(\dut/s23 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_11 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .O(\dut/s25 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_12 
       (.I0(x_q[43]),
        .I1(x_q[42]),
        .I2(x_q[44]),
        .O(\dut/s29 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_13 
       (.I0(x_q[17]),
        .I1(x_q[15]),
        .I2(x_q[16]),
        .I3(x_q[11]),
        .I4(x_q[9]),
        .I5(x_q[10]),
        .O(\y_out[0]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_14 
       (.I0(x_q[13]),
        .I1(x_q[12]),
        .I2(x_q[14]),
        .O(\dut/s9 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_15 
       (.I0(x_q[4]),
        .I1(x_q[3]),
        .I2(x_q[5]),
        .O(\dut/s3 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_16 
       (.I0(x_q[8]),
        .I1(x_q[6]),
        .I2(x_q[7]),
        .I3(x_q[2]),
        .I4(x_q[0]),
        .I5(x_q[1]),
        .O(\y_out[0]_i_16_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_17 
       (.I0(x_q[22]),
        .I1(x_q[21]),
        .I2(x_q[23]),
        .O(\dut/s15 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_18 
       (.I0(x_q[26]),
        .I1(x_q[24]),
        .I2(x_q[25]),
        .I3(x_q[20]),
        .I4(x_q[18]),
        .I5(x_q[19]),
        .O(\y_out[0]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_19 
       (.I0(x_q[55]),
        .I1(x_q[54]),
        .I2(x_q[56]),
        .O(\dut/s37 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_2 
       (.I0(x_q[50]),
        .I1(x_q[48]),
        .I2(x_q[49]),
        .I3(\dut/s31 ),
        .I4(\dut/s35 ),
        .O(\dut/s53 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_20 
       (.I0(x_q[61]),
        .I1(x_q[60]),
        .I2(x_q[62]),
        .O(\dut/s41 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_3 
       (.I0(x_q[32]),
        .I1(x_q[30]),
        .I2(x_q[31]),
        .I3(\dut/s19 ),
        .I4(\dut/s23 ),
        .O(\dut/s49 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_4 
       (.I0(x_q[41]),
        .I1(x_q[39]),
        .I2(x_q[40]),
        .I3(\dut/s25 ),
        .I4(\dut/s29 ),
        .O(\dut/s51 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_5 
       (.I0(\y_out[0]_i_13_n_0 ),
        .I1(\dut/s9 ),
        .I2(\dut/s3 ),
        .I3(\y_out[0]_i_16_n_0 ),
        .I4(\dut/s15 ),
        .I5(\y_out[0]_i_18_n_0 ),
        .O(\dut/s71 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_6 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(\dut/s37 ),
        .I4(\dut/s41 ),
        .O(\dut/s55 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_7 
       (.I0(x_q[46]),
        .I1(x_q[45]),
        .I2(x_q[47]),
        .O(\dut/s31 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_8 
       (.I0(x_q[52]),
        .I1(x_q[51]),
        .I2(x_q[53]),
        .O(\dut/s35 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_9 
       (.I0(x_q[28]),
        .I1(x_q[27]),
        .I2(x_q[29]),
        .O(\dut/s19 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_1 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\dut/s69 ),
        .I2(\dut/s97 ),
        .I3(\dut/s67 ),
        .O(y[1]));
  LUT6 #(
    .INIT(64'h6CC9C9939336366C)) 
    \y_out[2]_i_1 
       (.I0(\y_out[2]_i_2_n_0 ),
        .I1(\dut/c70 ),
        .I2(\dut/s69 ),
        .I3(\dut/s97 ),
        .I4(\dut/s67 ),
        .I5(\dut/s105 ),
        .O(y[2]));
  LUT6 #(
    .INIT(64'h8228288228828228)) 
    \y_out[2]_i_2 
       (.I0(opb),
        .I1(\dut/s55 ),
        .I2(\dut/s71 ),
        .I3(\dut/s51 ),
        .I4(\dut/s49 ),
        .I5(\dut/s53 ),
        .O(\y_out[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[2]_i_3 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(\dut/c38 ),
        .I4(\dut/c42 ),
        .O(\dut/s69 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[2]_i_4 
       (.I0(\dut/s89 ),
        .I1(\dut/c88 ),
        .I2(\dut/s91 ),
        .O(\dut/s97 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[2]_i_5 
       (.I0(x_q[50]),
        .I1(x_q[48]),
        .I2(x_q[49]),
        .I3(\dut/c32 ),
        .I4(\dut/c36 ),
        .O(\dut/s67 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[2]_i_6 
       (.I0(x_q[46]),
        .I1(x_q[45]),
        .I2(x_q[47]),
        .O(\dut/c32 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[2]_i_7 
       (.I0(x_q[52]),
        .I1(x_q[51]),
        .I2(x_q[53]),
        .O(\dut/c36 ));
  LUT6 #(
    .INIT(64'h6CC9C9939336366C)) 
    \y_out[3]_i_1 
       (.I0(\y_out[3]_i_2_n_0 ),
        .I1(\dut/s107 ),
        .I2(\dut/c70 ),
        .I3(\dut/c104 ),
        .I4(\dut/s105 ),
        .I5(\dut/c106 ),
        .O(y[3]));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_10 
       (.I0(x_q[61]),
        .I1(x_q[60]),
        .I2(x_q[62]),
        .O(\dut/c42 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[3]_i_11 
       (.I0(\dut/s35 ),
        .I1(\dut/s31 ),
        .I2(\dut/s33 ),
        .I3(\dut/s23 ),
        .I4(\dut/s19 ),
        .I5(\dut/s21 ),
        .O(\y_out[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_12 
       (.I0(\y_out[6]_i_58_n_0 ),
        .I1(\dut/c22 ),
        .I2(\dut/c16 ),
        .I3(\y_out[6]_i_61_n_0 ),
        .I4(\dut/c28 ),
        .I5(\y_out[6]_i_63_n_0 ),
        .O(\dut/s81 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[3]_i_13 
       (.I0(\y_out[3]_i_17_n_0 ),
        .I1(\dut/s27 ),
        .I2(\dut/s21 ),
        .I3(\y_out[3]_i_19_n_0 ),
        .I4(\dut/s33 ),
        .I5(\y_out[3]_i_20_n_0 ),
        .O(\dut/c74 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[3]_i_14 
       (.I0(\y_out[0]_i_13_n_0 ),
        .I1(\dut/s9 ),
        .I2(\dut/s3 ),
        .I3(\y_out[0]_i_16_n_0 ),
        .I4(\dut/s15 ),
        .I5(\y_out[0]_i_18_n_0 ),
        .O(\dut/c72 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_15 
       (.I0(x_q[49]),
        .I1(x_q[48]),
        .I2(x_q[50]),
        .O(\dut/s33 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_16 
       (.I0(x_q[31]),
        .I1(x_q[30]),
        .I2(x_q[32]),
        .O(\dut/s21 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_17 
       (.I0(x_q[44]),
        .I1(x_q[42]),
        .I2(x_q[43]),
        .I3(x_q[38]),
        .I4(x_q[36]),
        .I5(x_q[37]),
        .O(\y_out[3]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_18 
       (.I0(x_q[40]),
        .I1(x_q[39]),
        .I2(x_q[41]),
        .O(\dut/s27 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_19 
       (.I0(x_q[35]),
        .I1(x_q[33]),
        .I2(x_q[34]),
        .I3(x_q[29]),
        .I4(x_q[27]),
        .I5(x_q[28]),
        .O(\y_out[3]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h9669699600000000)) 
    \y_out[3]_i_2 
       (.I0(\dut/s69 ),
        .I1(\dut/s91 ),
        .I2(\dut/c88 ),
        .I3(\dut/s89 ),
        .I4(\dut/s67 ),
        .I5(\y_out[2]_i_2_n_0 ),
        .O(\y_out[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_20 
       (.I0(x_q[53]),
        .I1(x_q[51]),
        .I2(x_q[52]),
        .I3(x_q[47]),
        .I4(x_q[45]),
        .I5(x_q[46]),
        .O(\y_out[3]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[3]_i_3 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(\dut/c38 ),
        .I4(\dut/c42 ),
        .O(\dut/c70 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[3]_i_4 
       (.I0(\dut/s67 ),
        .I1(\dut/s89 ),
        .I2(\dut/c88 ),
        .I3(\dut/s91 ),
        .I4(\dut/s69 ),
        .O(\dut/c104 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_5 
       (.I0(\dut/s99 ),
        .I1(\dut/c98 ),
        .I2(\dut/s95 ),
        .O(\dut/s105 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_6 
       (.I0(\dut/s59 ),
        .I1(\dut/c56 ),
        .I2(\dut/s57 ),
        .I3(\dut/c52 ),
        .I4(\y_out[3]_i_11_n_0 ),
        .I5(\dut/s81 ),
        .O(\dut/s91 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_7 
       (.I0(\dut/s53 ),
        .I1(\dut/s49 ),
        .I2(\dut/s51 ),
        .I3(\dut/s71 ),
        .I4(\dut/s55 ),
        .O(\dut/c88 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[3]_i_8 
       (.I0(\dut/c74 ),
        .I1(\dut/c72 ),
        .I2(\dut/c46 ),
        .I3(\dut/c44 ),
        .I4(\dut/c48 ),
        .O(\dut/s89 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_9 
       (.I0(x_q[55]),
        .I1(x_q[54]),
        .I2(x_q[56]),
        .O(\dut/c38 ));
  LUT6 #(
    .INIT(64'h6CC9C9939336366C)) 
    \y_out[4]_i_1 
       (.I0(\y_out[6]_i_5_n_0 ),
        .I1(\dut/c102 ),
        .I2(\dut/s107 ),
        .I3(\dut/c110 ),
        .I4(\dut/c106 ),
        .I5(\dut/c108 ),
        .O(y[4]));
  LUT6 #(
    .INIT(64'h7FFEFEECECC8C880)) 
    \y_out[5]_i_1 
       (.I0(\y_out[6]_i_5_n_0 ),
        .I1(\dut/c102 ),
        .I2(\dut/s107 ),
        .I3(\dut/c110 ),
        .I4(\dut/c106 ),
        .I5(\dut/c108 ),
        .O(y[5]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \y_out[6]_i_1 
       (.I0(\dut/s107 ),
        .I1(\dut/c110 ),
        .I2(\dut/c106 ),
        .I3(\y_out[6]_i_5_n_0 ),
        .I4(\dut/c108 ),
        .I5(\dut/c102 ),
        .O(y[6]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_10 
       (.I0(x_q[50]),
        .I1(x_q[48]),
        .I2(x_q[49]),
        .I3(\dut/c32 ),
        .I4(\dut/c36 ),
        .O(\dut/c68 ));
  LUT5 #(
    .INIT(32'hA995566A)) 
    \y_out[6]_i_11 
       (.I0(\dut/c96 ),
        .I1(\dut/c78 ),
        .I2(\dut/c76 ),
        .I3(\dut/c80 ),
        .I4(\dut/c84 ),
        .O(\dut/s101 ));
  LUT5 #(
    .INIT(32'hE88E8EE8)) 
    \y_out[6]_i_12 
       (.I0(\dut/c92 ),
        .I1(\dut/c90 ),
        .I2(\dut/c78 ),
        .I3(\dut/c76 ),
        .I4(\dut/c80 ),
        .O(\dut/c100 ));
  LUT5 #(
    .INIT(32'hA995566A)) 
    \y_out[6]_i_13 
       (.I0(\dut/s83 ),
        .I1(\dut/s63 ),
        .I2(\dut/s61 ),
        .I3(\dut/s65 ),
        .I4(\dut/s85 ),
        .O(\dut/s95 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_14 
       (.I0(\dut/s89 ),
        .I1(\dut/c88 ),
        .I2(\dut/s91 ),
        .O(\dut/c98 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[6]_i_15 
       (.I0(\dut/c92 ),
        .I1(\dut/c90 ),
        .I2(\dut/c78 ),
        .I3(\dut/c76 ),
        .I4(\dut/c80 ),
        .O(\dut/s99 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_16 
       (.I0(\dut/c52 ),
        .I1(\dut/c50 ),
        .I2(\dut/c54 ),
        .O(\dut/c78 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_17 
       (.I0(\dut/c46 ),
        .I1(\dut/c44 ),
        .I2(\dut/c48 ),
        .O(\dut/c76 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_18 
       (.I0(\dut/s57 ),
        .I1(\dut/c56 ),
        .I2(\dut/s59 ),
        .O(\dut/c80 ));
  LUT6 #(
    .INIT(64'h9600FF96FF969600)) 
    \y_out[6]_i_19 
       (.I0(\dut/c62 ),
        .I1(\dut/c58 ),
        .I2(\dut/c60 ),
        .I3(\dut/c82 ),
        .I4(\dut/c66 ),
        .I5(\y_out[6]_i_45_n_0 ),
        .O(\dut/c96 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_2 
       (.I0(\dut/c66 ),
        .I1(\dut/c64 ),
        .I2(\dut/c68 ),
        .I3(\dut/s101 ),
        .I4(\dut/c100 ),
        .O(\dut/s107 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_20 
       (.I0(\dut/c60 ),
        .I1(\dut/c58 ),
        .I2(\dut/c62 ),
        .O(\dut/c84 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_21 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .O(\dut/c26 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_22 
       (.I0(x_q[43]),
        .I1(x_q[42]),
        .I2(x_q[44]),
        .O(\dut/c30 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_23 
       (.I0(x_q[28]),
        .I1(x_q[27]),
        .I2(x_q[29]),
        .O(\dut/c20 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_24 
       (.I0(x_q[34]),
        .I1(x_q[33]),
        .I2(x_q[35]),
        .O(\dut/c24 ));
  LUT6 #(
    .INIT(64'h96FFFF9600969600)) 
    \y_out[6]_i_25 
       (.I0(\dut/s59 ),
        .I1(\dut/c56 ),
        .I2(\dut/s57 ),
        .I3(\dut/c52 ),
        .I4(\y_out[3]_i_11_n_0 ),
        .I5(\dut/s81 ),
        .O(\dut/c92 ));
  LUT5 #(
    .INIT(32'hE88E8EE8)) 
    \y_out[6]_i_26 
       (.I0(\dut/c74 ),
        .I1(\dut/c72 ),
        .I2(\dut/c46 ),
        .I3(\dut/c44 ),
        .I4(\dut/c48 ),
        .O(\dut/c90 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_27 
       (.I0(\dut/c60 ),
        .I1(\dut/c58 ),
        .I2(\dut/c62 ),
        .O(\dut/s83 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_28 
       (.I0(x_q[32]),
        .I1(x_q[30]),
        .I2(x_q[31]),
        .I3(\dut/c20 ),
        .I4(\dut/c24 ),
        .O(\dut/s63 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_29 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[22]),
        .I3(\dut/c14 ),
        .I4(\dut/c18 ),
        .O(\dut/s61 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_3 
       (.I0(\dut/s95 ),
        .I1(\dut/c98 ),
        .I2(\dut/s99 ),
        .I3(\dut/c104 ),
        .I4(\dut/c70 ),
        .O(\dut/c110 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_30 
       (.I0(x_q[41]),
        .I1(x_q[39]),
        .I2(x_q[40]),
        .I3(\dut/c26 ),
        .I4(\dut/c30 ),
        .O(\dut/s65 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_31 
       (.I0(\dut/c66 ),
        .I1(\dut/c64 ),
        .I2(\dut/c68 ),
        .O(\dut/s85 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_32 
       (.I0(x_q[41]),
        .I1(x_q[39]),
        .I2(x_q[40]),
        .I3(\dut/s25 ),
        .I4(\dut/s29 ),
        .O(\dut/c52 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_33 
       (.I0(x_q[32]),
        .I1(x_q[30]),
        .I2(x_q[31]),
        .I3(\dut/s19 ),
        .I4(\dut/s23 ),
        .O(\dut/c50 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_34 
       (.I0(x_q[50]),
        .I1(x_q[48]),
        .I2(x_q[49]),
        .I3(\dut/s31 ),
        .I4(\dut/s35 ),
        .O(\dut/c54 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_35 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/s7 ),
        .I4(\dut/s11 ),
        .O(\dut/c46 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_36 
       (.I0(x_q[5]),
        .I1(x_q[3]),
        .I2(x_q[4]),
        .I3(\dut/s1 ),
        .I4(\dut/s5 ),
        .O(\dut/c44 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_37 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[22]),
        .I3(\dut/s13 ),
        .I4(\dut/s17 ),
        .O(\dut/c48 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_38 
       (.I0(x_q[5]),
        .I1(x_q[3]),
        .I2(x_q[4]),
        .I3(\dut/c2 ),
        .I4(\dut/c6 ),
        .O(\dut/s57 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_39 
       (.I0(x_q[59]),
        .I1(x_q[57]),
        .I2(x_q[58]),
        .I3(\dut/s37 ),
        .I4(\dut/s41 ),
        .O(\dut/c56 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_4 
       (.I0(\dut/s99 ),
        .I1(\dut/c98 ),
        .I2(\dut/s95 ),
        .O(\dut/c106 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_40 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/c8 ),
        .I4(\dut/c12 ),
        .O(\dut/s59 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_41 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[22]),
        .I3(\dut/c14 ),
        .I4(\dut/c18 ),
        .O(\dut/c62 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_42 
       (.I0(x_q[5]),
        .I1(x_q[3]),
        .I2(x_q[4]),
        .I3(\dut/c2 ),
        .I4(\dut/c6 ),
        .O(\dut/c58 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_43 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/c8 ),
        .I4(\dut/c12 ),
        .O(\dut/c60 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[6]_i_44 
       (.I0(\y_out[6]_i_58_n_0 ),
        .I1(\dut/c22 ),
        .I2(\dut/c16 ),
        .I3(\y_out[6]_i_61_n_0 ),
        .I4(\dut/c28 ),
        .I5(\y_out[6]_i_63_n_0 ),
        .O(\dut/c82 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_45 
       (.I0(\dut/c36 ),
        .I1(\dut/c32 ),
        .I2(\dut/c34 ),
        .I3(\dut/c24 ),
        .I4(\dut/c20 ),
        .I5(\dut/c22 ),
        .O(\y_out[6]_i_45_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_46 
       (.I0(x_q[19]),
        .I1(x_q[18]),
        .I2(x_q[20]),
        .O(\dut/c14 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_47 
       (.I0(x_q[25]),
        .I1(x_q[24]),
        .I2(x_q[26]),
        .O(\dut/c18 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_48 
       (.I0(x_q[10]),
        .I1(x_q[9]),
        .I2(x_q[11]),
        .O(\dut/s7 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_49 
       (.I0(x_q[16]),
        .I1(x_q[15]),
        .I2(x_q[17]),
        .O(\dut/s11 ));
  LUT6 #(
    .INIT(64'h9669699600000000)) 
    \y_out[6]_i_5 
       (.I0(\dut/c70 ),
        .I1(\dut/c104 ),
        .I2(\dut/s99 ),
        .I3(\dut/c98 ),
        .I4(\dut/s95 ),
        .I5(\y_out[3]_i_2_n_0 ),
        .O(\y_out[6]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_50 
       (.I0(x_q[1]),
        .I1(x_q[0]),
        .I2(x_q[2]),
        .O(\dut/s1 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_51 
       (.I0(x_q[7]),
        .I1(x_q[6]),
        .I2(x_q[8]),
        .O(\dut/s5 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_52 
       (.I0(x_q[19]),
        .I1(x_q[18]),
        .I2(x_q[20]),
        .O(\dut/s13 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_53 
       (.I0(x_q[25]),
        .I1(x_q[24]),
        .I2(x_q[26]),
        .O(\dut/s17 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_54 
       (.I0(x_q[1]),
        .I1(x_q[0]),
        .I2(x_q[2]),
        .O(\dut/c2 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_55 
       (.I0(x_q[7]),
        .I1(x_q[6]),
        .I2(x_q[8]),
        .O(\dut/c6 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_56 
       (.I0(x_q[10]),
        .I1(x_q[9]),
        .I2(x_q[11]),
        .O(\dut/c8 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_57 
       (.I0(x_q[16]),
        .I1(x_q[15]),
        .I2(x_q[17]),
        .O(\dut/c12 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_58 
       (.I0(x_q[35]),
        .I1(x_q[33]),
        .I2(x_q[34]),
        .I3(x_q[29]),
        .I4(x_q[27]),
        .I5(x_q[28]),
        .O(\y_out[6]_i_58_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_59 
       (.I0(x_q[31]),
        .I1(x_q[30]),
        .I2(x_q[32]),
        .O(\dut/c22 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_6 
       (.I0(\dut/c66 ),
        .I1(\dut/c64 ),
        .I2(\dut/c68 ),
        .I3(\dut/s101 ),
        .I4(\dut/c100 ),
        .O(\dut/c108 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_60 
       (.I0(x_q[22]),
        .I1(x_q[21]),
        .I2(x_q[23]),
        .O(\dut/c16 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_61 
       (.I0(x_q[26]),
        .I1(x_q[24]),
        .I2(x_q[25]),
        .I3(x_q[20]),
        .I4(x_q[18]),
        .I5(x_q[19]),
        .O(\y_out[6]_i_61_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_62 
       (.I0(x_q[40]),
        .I1(x_q[39]),
        .I2(x_q[41]),
        .O(\dut/c28 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_63 
       (.I0(x_q[44]),
        .I1(x_q[42]),
        .I2(x_q[43]),
        .I3(x_q[38]),
        .I4(x_q[36]),
        .I5(x_q[37]),
        .O(\y_out[6]_i_63_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_64 
       (.I0(x_q[49]),
        .I1(x_q[48]),
        .I2(x_q[50]),
        .O(\dut/c34 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_7 
       (.I0(\dut/c78 ),
        .I1(\dut/c76 ),
        .I2(\dut/c80 ),
        .I3(\dut/c96 ),
        .I4(\dut/c84 ),
        .O(\dut/c102 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_8 
       (.I0(x_q[41]),
        .I1(x_q[39]),
        .I2(x_q[40]),
        .I3(\dut/c26 ),
        .I4(\dut/c30 ),
        .O(\dut/c66 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_9 
       (.I0(x_q[32]),
        .I1(x_q[30]),
        .I2(x_q[31]),
        .I3(\dut/c20 ),
        .I4(\dut/c24 ),
        .O(\dut/c64 ));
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
