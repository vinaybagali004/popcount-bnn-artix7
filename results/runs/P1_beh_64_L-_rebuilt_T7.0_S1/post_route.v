// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 17 19:39:21 2026
// Host        : <host> running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -sdf_anno true -force results/runs/P1_beh_64_L-_rebuilt_T7.0_S1/post_route.v
// Design      : top_beh_64
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module pc_beh_64
   (D,
    Q);
  output [6:0]D;
  input [63:0]Q;

  wire [6:0]D;
  wire [63:0]Q;
  wire \y_out[0]_i_10_n_0 ;
  wire \y_out[0]_i_11_n_0 ;
  wire \y_out[0]_i_12_n_0 ;
  wire \y_out[0]_i_13_n_0 ;
  wire \y_out[0]_i_14_n_0 ;
  wire \y_out[0]_i_15_n_0 ;
  wire \y_out[0]_i_16_n_0 ;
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
  wire \y_out[1]_i_24_n_0 ;
  wire \y_out[1]_i_25_n_0 ;
  wire \y_out[1]_i_26_n_0 ;
  wire \y_out[1]_i_2_n_0 ;
  wire \y_out[1]_i_3_n_0 ;
  wire \y_out[1]_i_4_n_0 ;
  wire \y_out[1]_i_5_n_0 ;
  wire \y_out[1]_i_6_n_0 ;
  wire \y_out[1]_i_7_n_0 ;
  wire \y_out[1]_i_8_n_0 ;
  wire \y_out[1]_i_9_n_0 ;
  wire \y_out[3]_i_10_n_0 ;
  wire \y_out[3]_i_11_n_0 ;
  wire \y_out[3]_i_2_n_0 ;
  wire \y_out[3]_i_3_n_0 ;
  wire \y_out[3]_i_4_n_0 ;
  wire \y_out[3]_i_5_n_0 ;
  wire \y_out[3]_i_6_n_0 ;
  wire \y_out[3]_i_7_n_0 ;
  wire \y_out[3]_i_8_n_0 ;
  wire \y_out[3]_i_9_n_0 ;
  wire \y_out[4]_i_2_n_0 ;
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
  wire \y_out[6]_i_5_n_0 ;
  wire \y_out[6]_i_6_n_0 ;
  wire \y_out[6]_i_7_n_0 ;
  wire \y_out[6]_i_8_n_0 ;
  wire \y_out[6]_i_9_n_0 ;

  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[0]_i_1 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[0]_i_4_n_0 ),
        .I3(\y_out[0]_i_5_n_0 ),
        .I4(\y_out[0]_i_6_n_0 ),
        .I5(\y_out[0]_i_7_n_0 ),
        .O(D[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_10 
       (.I0(Q[30]),
        .I1(Q[28]),
        .I2(Q[29]),
        .O(\y_out[0]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_11 
       (.I0(Q[27]),
        .I1(Q[25]),
        .I2(Q[26]),
        .O(\y_out[0]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_12 
       (.I0(Q[48]),
        .I1(Q[46]),
        .I2(Q[47]),
        .O(\y_out[0]_i_12_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_13 
       (.I0(Q[45]),
        .I1(Q[43]),
        .I2(Q[44]),
        .O(\y_out[0]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_14 
       (.I0(Q[57]),
        .I1(Q[55]),
        .I2(Q[56]),
        .O(\y_out[0]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_15 
       (.I0(Q[54]),
        .I1(Q[52]),
        .I2(Q[53]),
        .O(\y_out[0]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_16 
       (.I0(Q[63]),
        .I1(Q[61]),
        .I2(Q[62]),
        .O(\y_out[0]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_2 
       (.I0(Q[32]),
        .I1(Q[31]),
        .I2(Q[33]),
        .I3(\y_out[0]_i_8_n_0 ),
        .I4(\y_out[0]_i_9_n_0 ),
        .O(\y_out[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_3 
       (.I0(Q[23]),
        .I1(Q[22]),
        .I2(Q[24]),
        .I3(\y_out[0]_i_10_n_0 ),
        .I4(\y_out[0]_i_11_n_0 ),
        .O(\y_out[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_4 
       (.I0(Q[41]),
        .I1(Q[40]),
        .I2(Q[42]),
        .I3(\y_out[0]_i_12_n_0 ),
        .I4(\y_out[0]_i_13_n_0 ),
        .O(\y_out[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_5 
       (.I0(Q[50]),
        .I1(Q[49]),
        .I2(Q[51]),
        .I3(\y_out[0]_i_14_n_0 ),
        .I4(\y_out[0]_i_15_n_0 ),
        .O(\y_out[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_6 
       (.I0(Q[59]),
        .I1(Q[58]),
        .I2(Q[60]),
        .I3(Q[0]),
        .I4(\y_out[0]_i_16_n_0 ),
        .O(\y_out[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[0]_i_7 
       (.I0(\y_out[1]_i_11_n_0 ),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(\y_out[1]_i_12_n_0 ),
        .O(\y_out[0]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_8 
       (.I0(Q[39]),
        .I1(Q[37]),
        .I2(Q[38]),
        .O(\y_out[0]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[0]_i_9 
       (.I0(Q[36]),
        .I1(Q[34]),
        .I2(Q[35]),
        .O(\y_out[0]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[1]_i_1 
       (.I0(\y_out[1]_i_2_n_0 ),
        .I1(\y_out[1]_i_3_n_0 ),
        .I2(\y_out[1]_i_4_n_0 ),
        .I3(\y_out[1]_i_5_n_0 ),
        .I4(\y_out[1]_i_6_n_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[1]_i_10 
       (.I0(\y_out[0]_i_9_n_0 ),
        .I1(\y_out[0]_i_8_n_0 ),
        .I2(\y_out[1]_i_21_n_0 ),
        .I3(\y_out[0]_i_11_n_0 ),
        .I4(\y_out[0]_i_10_n_0 ),
        .I5(\y_out[1]_i_22_n_0 ),
        .O(\y_out[1]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[1]_i_11 
       (.I0(Q[14]),
        .I1(Q[13]),
        .I2(Q[15]),
        .I3(\y_out[1]_i_19_n_0 ),
        .I4(\y_out[1]_i_20_n_0 ),
        .O(\y_out[1]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[1]_i_12 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[6]),
        .I3(\y_out[1]_i_17_n_0 ),
        .I4(\y_out[1]_i_18_n_0 ),
        .O(\y_out[1]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_13 
       (.I0(\y_out[6]_i_39_n_0 ),
        .I1(\y_out[6]_i_40_n_0 ),
        .I2(\y_out[6]_i_38_n_0 ),
        .I3(\y_out[6]_i_41_n_0 ),
        .I4(\y_out[6]_i_35_n_0 ),
        .I5(\y_out[6]_i_42_n_0 ),
        .O(\y_out[1]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_14 
       (.I0(\y_out[6]_i_43_n_0 ),
        .I1(\y_out[6]_i_44_n_0 ),
        .I2(\y_out[6]_i_45_n_0 ),
        .I3(\y_out[6]_i_46_n_0 ),
        .I4(\y_out[6]_i_47_n_0 ),
        .I5(\y_out[6]_i_48_n_0 ),
        .O(\y_out[1]_i_14_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_15 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\y_out[1]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_16 
       (.I0(\y_out[1]_i_23_n_0 ),
        .I1(\y_out[1]_i_24_n_0 ),
        .I2(\y_out[1]_i_22_n_0 ),
        .I3(\y_out[1]_i_25_n_0 ),
        .I4(\y_out[1]_i_21_n_0 ),
        .I5(\y_out[1]_i_26_n_0 ),
        .O(\y_out[1]_i_16_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_17 
       (.I0(Q[12]),
        .I1(Q[10]),
        .I2(Q[11]),
        .O(\y_out[1]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_18 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[8]),
        .O(\y_out[1]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_19 
       (.I0(Q[21]),
        .I1(Q[19]),
        .I2(Q[20]),
        .O(\y_out[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_2 
       (.I0(\y_out[1]_i_7_n_0 ),
        .I1(\y_out[1]_i_8_n_0 ),
        .I2(\y_out[1]_i_9_n_0 ),
        .I3(\y_out[3]_i_11_n_0 ),
        .I4(\y_out[3]_i_7_n_0 ),
        .I5(\y_out[1]_i_10_n_0 ),
        .O(\y_out[1]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_20 
       (.I0(Q[18]),
        .I1(Q[16]),
        .I2(Q[17]),
        .O(\y_out[1]_i_20_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_21 
       (.I0(Q[33]),
        .I1(Q[31]),
        .I2(Q[32]),
        .O(\y_out[1]_i_21_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_22 
       (.I0(Q[24]),
        .I1(Q[22]),
        .I2(Q[23]),
        .O(\y_out[1]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_23 
       (.I0(Q[44]),
        .I1(Q[43]),
        .I2(Q[45]),
        .I3(Q[47]),
        .I4(Q[46]),
        .I5(Q[48]),
        .O(\y_out[1]_i_23_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[1]_i_24 
       (.I0(Q[42]),
        .I1(Q[40]),
        .I2(Q[41]),
        .O(\y_out[1]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_25 
       (.I0(Q[26]),
        .I1(Q[25]),
        .I2(Q[27]),
        .I3(Q[29]),
        .I4(Q[28]),
        .I5(Q[30]),
        .O(\y_out[1]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[1]_i_26 
       (.I0(Q[35]),
        .I1(Q[34]),
        .I2(Q[36]),
        .I3(Q[38]),
        .I4(Q[37]),
        .I5(Q[39]),
        .O(\y_out[1]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'hEBBE8228)) 
    \y_out[1]_i_3 
       (.I0(\y_out[1]_i_11_n_0 ),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(\y_out[1]_i_12_n_0 ),
        .O(\y_out[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[1]_i_4 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[0]_i_4_n_0 ),
        .I3(\y_out[1]_i_13_n_0 ),
        .I4(\y_out[1]_i_14_n_0 ),
        .O(\y_out[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9600009600969600)) 
    \y_out[1]_i_5 
       (.I0(\y_out[1]_i_12_n_0 ),
        .I1(\y_out[1]_i_15_n_0 ),
        .I2(\y_out[1]_i_11_n_0 ),
        .I3(\y_out[0]_i_6_n_0 ),
        .I4(\y_out[0]_i_5_n_0 ),
        .I5(\y_out[1]_i_16_n_0 ),
        .O(\y_out[1]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[1]_i_6 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[0]_i_4_n_0 ),
        .I3(\y_out[0]_i_5_n_0 ),
        .I4(\y_out[0]_i_6_n_0 ),
        .O(\y_out[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[1]_i_7 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[6]),
        .I3(\y_out[1]_i_17_n_0 ),
        .I4(\y_out[1]_i_18_n_0 ),
        .O(\y_out[1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[1]_i_8 
       (.I0(Q[56]),
        .I1(Q[55]),
        .I2(Q[57]),
        .I3(\y_out[6]_i_29_n_0 ),
        .I4(\y_out[6]_i_30_n_0 ),
        .O(\y_out[1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[1]_i_9 
       (.I0(Q[14]),
        .I1(Q[13]),
        .I2(Q[15]),
        .I3(\y_out[1]_i_19_n_0 ),
        .I4(\y_out[1]_i_20_n_0 ),
        .O(\y_out[1]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \y_out[2]_i_1 
       (.I0(\y_out[3]_i_3_n_0 ),
        .I1(\y_out[3]_i_2_n_0 ),
        .I2(\y_out[3]_i_4_n_0 ),
        .I3(\y_out[3]_i_5_n_0 ),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h81177EE8)) 
    \y_out[3]_i_1 
       (.I0(\y_out[3]_i_2_n_0 ),
        .I1(\y_out[3]_i_3_n_0 ),
        .I2(\y_out[3]_i_4_n_0 ),
        .I3(\y_out[3]_i_5_n_0 ),
        .I4(\y_out[3]_i_6_n_0 ),
        .O(D[3]));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_10 
       (.I0(\y_out[1]_i_9_n_0 ),
        .I1(\y_out[1]_i_8_n_0 ),
        .I2(\y_out[1]_i_7_n_0 ),
        .O(\y_out[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[3]_i_11 
       (.I0(\y_out[0]_i_16_n_0 ),
        .I1(Q[0]),
        .I2(\y_out[6]_i_28_n_0 ),
        .I3(\y_out[0]_i_15_n_0 ),
        .I4(\y_out[0]_i_14_n_0 ),
        .I5(\y_out[6]_i_27_n_0 ),
        .O(\y_out[3]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_2 
       (.I0(\y_out[3]_i_7_n_0 ),
        .I1(\y_out[3]_i_8_n_0 ),
        .I2(\y_out[3]_i_9_n_0 ),
        .I3(\y_out[3]_i_10_n_0 ),
        .I4(\y_out[3]_i_11_n_0 ),
        .O(\y_out[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \y_out[3]_i_3 
       (.I0(\y_out[6]_i_8_n_0 ),
        .I1(\y_out[6]_i_9_n_0 ),
        .I2(\y_out[6]_i_10_n_0 ),
        .I3(\y_out[6]_i_11_n_0 ),
        .I4(\y_out[6]_i_12_n_0 ),
        .O(\y_out[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hE88E8EE8)) 
    \y_out[3]_i_4 
       (.I0(\y_out[1]_i_5_n_0 ),
        .I1(\y_out[1]_i_6_n_0 ),
        .I2(\y_out[1]_i_2_n_0 ),
        .I3(\y_out[1]_i_3_n_0 ),
        .I4(\y_out[1]_i_4_n_0 ),
        .O(\y_out[3]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[3]_i_5 
       (.I0(\y_out[1]_i_2_n_0 ),
        .I1(\y_out[1]_i_3_n_0 ),
        .I2(\y_out[1]_i_4_n_0 ),
        .O(\y_out[3]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[3]_i_6 
       (.I0(\y_out[6]_i_2_n_0 ),
        .I1(\y_out[6]_i_3_n_0 ),
        .I2(\y_out[6]_i_4_n_0 ),
        .O(\y_out[3]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_7 
       (.I0(Q[41]),
        .I1(Q[40]),
        .I2(Q[42]),
        .I3(\y_out[0]_i_12_n_0 ),
        .I4(\y_out[0]_i_13_n_0 ),
        .O(\y_out[3]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_8 
       (.I0(Q[23]),
        .I1(Q[22]),
        .I2(Q[24]),
        .I3(\y_out[0]_i_10_n_0 ),
        .I4(\y_out[0]_i_11_n_0 ),
        .O(\y_out[3]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[3]_i_9 
       (.I0(Q[32]),
        .I1(Q[31]),
        .I2(Q[33]),
        .I3(\y_out[0]_i_8_n_0 ),
        .I4(\y_out[0]_i_9_n_0 ),
        .O(\y_out[3]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \y_out[4]_i_1 
       (.I0(\y_out[6]_i_2_n_0 ),
        .I1(\y_out[6]_i_3_n_0 ),
        .I2(\y_out[6]_i_4_n_0 ),
        .I3(\y_out[6]_i_7_n_0 ),
        .I4(\y_out[4]_i_2_n_0 ),
        .O(D[4]));
  LUT6 #(
    .INIT(64'h17FFFFE8FFE8E800)) 
    \y_out[4]_i_2 
       (.I0(\y_out[6]_i_10_n_0 ),
        .I1(\y_out[6]_i_11_n_0 ),
        .I2(\y_out[6]_i_12_n_0 ),
        .I3(\y_out[6]_i_19_n_0 ),
        .I4(\y_out[6]_i_22_n_0 ),
        .I5(\y_out[6]_i_21_n_0 ),
        .O(\y_out[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h17FFFFE8FFE8E800)) 
    \y_out[5]_i_1 
       (.I0(\y_out[6]_i_2_n_0 ),
        .I1(\y_out[6]_i_3_n_0 ),
        .I2(\y_out[6]_i_4_n_0 ),
        .I3(\y_out[6]_i_7_n_0 ),
        .I4(\y_out[6]_i_6_n_0 ),
        .I5(\y_out[6]_i_5_n_0 ),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hE800000000000000)) 
    \y_out[6]_i_1 
       (.I0(\y_out[6]_i_2_n_0 ),
        .I1(\y_out[6]_i_3_n_0 ),
        .I2(\y_out[6]_i_4_n_0 ),
        .I3(\y_out[6]_i_5_n_0 ),
        .I4(\y_out[6]_i_6_n_0 ),
        .I5(\y_out[6]_i_7_n_0 ),
        .O(D[6]));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_10 
       (.I0(\y_out[1]_i_9_n_0 ),
        .I1(\y_out[1]_i_8_n_0 ),
        .I2(\y_out[1]_i_7_n_0 ),
        .O(\y_out[6]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_11 
       (.I0(\y_out[6]_i_24_n_0 ),
        .I1(\y_out[6]_i_25_n_0 ),
        .I2(\y_out[6]_i_26_n_0 ),
        .O(\y_out[6]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_12 
       (.I0(\y_out[3]_i_7_n_0 ),
        .I1(\y_out[3]_i_8_n_0 ),
        .I2(\y_out[3]_i_9_n_0 ),
        .O(\y_out[6]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hE8E8E800E8000000)) 
    \y_out[6]_i_13 
       (.I0(\y_out[0]_i_15_n_0 ),
        .I1(\y_out[0]_i_14_n_0 ),
        .I2(\y_out[6]_i_27_n_0 ),
        .I3(\y_out[0]_i_16_n_0 ),
        .I4(Q[0]),
        .I5(\y_out[6]_i_28_n_0 ),
        .O(\y_out[6]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_14 
       (.I0(Q[56]),
        .I1(Q[55]),
        .I2(Q[57]),
        .I3(\y_out[6]_i_29_n_0 ),
        .I4(\y_out[6]_i_30_n_0 ),
        .O(\y_out[6]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_15 
       (.I0(Q[47]),
        .I1(Q[46]),
        .I2(Q[48]),
        .I3(\y_out[6]_i_31_n_0 ),
        .I4(\y_out[6]_i_32_n_0 ),
        .O(\y_out[6]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_16 
       (.I0(\y_out[6]_i_33_n_0 ),
        .I1(\y_out[6]_i_34_n_0 ),
        .I2(\y_out[6]_i_35_n_0 ),
        .I3(\y_out[6]_i_36_n_0 ),
        .I4(\y_out[6]_i_37_n_0 ),
        .I5(\y_out[6]_i_38_n_0 ),
        .O(\y_out[6]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[6]_i_17 
       (.I0(\y_out[6]_i_39_n_0 ),
        .I1(\y_out[6]_i_40_n_0 ),
        .I2(\y_out[6]_i_38_n_0 ),
        .I3(\y_out[6]_i_41_n_0 ),
        .I4(\y_out[6]_i_35_n_0 ),
        .I5(\y_out[6]_i_42_n_0 ),
        .O(\y_out[6]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h06606FF66FF60660)) 
    \y_out[6]_i_18 
       (.I0(\y_out[6]_i_43_n_0 ),
        .I1(\y_out[6]_i_44_n_0 ),
        .I2(\y_out[6]_i_45_n_0 ),
        .I3(\y_out[6]_i_46_n_0 ),
        .I4(\y_out[6]_i_47_n_0 ),
        .I5(\y_out[6]_i_48_n_0 ),
        .O(\y_out[6]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'hFF969600)) 
    \y_out[6]_i_19 
       (.I0(\y_out[6]_i_49_n_0 ),
        .I1(\y_out[6]_i_50_n_0 ),
        .I2(\y_out[6]_i_15_n_0 ),
        .I3(\y_out[6]_i_14_n_0 ),
        .I4(\y_out[6]_i_13_n_0 ),
        .O(\y_out[6]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'hE88E8EE8)) 
    \y_out[6]_i_2 
       (.I0(\y_out[6]_i_8_n_0 ),
        .I1(\y_out[6]_i_9_n_0 ),
        .I2(\y_out[6]_i_10_n_0 ),
        .I3(\y_out[6]_i_11_n_0 ),
        .I4(\y_out[6]_i_12_n_0 ),
        .O(\y_out[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_20 
       (.I0(\y_out[6]_i_26_n_0 ),
        .I1(\y_out[6]_i_25_n_0 ),
        .I2(\y_out[6]_i_24_n_0 ),
        .I3(\y_out[6]_i_49_n_0 ),
        .I4(\y_out[6]_i_50_n_0 ),
        .I5(\y_out[6]_i_15_n_0 ),
        .O(\y_out[6]_i_20_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_21 
       (.I0(\y_out[6]_i_15_n_0 ),
        .I1(\y_out[6]_i_50_n_0 ),
        .I2(\y_out[6]_i_49_n_0 ),
        .O(\y_out[6]_i_21_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_22 
       (.I0(\y_out[6]_i_24_n_0 ),
        .I1(\y_out[6]_i_25_n_0 ),
        .I2(\y_out[6]_i_26_n_0 ),
        .O(\y_out[6]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \y_out[6]_i_23 
       (.I0(\y_out[6]_i_12_n_0 ),
        .I1(\y_out[6]_i_11_n_0 ),
        .I2(\y_out[6]_i_10_n_0 ),
        .I3(\y_out[6]_i_20_n_0 ),
        .I4(\y_out[6]_i_19_n_0 ),
        .I5(\y_out[6]_i_3_n_0 ),
        .O(\y_out[6]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_24 
       (.I0(Q[20]),
        .I1(Q[19]),
        .I2(Q[21]),
        .I3(\y_out[6]_i_51_n_0 ),
        .I4(\y_out[6]_i_52_n_0 ),
        .O(\y_out[6]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_25 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(\y_out[6]_i_53_n_0 ),
        .I4(\y_out[6]_i_54_n_0 ),
        .O(\y_out[6]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_26 
       (.I0(Q[11]),
        .I1(Q[10]),
        .I2(Q[12]),
        .I3(\y_out[6]_i_55_n_0 ),
        .I4(\y_out[6]_i_56_n_0 ),
        .O(\y_out[6]_i_26_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_27 
       (.I0(Q[51]),
        .I1(Q[49]),
        .I2(Q[50]),
        .O(\y_out[6]_i_27_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \y_out[6]_i_28 
       (.I0(Q[60]),
        .I1(Q[58]),
        .I2(Q[59]),
        .O(\y_out[6]_i_28_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_29 
       (.I0(Q[63]),
        .I1(Q[61]),
        .I2(Q[62]),
        .O(\y_out[6]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF699669960000)) 
    \y_out[6]_i_3 
       (.I0(\y_out[6]_i_13_n_0 ),
        .I1(\y_out[6]_i_14_n_0 ),
        .I2(\y_out[6]_i_15_n_0 ),
        .I3(\y_out[6]_i_16_n_0 ),
        .I4(\y_out[6]_i_17_n_0 ),
        .I5(\y_out[6]_i_18_n_0 ),
        .O(\y_out[6]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_30 
       (.I0(Q[60]),
        .I1(Q[58]),
        .I2(Q[59]),
        .O(\y_out[6]_i_30_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_31 
       (.I0(Q[54]),
        .I1(Q[52]),
        .I2(Q[53]),
        .O(\y_out[6]_i_31_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_32 
       (.I0(Q[51]),
        .I1(Q[49]),
        .I2(Q[50]),
        .O(\y_out[6]_i_32_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_33 
       (.I0(Q[42]),
        .I1(Q[40]),
        .I2(Q[41]),
        .O(\y_out[6]_i_33_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_34 
       (.I0(Q[45]),
        .I1(Q[43]),
        .I2(Q[44]),
        .O(\y_out[6]_i_34_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_35 
       (.I0(Q[39]),
        .I1(Q[37]),
        .I2(Q[38]),
        .O(\y_out[6]_i_35_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_36 
       (.I0(Q[33]),
        .I1(Q[31]),
        .I2(Q[32]),
        .O(\y_out[6]_i_36_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_37 
       (.I0(Q[36]),
        .I1(Q[34]),
        .I2(Q[35]),
        .O(\y_out[6]_i_37_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_38 
       (.I0(Q[30]),
        .I1(Q[28]),
        .I2(Q[29]),
        .O(\y_out[6]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_39 
       (.I0(Q[50]),
        .I1(Q[49]),
        .I2(Q[51]),
        .I3(Q[53]),
        .I4(Q[52]),
        .I5(Q[54]),
        .O(\y_out[6]_i_39_n_0 ));
  LUT5 #(
    .INIT(32'h99969666)) 
    \y_out[6]_i_4 
       (.I0(\y_out[6]_i_19_n_0 ),
        .I1(\y_out[6]_i_20_n_0 ),
        .I2(\y_out[6]_i_10_n_0 ),
        .I3(\y_out[6]_i_11_n_0 ),
        .I4(\y_out[6]_i_12_n_0 ),
        .O(\y_out[6]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_40 
       (.I0(Q[48]),
        .I1(Q[46]),
        .I2(Q[47]),
        .O(\y_out[6]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_41 
       (.I0(Q[32]),
        .I1(Q[31]),
        .I2(Q[33]),
        .I3(Q[35]),
        .I4(Q[34]),
        .I5(Q[36]),
        .O(\y_out[6]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_42 
       (.I0(Q[41]),
        .I1(Q[40]),
        .I2(Q[42]),
        .I3(Q[44]),
        .I4(Q[43]),
        .I5(Q[45]),
        .O(\y_out[6]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_43 
       (.I0(Q[23]),
        .I1(Q[22]),
        .I2(Q[24]),
        .I3(Q[26]),
        .I4(Q[25]),
        .I5(Q[27]),
        .O(\y_out[6]_i_43_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_44 
       (.I0(Q[21]),
        .I1(Q[19]),
        .I2(Q[20]),
        .O(\y_out[6]_i_44_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_45 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .O(\y_out[6]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_46 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[6]),
        .I3(Q[8]),
        .I4(Q[7]),
        .I5(Q[9]),
        .O(\y_out[6]_i_46_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_47 
       (.I0(Q[12]),
        .I1(Q[10]),
        .I2(Q[11]),
        .O(\y_out[6]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h171717E817E8E8E8)) 
    \y_out[6]_i_48 
       (.I0(Q[14]),
        .I1(Q[13]),
        .I2(Q[15]),
        .I3(Q[17]),
        .I4(Q[16]),
        .I5(Q[18]),
        .O(\y_out[6]_i_48_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_49 
       (.I0(Q[38]),
        .I1(Q[37]),
        .I2(Q[39]),
        .I3(\y_out[6]_i_34_n_0 ),
        .I4(\y_out[6]_i_33_n_0 ),
        .O(\y_out[6]_i_49_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \y_out[6]_i_5 
       (.I0(\y_out[6]_i_21_n_0 ),
        .I1(\y_out[6]_i_22_n_0 ),
        .O(\y_out[6]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_50 
       (.I0(Q[29]),
        .I1(Q[28]),
        .I2(Q[30]),
        .I3(\y_out[6]_i_37_n_0 ),
        .I4(\y_out[6]_i_36_n_0 ),
        .O(\y_out[6]_i_50_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_51 
       (.I0(Q[27]),
        .I1(Q[25]),
        .I2(Q[26]),
        .O(\y_out[6]_i_51_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_52 
       (.I0(Q[24]),
        .I1(Q[22]),
        .I2(Q[23]),
        .O(\y_out[6]_i_52_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_53 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[8]),
        .O(\y_out[6]_i_53_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_54 
       (.I0(Q[6]),
        .I1(Q[4]),
        .I2(Q[5]),
        .O(\y_out[6]_i_54_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_55 
       (.I0(Q[18]),
        .I1(Q[16]),
        .I2(Q[17]),
        .O(\y_out[6]_i_55_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \y_out[6]_i_56 
       (.I0(Q[15]),
        .I1(Q[13]),
        .I2(Q[14]),
        .O(\y_out[6]_i_56_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_6 
       (.I0(\y_out[6]_i_10_n_0 ),
        .I1(\y_out[6]_i_11_n_0 ),
        .I2(\y_out[6]_i_12_n_0 ),
        .I3(\y_out[6]_i_19_n_0 ),
        .I4(\y_out[6]_i_20_n_0 ),
        .O(\y_out[6]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8000FEE8FEE88000)) 
    \y_out[6]_i_7 
       (.I0(\y_out[3]_i_5_n_0 ),
        .I1(\y_out[3]_i_4_n_0 ),
        .I2(\y_out[3]_i_2_n_0 ),
        .I3(\y_out[3]_i_3_n_0 ),
        .I4(\y_out[6]_i_2_n_0 ),
        .I5(\y_out[6]_i_23_n_0 ),
        .O(\y_out[6]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \y_out[6]_i_8 
       (.I0(\y_out[0]_i_2_n_0 ),
        .I1(\y_out[0]_i_3_n_0 ),
        .I2(\y_out[0]_i_4_n_0 ),
        .I3(\y_out[1]_i_13_n_0 ),
        .I4(\y_out[1]_i_14_n_0 ),
        .O(\y_out[6]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \y_out[6]_i_9 
       (.I0(\y_out[6]_i_13_n_0 ),
        .I1(\y_out[6]_i_14_n_0 ),
        .I2(\y_out[6]_i_15_n_0 ),
        .I3(\y_out[6]_i_16_n_0 ),
        .I4(\y_out[6]_i_17_n_0 ),
        .I5(\y_out[6]_i_18_n_0 ),
        .O(\y_out[6]_i_9_n_0 ));
endmodule

(* ECO_CHECKSUM = "a9556ce2" *) 
(* NotValidForBitStream *)
module top_beh_64
   (clk,
    x_in,
    y_out);
  input clk;
  input [63:0]x_in;
  output [6:0]y_out;

  wire clk;
  wire p_0_in;
  wire p_10_in;
  wire p_11_in;
  wire p_12_in;
  wire p_13_in;
  wire p_14_in;
  wire p_15_in;
  wire p_16_in;
  wire p_17_in;
  wire p_18_in;
  wire p_19_in;
  wire p_20_in;
  wire p_21_in;
  wire p_22_in;
  wire p_23_in;
  wire p_24_in;
  wire p_25_in;
  wire p_26_in;
  wire p_27_in;
  wire p_28_in;
  wire p_29_in;
  wire p_2_in;
  wire p_30_in;
  wire p_31_in;
  wire p_32_in;
  wire p_33_in;
  wire p_34_in;
  wire p_35_in;
  wire p_36_in;
  wire p_37_in;
  wire p_38_in;
  wire p_39_in;
  wire p_3_in;
  wire p_40_in;
  wire p_41_in;
  wire p_42_in;
  wire p_43_in;
  wire p_44_in;
  wire p_45_in;
  wire p_46_in;
  wire p_47_in;
  wire p_48_in;
  wire p_49_in;
  wire p_4_in;
  wire p_50_in;
  wire p_51_in;
  wire p_52_in;
  wire p_53_in;
  wire p_54_in;
  wire p_55_in;
  wire p_56_in;
  wire p_57_in;
  wire p_58_in;
  wire p_59_in;
  wire p_5_in;
  wire p_60_in;
  wire p_61_in;
  wire p_62_in;
  wire p_63_in;
  wire p_6_in;
  wire p_7_in;
  wire p_8_in;
  wire p_9_in;
  wire [63:0]x_in;
  wire \x_q_reg_n_0_[0] ;
  wire [6:0]y;
  wire [6:0]y_out;

initial begin
 $sdf_annotate("post_route.sdf",,,,"tool_control");
end
  pc_beh_64 dut
       (.D(y),
        .Q({p_63_in,p_62_in,p_61_in,p_60_in,p_59_in,p_58_in,p_57_in,p_56_in,p_55_in,p_54_in,p_53_in,p_52_in,p_51_in,p_50_in,p_49_in,p_48_in,p_47_in,p_46_in,p_45_in,p_44_in,p_43_in,p_42_in,p_41_in,p_40_in,p_39_in,p_38_in,p_37_in,p_36_in,p_35_in,p_34_in,p_33_in,p_32_in,p_31_in,p_30_in,p_29_in,p_28_in,p_27_in,p_26_in,p_25_in,p_24_in,p_23_in,p_22_in,p_21_in,p_20_in,p_19_in,p_18_in,p_17_in,p_16_in,p_15_in,p_14_in,p_13_in,p_12_in,p_11_in,p_10_in,p_9_in,p_8_in,p_7_in,p_6_in,p_5_in,p_4_in,p_3_in,p_2_in,p_0_in,\x_q_reg_n_0_[0] }));
  FDRE \x_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[0]),
        .Q(\x_q_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \x_q_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[10]),
        .Q(p_10_in),
        .R(1'b0));
  FDRE \x_q_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[11]),
        .Q(p_11_in),
        .R(1'b0));
  FDRE \x_q_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[12]),
        .Q(p_12_in),
        .R(1'b0));
  FDRE \x_q_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[13]),
        .Q(p_13_in),
        .R(1'b0));
  FDRE \x_q_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[14]),
        .Q(p_14_in),
        .R(1'b0));
  FDRE \x_q_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[15]),
        .Q(p_15_in),
        .R(1'b0));
  FDRE \x_q_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[16]),
        .Q(p_16_in),
        .R(1'b0));
  FDRE \x_q_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[17]),
        .Q(p_17_in),
        .R(1'b0));
  FDRE \x_q_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[18]),
        .Q(p_18_in),
        .R(1'b0));
  FDRE \x_q_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[19]),
        .Q(p_19_in),
        .R(1'b0));
  FDRE \x_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[1]),
        .Q(p_0_in),
        .R(1'b0));
  FDRE \x_q_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[20]),
        .Q(p_20_in),
        .R(1'b0));
  FDRE \x_q_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[21]),
        .Q(p_21_in),
        .R(1'b0));
  FDRE \x_q_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[22]),
        .Q(p_22_in),
        .R(1'b0));
  FDRE \x_q_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[23]),
        .Q(p_23_in),
        .R(1'b0));
  FDRE \x_q_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[24]),
        .Q(p_24_in),
        .R(1'b0));
  FDRE \x_q_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[25]),
        .Q(p_25_in),
        .R(1'b0));
  FDRE \x_q_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[26]),
        .Q(p_26_in),
        .R(1'b0));
  FDRE \x_q_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[27]),
        .Q(p_27_in),
        .R(1'b0));
  FDRE \x_q_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[28]),
        .Q(p_28_in),
        .R(1'b0));
  FDRE \x_q_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[29]),
        .Q(p_29_in),
        .R(1'b0));
  FDRE \x_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[2]),
        .Q(p_2_in),
        .R(1'b0));
  FDRE \x_q_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[30]),
        .Q(p_30_in),
        .R(1'b0));
  FDRE \x_q_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[31]),
        .Q(p_31_in),
        .R(1'b0));
  FDRE \x_q_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[32]),
        .Q(p_32_in),
        .R(1'b0));
  FDRE \x_q_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[33]),
        .Q(p_33_in),
        .R(1'b0));
  FDRE \x_q_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[34]),
        .Q(p_34_in),
        .R(1'b0));
  FDRE \x_q_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[35]),
        .Q(p_35_in),
        .R(1'b0));
  FDRE \x_q_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[36]),
        .Q(p_36_in),
        .R(1'b0));
  FDRE \x_q_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[37]),
        .Q(p_37_in),
        .R(1'b0));
  FDRE \x_q_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[38]),
        .Q(p_38_in),
        .R(1'b0));
  FDRE \x_q_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[39]),
        .Q(p_39_in),
        .R(1'b0));
  FDRE \x_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[3]),
        .Q(p_3_in),
        .R(1'b0));
  FDRE \x_q_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[40]),
        .Q(p_40_in),
        .R(1'b0));
  FDRE \x_q_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[41]),
        .Q(p_41_in),
        .R(1'b0));
  FDRE \x_q_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[42]),
        .Q(p_42_in),
        .R(1'b0));
  FDRE \x_q_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[43]),
        .Q(p_43_in),
        .R(1'b0));
  FDRE \x_q_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[44]),
        .Q(p_44_in),
        .R(1'b0));
  FDRE \x_q_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[45]),
        .Q(p_45_in),
        .R(1'b0));
  FDRE \x_q_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[46]),
        .Q(p_46_in),
        .R(1'b0));
  FDRE \x_q_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[47]),
        .Q(p_47_in),
        .R(1'b0));
  FDRE \x_q_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[48]),
        .Q(p_48_in),
        .R(1'b0));
  FDRE \x_q_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[49]),
        .Q(p_49_in),
        .R(1'b0));
  FDRE \x_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[4]),
        .Q(p_4_in),
        .R(1'b0));
  FDRE \x_q_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[50]),
        .Q(p_50_in),
        .R(1'b0));
  FDRE \x_q_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[51]),
        .Q(p_51_in),
        .R(1'b0));
  FDRE \x_q_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[52]),
        .Q(p_52_in),
        .R(1'b0));
  FDRE \x_q_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[53]),
        .Q(p_53_in),
        .R(1'b0));
  FDRE \x_q_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[54]),
        .Q(p_54_in),
        .R(1'b0));
  FDRE \x_q_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[55]),
        .Q(p_55_in),
        .R(1'b0));
  FDRE \x_q_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[56]),
        .Q(p_56_in),
        .R(1'b0));
  FDRE \x_q_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[57]),
        .Q(p_57_in),
        .R(1'b0));
  FDRE \x_q_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[58]),
        .Q(p_58_in),
        .R(1'b0));
  FDRE \x_q_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[59]),
        .Q(p_59_in),
        .R(1'b0));
  FDRE \x_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[5]),
        .Q(p_5_in),
        .R(1'b0));
  FDRE \x_q_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[60]),
        .Q(p_60_in),
        .R(1'b0));
  FDRE \x_q_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[61]),
        .Q(p_61_in),
        .R(1'b0));
  FDRE \x_q_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[62]),
        .Q(p_62_in),
        .R(1'b0));
  FDRE \x_q_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[63]),
        .Q(p_63_in),
        .R(1'b0));
  FDRE \x_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[6]),
        .Q(p_6_in),
        .R(1'b0));
  FDRE \x_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[7]),
        .Q(p_7_in),
        .R(1'b0));
  FDRE \x_q_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[8]),
        .Q(p_8_in),
        .R(1'b0));
  FDRE \x_q_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(x_in[9]),
        .Q(p_9_in),
        .R(1'b0));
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
