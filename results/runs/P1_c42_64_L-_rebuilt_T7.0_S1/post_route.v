// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 17 19:44:23 2026
// Host        : <host> running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -sdf_anno true -force results/runs/P1_c42_64_L-_rebuilt_T7.0_S1/post_route.v
// Design      : top_c42_64
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "33bde96e" *) 
(* NotValidForBitStream *)
module top_c42_64
   (clk,
    x_in,
    y_out);
  input clk;
  input [63:0]x_in;
  output [6:0]y_out;

  wire clk;
  wire \dut/k101 ;
  wire \dut/k104 ;
  wire \dut/k107 ;
  wire \dut/k11 ;
  wire \dut/k110 ;
  wire \dut/k113 ;
  wire \dut/k119 ;
  wire \dut/k14 ;
  wire \dut/k17 ;
  wire \dut/k2 ;
  wire \dut/k20 ;
  wire \dut/k23 ;
  wire \dut/k26 ;
  wire \dut/k29 ;
  wire \dut/k32 ;
  wire \dut/k35 ;
  wire \dut/k38 ;
  wire \dut/k44 ;
  wire \dut/k5 ;
  wire \dut/k50 ;
  wire \dut/k53 ;
  wire \dut/k56 ;
  wire \dut/k59 ;
  wire \dut/k62 ;
  wire \dut/k65 ;
  wire \dut/k68 ;
  wire \dut/k71 ;
  wire \dut/k74 ;
  wire \dut/k77 ;
  wire \dut/k8 ;
  wire \dut/k80 ;
  wire \dut/k83 ;
  wire \dut/k86 ;
  wire \dut/k95 ;
  wire \dut/k98 ;
  wire \dut/o102 ;
  wire \dut/o105 ;
  wire \dut/o108 ;
  wire \dut/o111 ;
  wire \dut/o114 ;
  wire \dut/o117 ;
  wire \dut/o120 ;
  wire \dut/o123 ;
  wire \dut/o126 ;
  wire \dut/o15 ;
  wire \dut/o18 ;
  wire \dut/o21 ;
  wire \dut/o27 ;
  wire \dut/o3 ;
  wire \dut/o30 ;
  wire \dut/o33 ;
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
  wire \dut/o84 ;
  wire \dut/o87 ;
  wire \dut/o9 ;
  wire \dut/o93 ;
  wire \dut/o96 ;
  wire [1:0]\dut/opa ;
  wire [4:4]\dut/opa__0 ;
  wire [3:3]\dut/opb ;
  wire [5:5]\dut/opb__0 ;
  wire \dut/s1 ;
  wire \dut/s10 ;
  wire \dut/s103 ;
  wire \dut/s106 ;
  wire \dut/s118 ;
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
  wire \dut/s58 ;
  wire \dut/s61 ;
  wire \dut/s64 ;
  wire \dut/s67 ;
  wire \dut/s7 ;
  wire \dut/s70 ;
  wire \dut/s73 ;
  wire \dut/s76 ;
  wire \dut/s79 ;
  wire \dut/s82 ;
  wire \dut/s91 ;
  wire \dut/s94 ;
  wire \dut/s97 ;
  wire \dut/u_c102/s1 ;
  wire \dut/u_c105/s1 ;
  wire \dut/u_c108/s1 ;
  wire \dut/u_c114/s1 ;
  wire \dut/u_c117/s1 ;
  wire \dut/u_c123/s1 ;
  wire \dut/u_c126/s1 ;
  wire \dut/u_c132/s1 ;
  wire \dut/u_c51/s1 ;
  wire \dut/u_c54/s1 ;
  wire \dut/u_c57/s1 ;
  wire \dut/u_c60/s1 ;
  wire \dut/u_c63/s1 ;
  wire \dut/u_c66/s1 ;
  wire \dut/u_c69/s1 ;
  wire \dut/u_c72/s1 ;
  wire \dut/u_c84/s1 ;
  wire \dut/u_c87/s1 ;
  wire \dut/u_c90/s1 ;
  wire \dut/u_c93/s1 ;
  wire [63:0]x_in;
  wire [63:0]x_q;
  wire [6:4]y;
  wire [6:0]y_out;
  wire \y_out[2]_i_21_n_0 ;
  wire \y_out[2]_i_9_n_0 ;
  wire \y_out[3]_i_20_n_0 ;
  wire \y_out[3]_i_23_n_0 ;
  wire \y_out[3]_i_25_n_0 ;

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
       (.I0(\dut/u_c60/s1 ),
        .I1(x_q[63]),
        .I2(x_q[62]),
        .I3(x_q[60]),
        .I4(x_q[61]),
        .I5(\dut/u_c87/s1 ),
        .O(\dut/opa [0]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_2 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[54]),
        .I3(x_q[55]),
        .I4(\dut/s37 ),
        .I5(\dut/s43 ),
        .O(\dut/u_c60/s1 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_3 
       (.I0(\dut/s52 ),
        .I1(\dut/s49 ),
        .I2(\dut/s55 ),
        .O(\dut/u_c87/s1 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_4 
       (.I0(x_q[51]),
        .I1(x_q[50]),
        .I2(x_q[48]),
        .I3(x_q[49]),
        .O(\dut/s37 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[0]_i_5 
       (.I0(x_q[59]),
        .I1(x_q[58]),
        .I2(x_q[56]),
        .I3(x_q[57]),
        .O(\dut/s43 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_1 
       (.I0(\dut/k59 ),
        .I1(\dut/u_c90/s1 ),
        .I2(\dut/o87 ),
        .I3(\dut/s94 ),
        .I4(\dut/s91 ),
        .I5(\dut/k86 ),
        .O(\dut/opa [1]));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[1]_i_10 
       (.I0(\dut/s31 ),
        .I1(\dut/s25 ),
        .I2(\dut/s28 ),
        .I3(\dut/s34 ),
        .O(\dut/k56 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_11 
       (.I0(\dut/s22 ),
        .I1(\dut/s19 ),
        .I2(\dut/s13 ),
        .I3(\dut/s16 ),
        .O(\dut/s52 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_12 
       (.I0(\dut/s10 ),
        .I1(\dut/s7 ),
        .I2(\dut/s1 ),
        .I3(\dut/s4 ),
        .O(\dut/s49 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_13 
       (.I0(\dut/s34 ),
        .I1(\dut/s31 ),
        .I2(\dut/s25 ),
        .I3(\dut/s28 ),
        .O(\dut/s55 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_14 
       (.I0(x_q[62]),
        .I1(x_q[60]),
        .I2(x_q[61]),
        .I3(\dut/o45 ),
        .I4(\dut/o39 ),
        .I5(\dut/o42 ),
        .O(\dut/s82 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_15 
       (.I0(x_q[46]),
        .I1(x_q[44]),
        .I2(x_q[45]),
        .I3(\dut/o33 ),
        .I4(\dut/o27 ),
        .I5(\dut/o30 ),
        .O(\dut/s79 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_16 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(\dut/o9 ),
        .I4(\dut/o3 ),
        .I5(\dut/o6 ),
        .O(\dut/s73 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[1]_i_17 
       (.I0(x_q[30]),
        .I1(x_q[28]),
        .I2(x_q[29]),
        .I3(\dut/o21 ),
        .I4(\dut/o15 ),
        .I5(\dut/o18 ),
        .O(\dut/s76 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[1]_i_18 
       (.I0(x_q[47]),
        .I1(x_q[45]),
        .I2(x_q[44]),
        .I3(x_q[46]),
        .I4(\dut/u_c69/s1 ),
        .I5(\dut/o54 ),
        .O(\dut/s67 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[1]_i_19 
       (.I0(x_q[15]),
        .I1(x_q[13]),
        .I2(x_q[12]),
        .I3(x_q[14]),
        .I4(\dut/u_c63/s1 ),
        .I5(\dut/o60 ),
        .O(\dut/s61 ));
  LUT5 #(
    .INIT(32'h28828228)) 
    \y_out[1]_i_2 
       (.I0(\dut/u_c60/s1 ),
        .I1(x_q[61]),
        .I2(x_q[60]),
        .I3(x_q[62]),
        .I4(x_q[63]),
        .O(\dut/k59 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[1]_i_20 
       (.I0(x_q[31]),
        .I1(x_q[29]),
        .I2(x_q[28]),
        .I3(x_q[30]),
        .I4(\dut/u_c66/s1 ),
        .I5(\dut/o57 ),
        .O(\dut/s64 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_21 
       (.I0(\dut/s46 ),
        .I1(\dut/s43 ),
        .I2(\dut/s37 ),
        .I3(\dut/s40 ),
        .O(\dut/s58 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_22 
       (.I0(x_q[27]),
        .I1(x_q[26]),
        .I2(x_q[24]),
        .I3(x_q[25]),
        .O(\dut/s19 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_23 
       (.I0(x_q[19]),
        .I1(x_q[18]),
        .I2(x_q[16]),
        .I3(x_q[17]),
        .O(\dut/s13 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_24 
       (.I0(x_q[23]),
        .I1(x_q[22]),
        .I2(x_q[20]),
        .I3(x_q[21]),
        .O(\dut/s16 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_25 
       (.I0(x_q[11]),
        .I1(x_q[10]),
        .I2(x_q[8]),
        .I3(x_q[9]),
        .O(\dut/s7 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_26 
       (.I0(x_q[3]),
        .I1(x_q[2]),
        .I2(x_q[0]),
        .I3(x_q[1]),
        .O(\dut/s1 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_27 
       (.I0(x_q[7]),
        .I1(x_q[6]),
        .I2(x_q[4]),
        .I3(x_q[5]),
        .O(\dut/s4 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_28 
       (.I0(x_q[43]),
        .I1(x_q[42]),
        .I2(x_q[40]),
        .I3(x_q[41]),
        .O(\dut/s31 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_29 
       (.I0(x_q[35]),
        .I1(x_q[34]),
        .I2(x_q[32]),
        .I3(x_q[33]),
        .O(\dut/s25 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_3 
       (.I0(\dut/k53 ),
        .I1(\dut/k50 ),
        .I2(\dut/k56 ),
        .O(\dut/u_c90/s1 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_30 
       (.I0(x_q[39]),
        .I1(x_q[38]),
        .I2(x_q[36]),
        .I3(x_q[37]),
        .O(\dut/s28 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_31 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[54]),
        .O(\dut/o42 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_32 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .O(\dut/o30 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_33 
       (.I0(x_q[5]),
        .I1(x_q[4]),
        .I2(x_q[6]),
        .O(\dut/o6 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_34 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[22]),
        .O(\dut/o18 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_35 
       (.I0(x_q[63]),
        .I1(x_q[62]),
        .I2(x_q[60]),
        .I3(x_q[61]),
        .O(\dut/s46 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_36 
       (.I0(x_q[55]),
        .I1(x_q[54]),
        .I2(x_q[52]),
        .I3(x_q[53]),
        .O(\dut/s40 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[1]_i_4 
       (.I0(\dut/s52 ),
        .I1(\dut/s49 ),
        .I2(\dut/s55 ),
        .O(\dut/o87 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_5 
       (.I0(\dut/s82 ),
        .I1(\dut/s79 ),
        .I2(\dut/s73 ),
        .I3(\dut/s76 ),
        .O(\dut/s94 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[1]_i_6 
       (.I0(\dut/s70 ),
        .I1(\dut/s67 ),
        .I2(\dut/s61 ),
        .I3(\dut/s64 ),
        .O(\dut/s91 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[1]_i_7 
       (.I0(\dut/s55 ),
        .I1(\dut/s49 ),
        .I2(\dut/s52 ),
        .I3(\dut/s58 ),
        .O(\dut/k86 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[1]_i_8 
       (.I0(\dut/s19 ),
        .I1(\dut/s13 ),
        .I2(\dut/s16 ),
        .I3(\dut/s22 ),
        .O(\dut/k53 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[1]_i_9 
       (.I0(\dut/s7 ),
        .I1(\dut/s1 ),
        .I2(\dut/s4 ),
        .I3(\dut/s10 ),
        .O(\dut/k50 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[2]_i_1 
       (.I0(\dut/s97 ),
        .I1(\dut/u_c114/s1 ),
        .I2(\dut/o111 ),
        .I3(\dut/k110 ),
        .I4(\dut/u_c117/s1 ),
        .O(\dut/u_c126/s1 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \y_out[2]_i_10 
       (.I0(\dut/o72 ),
        .I1(\dut/o66 ),
        .I2(\y_out[2]_i_21_n_0 ),
        .I3(\dut/k53 ),
        .I4(\dut/k50 ),
        .I5(\dut/k56 ),
        .O(\dut/s103 ));
  LUT4 #(
    .INIT(16'hA880)) 
    \y_out[2]_i_11 
       (.I0(\dut/u_c84/s1 ),
        .I1(x_q[62]),
        .I2(x_q[60]),
        .I3(x_q[61]),
        .O(\dut/k83 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[2]_i_12 
       (.I0(\dut/k77 ),
        .I1(\dut/k74 ),
        .I2(\dut/k80 ),
        .O(\dut/u_c102/s1 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[2]_i_13 
       (.I0(\y_out[3]_i_20_n_0 ),
        .I1(\dut/k23 ),
        .I2(\dut/k11 ),
        .I3(\y_out[3]_i_23_n_0 ),
        .I4(\dut/k35 ),
        .I5(\y_out[3]_i_25_n_0 ),
        .O(\dut/o93 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[2]_i_14 
       (.I0(\dut/o84 ),
        .I1(\dut/o81 ),
        .I2(\dut/o75 ),
        .I3(\dut/o78 ),
        .O(\dut/s106 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[2]_i_15 
       (.I0(x_q[47]),
        .I1(x_q[46]),
        .I2(x_q[44]),
        .I3(x_q[45]),
        .O(\dut/s34 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[2]_i_16 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .I3(x_q[39]),
        .I4(\dut/s25 ),
        .I5(\dut/s31 ),
        .O(\dut/u_c57/s1 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[2]_i_17 
       (.I0(x_q[15]),
        .I1(x_q[14]),
        .I2(x_q[12]),
        .I3(x_q[13]),
        .O(\dut/s10 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[2]_i_18 
       (.I0(x_q[5]),
        .I1(x_q[4]),
        .I2(x_q[6]),
        .I3(x_q[7]),
        .I4(\dut/s1 ),
        .I5(\dut/s7 ),
        .O(\dut/u_c51/s1 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[2]_i_19 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[22]),
        .I3(x_q[23]),
        .I4(\dut/s13 ),
        .I5(\dut/s19 ),
        .O(\dut/u_c54/s1 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[2]_i_2 
       (.I0(\dut/k71 ),
        .I1(\dut/k65 ),
        .I2(\dut/k62 ),
        .I3(\dut/k68 ),
        .I4(\dut/o96 ),
        .O(\dut/s97 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[2]_i_20 
       (.I0(x_q[31]),
        .I1(x_q[30]),
        .I2(x_q[28]),
        .I3(x_q[29]),
        .O(\dut/s22 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[2]_i_21 
       (.I0(\dut/k32 ),
        .I1(\dut/k26 ),
        .I2(\dut/k29 ),
        .I3(\dut/k8 ),
        .I4(\dut/k2 ),
        .I5(\dut/k5 ),
        .O(\y_out[2]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[2]_i_22 
       (.I0(x_q[54]),
        .I1(x_q[52]),
        .I2(x_q[53]),
        .I3(\dut/o39 ),
        .I4(\dut/o45 ),
        .O(\dut/u_c84/s1 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[2]_i_23 
       (.I0(x_q[54]),
        .I1(x_q[52]),
        .I2(x_q[53]),
        .I3(\dut/o39 ),
        .I4(\dut/o45 ),
        .O(\dut/o84 ));
  LUT6 #(
    .INIT(64'h8887877777787888)) 
    \y_out[2]_i_3 
       (.I0(\dut/s70 ),
        .I1(\dut/u_c93/s1 ),
        .I2(\dut/k59 ),
        .I3(\dut/u_c90/s1 ),
        .I4(\dut/o87 ),
        .I5(\dut/k95 ),
        .O(\dut/u_c114/s1 ));
  LUT6 #(
    .INIT(64'h9600FF96FF969600)) 
    \y_out[2]_i_4 
       (.I0(\dut/o87 ),
        .I1(\dut/u_c90/s1 ),
        .I2(\dut/k59 ),
        .I3(\dut/k86 ),
        .I4(\dut/s70 ),
        .I5(\dut/u_c93/s1 ),
        .O(\dut/o111 ));
  LUT6 #(
    .INIT(64'h9669699600000000)) 
    \y_out[2]_i_5 
       (.I0(\dut/u_c93/s1 ),
        .I1(\dut/s70 ),
        .I2(\dut/k86 ),
        .I3(\dut/k59 ),
        .I4(\y_out[2]_i_9_n_0 ),
        .I5(\dut/s94 ),
        .O(\dut/k110 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[2]_i_6 
       (.I0(\dut/s103 ),
        .I1(\dut/k83 ),
        .I2(\dut/u_c102/s1 ),
        .I3(\dut/o93 ),
        .I4(\dut/s106 ),
        .O(\dut/u_c117/s1 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[2]_i_7 
       (.I0(x_q[63]),
        .I1(x_q[61]),
        .I2(x_q[60]),
        .I3(x_q[62]),
        .I4(\dut/u_c72/s1 ),
        .I5(\dut/o51 ),
        .O(\dut/k71 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[2]_i_8 
       (.I0(\dut/s76 ),
        .I1(\dut/s73 ),
        .I2(\dut/s79 ),
        .O(\dut/o96 ));
  LUT6 #(
    .INIT(64'h8117177E177E7EE8)) 
    \y_out[2]_i_9 
       (.I0(\dut/s34 ),
        .I1(\dut/u_c57/s1 ),
        .I2(\dut/s10 ),
        .I3(\dut/u_c51/s1 ),
        .I4(\dut/u_c54/s1 ),
        .I5(\dut/s22 ),
        .O(\y_out[2]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_1 
       (.I0(\dut/o108 ),
        .I1(\dut/u_c123/s1 ),
        .I2(\dut/o114 ),
        .I3(\dut/s118 ),
        .I4(\dut/k113 ),
        .I5(\dut/o126 ),
        .O(\dut/opb ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[3]_i_10 
       (.I0(\y_out[3]_i_20_n_0 ),
        .I1(\dut/k23 ),
        .I2(\dut/k11 ),
        .I3(\y_out[3]_i_23_n_0 ),
        .I4(\dut/k35 ),
        .I5(\y_out[3]_i_25_n_0 ),
        .O(\dut/u_c93/s1 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_11 
       (.I0(\dut/s79 ),
        .I1(\dut/s73 ),
        .I2(\dut/s76 ),
        .I3(\dut/s82 ),
        .O(\dut/k95 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_12 
       (.I0(x_q[17]),
        .I1(x_q[16]),
        .I2(x_q[18]),
        .O(\dut/o15 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_13 
       (.I0(x_q[25]),
        .I1(x_q[24]),
        .I2(x_q[26]),
        .O(\dut/o21 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_14 
       (.I0(x_q[1]),
        .I1(x_q[0]),
        .I2(x_q[2]),
        .O(\dut/o3 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_15 
       (.I0(x_q[9]),
        .I1(x_q[8]),
        .I2(x_q[10]),
        .O(\dut/o9 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_16 
       (.I0(x_q[33]),
        .I1(x_q[32]),
        .I2(x_q[34]),
        .O(\dut/o27 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_17 
       (.I0(x_q[41]),
        .I1(x_q[40]),
        .I2(x_q[42]),
        .O(\dut/o33 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[3]_i_18 
       (.I0(x_q[55]),
        .I1(x_q[53]),
        .I2(x_q[52]),
        .I3(x_q[54]),
        .I4(\dut/k38 ),
        .I5(\dut/k44 ),
        .O(\dut/u_c72/s1 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[3]_i_19 
       (.I0(x_q[5]),
        .I1(x_q[4]),
        .I2(x_q[6]),
        .I3(x_q[7]),
        .I4(\dut/s1 ),
        .I5(\dut/s7 ),
        .O(\dut/o51 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_2 
       (.I0(\dut/o78 ),
        .I1(\dut/o75 ),
        .I2(\dut/o81 ),
        .O(\dut/o108 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[3]_i_20 
       (.I0(\dut/s31 ),
        .I1(\dut/s25 ),
        .I2(\dut/s28 ),
        .I3(\dut/k20 ),
        .I4(\dut/k14 ),
        .I5(\dut/k17 ),
        .O(\y_out[3]_i_20_n_0 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_21 
       (.I0(x_q[30]),
        .I1(x_q[28]),
        .I2(x_q[29]),
        .I3(x_q[31]),
        .O(\dut/k23 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_22 
       (.I0(x_q[14]),
        .I1(x_q[12]),
        .I2(x_q[13]),
        .I3(x_q[15]),
        .O(\dut/k11 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[3]_i_23 
       (.I0(\dut/s43 ),
        .I1(\dut/s37 ),
        .I2(\dut/s40 ),
        .I3(\dut/k8 ),
        .I4(\dut/k2 ),
        .I5(\dut/k5 ),
        .O(\y_out[3]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_24 
       (.I0(x_q[46]),
        .I1(x_q[44]),
        .I2(x_q[45]),
        .I3(x_q[47]),
        .O(\dut/k35 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[3]_i_25 
       (.I0(\dut/s19 ),
        .I1(\dut/s13 ),
        .I2(\dut/s16 ),
        .I3(\dut/k32 ),
        .I4(\dut/k26 ),
        .I5(\dut/k29 ),
        .O(\y_out[3]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_26 
       (.I0(x_q[22]),
        .I1(x_q[20]),
        .I2(x_q[21]),
        .I3(x_q[23]),
        .O(\dut/k17 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_27 
       (.I0(x_q[6]),
        .I1(x_q[4]),
        .I2(x_q[5]),
        .I3(x_q[7]),
        .O(\dut/k5 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[3]_i_28 
       (.I0(x_q[38]),
        .I1(x_q[36]),
        .I2(x_q[37]),
        .I3(x_q[39]),
        .O(\dut/k29 ));
  LUT5 #(
    .INIT(32'hA995566A)) 
    \y_out[3]_i_3 
       (.I0(\dut/o102 ),
        .I1(\dut/k65 ),
        .I2(\dut/k62 ),
        .I3(\dut/k68 ),
        .I4(\dut/o105 ),
        .O(\dut/u_c123/s1 ));
  LUT6 #(
    .INIT(64'hFFF8F88888808000)) 
    \y_out[3]_i_4 
       (.I0(\dut/s70 ),
        .I1(\dut/u_c93/s1 ),
        .I2(\dut/k59 ),
        .I3(\dut/u_c90/s1 ),
        .I4(\dut/o87 ),
        .I5(\dut/k95 ),
        .O(\dut/o114 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_5 
       (.I0(\dut/o111 ),
        .I1(\dut/u_c114/s1 ),
        .I2(\dut/s97 ),
        .I3(\dut/k110 ),
        .I4(\dut/u_c117/s1 ),
        .O(\dut/o126 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[3]_i_6 
       (.I0(x_q[22]),
        .I1(x_q[20]),
        .I2(x_q[21]),
        .I3(\dut/o15 ),
        .I4(\dut/o21 ),
        .O(\dut/o78 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[3]_i_7 
       (.I0(x_q[6]),
        .I1(x_q[4]),
        .I2(x_q[5]),
        .I3(\dut/o3 ),
        .I4(\dut/o9 ),
        .O(\dut/o75 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[3]_i_8 
       (.I0(x_q[38]),
        .I1(x_q[36]),
        .I2(x_q[37]),
        .I3(\dut/o27 ),
        .I4(\dut/o33 ),
        .O(\dut/o81 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[3]_i_9 
       (.I0(x_q[63]),
        .I1(x_q[61]),
        .I2(x_q[60]),
        .I3(x_q[62]),
        .I4(\dut/u_c72/s1 ),
        .I5(\dut/o51 ),
        .O(\dut/s70 ));
  LUT5 #(
    .INIT(32'h78878778)) 
    \y_out[4]_i_1 
       (.I0(\dut/k113 ),
        .I1(\dut/s118 ),
        .I2(\dut/opa__0 ),
        .I3(\dut/u_c132/s1 ),
        .I4(\dut/o123 ),
        .O(y[4]));
  LUT6 #(
    .INIT(64'h807F07F807F87F80)) 
    \y_out[5]_i_1 
       (.I0(\dut/k113 ),
        .I1(\dut/s118 ),
        .I2(\dut/opa__0 ),
        .I3(\dut/opb__0 ),
        .I4(\dut/o123 ),
        .I5(\dut/u_c132/s1 ),
        .O(y[5]));
  LUT6 #(
    .INIT(64'hFF80F800F8008000)) 
    \y_out[6]_i_1 
       (.I0(\dut/k113 ),
        .I1(\dut/s118 ),
        .I2(\dut/opa__0 ),
        .I3(\dut/opb__0 ),
        .I4(\dut/o123 ),
        .I5(\dut/u_c132/s1 ),
        .O(y[6]));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[6]_i_10 
       (.I0(\dut/k71 ),
        .I1(\dut/k65 ),
        .I2(\dut/k62 ),
        .I3(\dut/k68 ),
        .I4(\dut/o96 ),
        .O(\dut/k98 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_11 
       (.I0(\dut/k53 ),
        .I1(\dut/k50 ),
        .I2(\dut/k56 ),
        .I3(\dut/o72 ),
        .I4(\dut/u_c105/s1 ),
        .O(\dut/k104 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[6]_i_12 
       (.I0(\dut/s103 ),
        .I1(\dut/k83 ),
        .I2(\dut/u_c102/s1 ),
        .I3(\dut/o93 ),
        .I4(\dut/s106 ),
        .O(\dut/o117 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[6]_i_13 
       (.I0(\dut/k107 ),
        .I1(\dut/k101 ),
        .I2(\dut/k98 ),
        .I3(\dut/k104 ),
        .I4(\dut/o117 ),
        .O(\dut/k119 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_14 
       (.I0(\dut/k101 ),
        .I1(\dut/k98 ),
        .I2(\dut/k104 ),
        .O(\dut/o120 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_15 
       (.I0(x_q[31]),
        .I1(x_q[29]),
        .I2(x_q[28]),
        .I3(x_q[30]),
        .I4(\dut/u_c66/s1 ),
        .I5(\dut/o57 ),
        .O(\dut/k65 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_16 
       (.I0(x_q[15]),
        .I1(x_q[13]),
        .I2(x_q[12]),
        .I3(x_q[14]),
        .I4(\dut/u_c63/s1 ),
        .I5(\dut/o60 ),
        .O(\dut/k62 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_17 
       (.I0(x_q[47]),
        .I1(x_q[45]),
        .I2(x_q[44]),
        .I3(x_q[46]),
        .I4(\dut/u_c69/s1 ),
        .I5(\dut/o54 ),
        .O(\dut/k68 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_18 
       (.I0(\dut/k77 ),
        .I1(\dut/k74 ),
        .I2(\dut/k80 ),
        .O(\dut/o102 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_19 
       (.I0(\dut/o66 ),
        .I1(\dut/o63 ),
        .I2(\dut/o69 ),
        .O(\dut/o105 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_2 
       (.I0(\dut/s97 ),
        .I1(\dut/u_c114/s1 ),
        .I2(\dut/o111 ),
        .O(\dut/k113 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_20 
       (.I0(\dut/o78 ),
        .I1(\dut/o75 ),
        .I2(\dut/o81 ),
        .O(\dut/u_c108/s1 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_21 
       (.I0(x_q[57]),
        .I1(x_q[56]),
        .I2(x_q[58]),
        .O(\dut/o45 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_22 
       (.I0(x_q[49]),
        .I1(x_q[48]),
        .I2(x_q[50]),
        .O(\dut/o39 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_23 
       (.I0(x_q[55]),
        .I1(x_q[53]),
        .I2(x_q[52]),
        .I3(x_q[54]),
        .I4(\dut/k38 ),
        .I5(\dut/k44 ),
        .O(\dut/o72 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_24 
       (.I0(\dut/o66 ),
        .I1(\dut/o63 ),
        .I2(\dut/o69 ),
        .O(\dut/u_c105/s1 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[6]_i_25 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[20]),
        .I3(x_q[22]),
        .I4(\dut/k14 ),
        .I5(\dut/k20 ),
        .O(\dut/u_c66/s1 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_26 
       (.I0(x_q[37]),
        .I1(x_q[36]),
        .I2(x_q[38]),
        .I3(x_q[39]),
        .I4(\dut/s25 ),
        .I5(\dut/s31 ),
        .O(\dut/o57 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[6]_i_27 
       (.I0(x_q[7]),
        .I1(x_q[5]),
        .I2(x_q[4]),
        .I3(x_q[6]),
        .I4(\dut/k2 ),
        .I5(\dut/k8 ),
        .O(\dut/u_c63/s1 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_28 
       (.I0(x_q[53]),
        .I1(x_q[52]),
        .I2(x_q[54]),
        .I3(x_q[55]),
        .I4(\dut/s37 ),
        .I5(\dut/s43 ),
        .O(\dut/o60 ));
  LUT6 #(
    .INIT(64'h82287DD77DD78228)) 
    \y_out[6]_i_29 
       (.I0(x_q[39]),
        .I1(x_q[37]),
        .I2(x_q[36]),
        .I3(x_q[38]),
        .I4(\dut/k26 ),
        .I5(\dut/k32 ),
        .O(\dut/u_c69/s1 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[6]_i_3 
       (.I0(\dut/k107 ),
        .I1(\dut/k101 ),
        .I2(\dut/k98 ),
        .I3(\dut/k104 ),
        .I4(\dut/o117 ),
        .O(\dut/s118 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_30 
       (.I0(x_q[21]),
        .I1(x_q[20]),
        .I2(x_q[22]),
        .I3(x_q[23]),
        .I4(\dut/s13 ),
        .I5(\dut/s19 ),
        .O(\dut/o54 ));
  LUT6 #(
    .INIT(64'h9696960096000000)) 
    \y_out[6]_i_31 
       (.I0(\dut/o21 ),
        .I1(\dut/o15 ),
        .I2(\dut/o18 ),
        .I3(x_q[30]),
        .I4(x_q[28]),
        .I5(x_q[29]),
        .O(\dut/k77 ));
  LUT6 #(
    .INIT(64'h9696960096000000)) 
    \y_out[6]_i_32 
       (.I0(\dut/o9 ),
        .I1(\dut/o3 ),
        .I2(\dut/o6 ),
        .I3(x_q[14]),
        .I4(x_q[12]),
        .I5(x_q[13]),
        .O(\dut/k74 ));
  LUT6 #(
    .INIT(64'h9696960096000000)) 
    \y_out[6]_i_33 
       (.I0(\dut/o33 ),
        .I1(\dut/o27 ),
        .I2(\dut/o30 ),
        .I3(x_q[46]),
        .I4(x_q[44]),
        .I5(x_q[45]),
        .O(\dut/k80 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_34 
       (.I0(x_q[23]),
        .I1(x_q[21]),
        .I2(x_q[20]),
        .I3(x_q[22]),
        .I4(\dut/k14 ),
        .I5(\dut/k20 ),
        .O(\dut/o66 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_35 
       (.I0(x_q[7]),
        .I1(x_q[5]),
        .I2(x_q[4]),
        .I3(x_q[6]),
        .I4(\dut/k2 ),
        .I5(\dut/k8 ),
        .O(\dut/o63 ));
  LUT6 #(
    .INIT(64'hFFFF822882280000)) 
    \y_out[6]_i_36 
       (.I0(x_q[39]),
        .I1(x_q[37]),
        .I2(x_q[36]),
        .I3(x_q[38]),
        .I4(\dut/k26 ),
        .I5(\dut/k32 ),
        .O(\dut/o69 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_37 
       (.I0(x_q[50]),
        .I1(x_q[48]),
        .I2(x_q[49]),
        .I3(x_q[51]),
        .O(\dut/k38 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_38 
       (.I0(x_q[58]),
        .I1(x_q[56]),
        .I2(x_q[57]),
        .I3(x_q[59]),
        .O(\dut/k44 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_39 
       (.I0(x_q[18]),
        .I1(x_q[16]),
        .I2(x_q[17]),
        .I3(x_q[19]),
        .O(\dut/k14 ));
  LUT6 #(
    .INIT(64'h96FFFF9600969600)) 
    \y_out[6]_i_4 
       (.I0(\dut/o108 ),
        .I1(\dut/u_c123/s1 ),
        .I2(\dut/o114 ),
        .I3(\dut/s118 ),
        .I4(\dut/k113 ),
        .I5(\dut/o126 ),
        .O(\dut/opa__0 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_40 
       (.I0(x_q[26]),
        .I1(x_q[24]),
        .I2(x_q[25]),
        .I3(x_q[27]),
        .O(\dut/k20 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_41 
       (.I0(x_q[2]),
        .I1(x_q[0]),
        .I2(x_q[1]),
        .I3(x_q[3]),
        .O(\dut/k2 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_42 
       (.I0(x_q[10]),
        .I1(x_q[8]),
        .I2(x_q[9]),
        .I3(x_q[11]),
        .O(\dut/k8 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_43 
       (.I0(x_q[34]),
        .I1(x_q[32]),
        .I2(x_q[33]),
        .I3(x_q[35]),
        .O(\dut/k26 ));
  LUT4 #(
    .INIT(16'h9600)) 
    \y_out[6]_i_44 
       (.I0(x_q[42]),
        .I1(x_q[40]),
        .I2(x_q[41]),
        .I3(x_q[43]),
        .O(\dut/k32 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_5 
       (.I0(\dut/o108 ),
        .I1(\dut/u_c123/s1 ),
        .I2(\dut/o114 ),
        .I3(\dut/k119 ),
        .I4(\dut/o120 ),
        .O(\dut/opb__0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_6 
       (.I0(\dut/k65 ),
        .I1(\dut/k62 ),
        .I2(\dut/k68 ),
        .I3(\dut/o102 ),
        .I4(\dut/o105 ),
        .O(\dut/o123 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[6]_i_7 
       (.I0(\dut/o108 ),
        .I1(\dut/u_c123/s1 ),
        .I2(\dut/o114 ),
        .I3(\dut/k119 ),
        .I4(\dut/o120 ),
        .O(\dut/u_c132/s1 ));
  LUT6 #(
    .INIT(64'hA8A8A880A8808080)) 
    \y_out[6]_i_8 
       (.I0(\dut/u_c108/s1 ),
        .I1(\dut/o45 ),
        .I2(\dut/o39 ),
        .I3(x_q[53]),
        .I4(x_q[52]),
        .I5(x_q[54]),
        .O(\dut/k107 ));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    \y_out[6]_i_9 
       (.I0(\dut/k83 ),
        .I1(\dut/u_c102/s1 ),
        .I2(\dut/s64 ),
        .I3(\dut/s61 ),
        .I4(\dut/s67 ),
        .O(\dut/k101 ));
  FDRE \y_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\dut/opa [0]),
        .Q(y_out[0]),
        .R(1'b0));
  FDRE \y_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\dut/opa [1]),
        .Q(y_out[1]),
        .R(1'b0));
  FDRE \y_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\dut/u_c126/s1 ),
        .Q(y_out[2]),
        .R(1'b0));
  FDRE \y_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\dut/opb ),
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
