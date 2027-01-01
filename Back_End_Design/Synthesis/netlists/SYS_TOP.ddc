/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Mon Sep 28 03:48:29 2026
/////////////////////////////////////////////////////////////


module CLK_DIV_MUX_Data_Width8_Prescale_width6 ( IN, OUT );
  input [5:0] IN;
  output [7:0] OUT;
  wire   n5, n6, n7, n8, n9, n14, n15, n16, n17;

  INVX2M U3 ( .A(1'b1), .Y(OUT[7]) );
  INVX2M U5 ( .A(1'b1), .Y(OUT[6]) );
  INVX2M U7 ( .A(1'b1), .Y(OUT[5]) );
  INVX2M U9 ( .A(1'b1), .Y(OUT[4]) );
  NAND4BX1M U11 ( .AN(IN[4]), .B(IN[3]), .C(n15), .D(n14), .Y(n6) );
  NAND4BX1M U12 ( .AN(IN[3]), .B(IN[4]), .C(n15), .D(n14), .Y(n7) );
  NOR3X2M U13 ( .A(n7), .B(IN[1]), .C(IN[0]), .Y(OUT[1]) );
  OAI211X2M U14 ( .A0(n8), .A1(n9), .B0(n17), .C0(n16), .Y(OUT[0]) );
  NAND2X2M U15 ( .A(n7), .B(n6), .Y(n9) );
  NOR4X1M U16 ( .A(IN[5]), .B(IN[4]), .C(IN[3]), .D(n15), .Y(n8) );
  NOR3X2M U17 ( .A(n6), .B(IN[1]), .C(IN[0]), .Y(OUT[2]) );
  NOR4X1M U18 ( .A(n5), .B(IN[3]), .C(IN[5]), .D(IN[4]), .Y(OUT[3]) );
  NAND3X2M U19 ( .A(n17), .B(n16), .C(IN[2]), .Y(n5) );
  INVX2M U20 ( .A(IN[0]), .Y(n17) );
  INVX2M U21 ( .A(IN[2]), .Y(n15) );
  INVX2M U22 ( .A(IN[1]), .Y(n16) );
  INVX2M U23 ( .A(IN[5]), .Y(n14) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M U0_TLATNCAX12M ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module Clk_Div_Div_Ratio8_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module Clk_Div_Div_Ratio8_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk, flag, N11, N13, N14, N15, N16, N17, N18, N22, N26, N27,
         N28, N29, N30, N31, N32, N33, N48, N49, N50, N51, N52, N53, N54, N55,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44;
  wire   [7:0] counter;

  Clk_Div_Div_Ratio8_0_DW01_inc_0 add_68 ( .A(counter), .SUM({N33, N32, N31, 
        N30, N29, N28, N27, N26}) );
  DFFRQX2M flag_reg ( .D(n22), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M div_clk_reg ( .D(n21), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_clk) );
  DFFRQX2M \counter_reg[7]  ( .D(N55), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[2]  ( .D(N50), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[3]  ( .D(N51), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  DFFRQX2M \counter_reg[4]  ( .D(N52), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[5]  ( .D(N53), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[6]  ( .D(N54), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[1]  ( .D(N49), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  DFFRX1M \counter_reg[0]  ( .D(N48), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]), .QN(n28) );
  INVX2M U3 ( .A(n15), .Y(n41) );
  AND2X2M U4 ( .A(N32), .B(n41), .Y(N54) );
  AND2X2M U5 ( .A(N31), .B(n41), .Y(N53) );
  AND2X2M U6 ( .A(N30), .B(n41), .Y(N52) );
  AND2X2M U7 ( .A(N29), .B(n41), .Y(N51) );
  AND2X2M U8 ( .A(N28), .B(n41), .Y(N50) );
  AND2X2M U9 ( .A(N27), .B(n41), .Y(N49) );
  INVX2M U10 ( .A(n14), .Y(n42) );
  MX2X2M U11 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  OAI32X1M U12 ( .A0(n14), .A1(div_clk), .A2(n41), .B0(n15), .B1(n44), .Y(n21)
         );
  INVX2M U13 ( .A(div_clk), .Y(n44) );
  OAI32X1M U14 ( .A0(n14), .A1(flag), .A2(n40), .B0(n43), .B1(n16), .Y(n22) );
  INVX2M U15 ( .A(n16), .Y(n40) );
  NAND2X2M U16 ( .A(n42), .B(n17), .Y(n16) );
  OAI211X2M U17 ( .A0(i_div_ratio[0]), .A1(n1), .B0(n17), .C0(n42), .Y(n15) );
  NAND2X2M U18 ( .A(i_div_ratio[0]), .B(n19), .Y(n17) );
  OAI2BB2X1M U19 ( .B0(n1), .B1(n43), .A0N(N22), .A1N(n43), .Y(n19) );
  NAND4X2M U20 ( .A(n27), .B(n26), .C(n25), .D(n24), .Y(n1) );
  AND2X2M U21 ( .A(N26), .B(n41), .Y(N48) );
  AND2X2M U22 ( .A(N33), .B(n41), .Y(N55) );
  INVX2M U23 ( .A(flag), .Y(n43) );
  OR2X2M U24 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n3) );
  OR4X1M U25 ( .A(i_div_ratio[3]), .B(i_div_ratio[2]), .C(i_div_ratio[1]), .D(
        n20), .Y(n18) );
  OR4X1M U26 ( .A(i_div_ratio[5]), .B(i_div_ratio[4]), .C(i_div_ratio[7]), .D(
        i_div_ratio[6]), .Y(n20) );
  NAND2X2M U27 ( .A(i_clk_en), .B(n18), .Y(n14) );
  NOR2BX2M U28 ( .AN(i_clk_en), .B(n18), .Y(N0) );
  AOI21BX2M U29 ( .A0(i_div_ratio[1]), .A1(i_div_ratio[2]), .B0N(n3), .Y(n2)
         );
  CLKINVX1M U30 ( .A(i_div_ratio[1]), .Y(N11) );
  OR2X1M U31 ( .A(n3), .B(i_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U32 ( .A0N(n3), .A1N(i_div_ratio[3]), .B0(n4), .Y(N13) );
  OR2X1M U33 ( .A(n4), .B(i_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U34 ( .A0N(n4), .A1N(i_div_ratio[4]), .B0(n5), .Y(N14) );
  OR2X1M U35 ( .A(n5), .B(i_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U36 ( .A0N(n5), .A1N(i_div_ratio[5]), .B0(n6), .Y(N15) );
  XNOR2X1M U37 ( .A(i_div_ratio[6]), .B(n6), .Y(N16) );
  NOR3X1M U38 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n6), .Y(N18) );
  OAI21X1M U39 ( .A0(i_div_ratio[6]), .A1(n6), .B0(i_div_ratio[7]), .Y(n7) );
  NAND2BX1M U40 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U41 ( .A(N13), .B(counter[2]), .Y(n27) );
  NOR2X1M U42 ( .A(n28), .B(N11), .Y(n8) );
  OAI22X1M U43 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n2), .Y(n26) );
  CLKNAND2X2M U44 ( .A(N11), .B(n28), .Y(n9) );
  AOI22X1M U45 ( .A0(n9), .A1(n2), .B0(n9), .B1(counter[1]), .Y(n10) );
  NOR3X1M U46 ( .A(n10), .B(N18), .C(counter[7]), .Y(n25) );
  CLKXOR2X2M U47 ( .A(N14), .B(counter[3]), .Y(n23) );
  CLKXOR2X2M U48 ( .A(N15), .B(counter[4]), .Y(n13) );
  CLKXOR2X2M U49 ( .A(N16), .B(counter[5]), .Y(n12) );
  CLKXOR2X2M U50 ( .A(N17), .B(counter[6]), .Y(n11) );
  NOR4X1M U51 ( .A(n23), .B(n13), .C(n12), .D(n11), .Y(n24) );
  NOR2BX1M U52 ( .AN(counter[0]), .B(i_div_ratio[1]), .Y(n29) );
  OAI2B2X1M U53 ( .A1N(i_div_ratio[2]), .A0(n29), .B0(counter[1]), .B1(n29), 
        .Y(n33) );
  XNOR2X1M U54 ( .A(i_div_ratio[3]), .B(counter[2]), .Y(n32) );
  NOR2BX1M U55 ( .AN(i_div_ratio[1]), .B(counter[0]), .Y(n30) );
  OAI2B2X1M U56 ( .A1N(counter[1]), .A0(n30), .B0(i_div_ratio[2]), .B1(n30), 
        .Y(n31) );
  NAND4BX1M U57 ( .AN(counter[7]), .B(n33), .C(n32), .D(n31), .Y(n39) );
  XNOR2X1M U58 ( .A(i_div_ratio[7]), .B(counter[6]), .Y(n37) );
  XNOR2X1M U59 ( .A(i_div_ratio[6]), .B(counter[5]), .Y(n36) );
  XNOR2X1M U60 ( .A(i_div_ratio[5]), .B(counter[4]), .Y(n35) );
  XNOR2X1M U61 ( .A(i_div_ratio[4]), .B(counter[3]), .Y(n34) );
  NAND4X1M U62 ( .A(n37), .B(n36), .C(n35), .D(n34), .Y(n38) );
  NOR2X1M U63 ( .A(n39), .B(n38), .Y(N22) );
endmodule


module Clk_Div_Div_Ratio8_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module Clk_Div_Div_Ratio8_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk, flag, N11, N13, N14, N15, N16, N17, N18, N22, N26, N27,
         N28, N29, N30, N31, N32, N33, N48, N49, N50, N51, N52, N53, N54, N55,
         n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53;
  wire   [7:0] counter;

  Clk_Div_Div_Ratio8_1_DW01_inc_0 add_68 ( .A(counter), .SUM({N33, N32, N31, 
        N30, N29, N28, N27, N26}) );
  DFFRQX2M flag_reg ( .D(n45), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M div_clk_reg ( .D(n46), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_clk) );
  DFFRQX2M \counter_reg[7]  ( .D(N55), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(N48), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[2]  ( .D(N50), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[3]  ( .D(N51), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  DFFRQX2M \counter_reg[4]  ( .D(N52), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[5]  ( .D(N53), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[6]  ( .D(N54), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[1]  ( .D(N49), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  INVX2M U3 ( .A(n52), .Y(n40) );
  OAI211X2M U4 ( .A0(i_div_ratio[0]), .A1(n2), .B0(n50), .C0(n44), .Y(n52) );
  NAND2X2M U5 ( .A(i_div_ratio[0]), .B(n48), .Y(n50) );
  OAI2BB2X1M U6 ( .B0(n2), .B1(n42), .A0N(N22), .A1N(n42), .Y(n48) );
  AND2X2M U7 ( .A(N32), .B(n40), .Y(N54) );
  AND2X2M U8 ( .A(N31), .B(n40), .Y(N53) );
  AND2X2M U9 ( .A(N30), .B(n40), .Y(N52) );
  AND2X2M U10 ( .A(N29), .B(n40), .Y(N51) );
  AND2X2M U11 ( .A(N28), .B(n40), .Y(N50) );
  AND2X2M U12 ( .A(N27), .B(n40), .Y(N49) );
  OR2X2M U13 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n3) );
  AOI21BX2M U14 ( .A0(i_div_ratio[1]), .A1(i_div_ratio[2]), .B0N(n3), .Y(n1)
         );
  INVX2M U15 ( .A(n53), .Y(n44) );
  MX2X2M U16 ( .A(div_clk), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  OAI32X1M U17 ( .A0(n53), .A1(div_clk), .A2(n40), .B0(n52), .B1(n43), .Y(n46)
         );
  INVX2M U18 ( .A(div_clk), .Y(n43) );
  OAI32X1M U19 ( .A0(n53), .A1(flag), .A2(n41), .B0(n42), .B1(n51), .Y(n45) );
  INVX2M U20 ( .A(n51), .Y(n41) );
  NAND2X2M U21 ( .A(n44), .B(n50), .Y(n51) );
  NAND4X2M U22 ( .A(n27), .B(n26), .C(n25), .D(n24), .Y(n2) );
  INVX2M U23 ( .A(counter[0]), .Y(n28) );
  AND2X2M U24 ( .A(N26), .B(n40), .Y(N48) );
  AND2X2M U25 ( .A(N33), .B(n40), .Y(N55) );
  INVX2M U26 ( .A(flag), .Y(n42) );
  OR4X1M U27 ( .A(i_div_ratio[3]), .B(i_div_ratio[2]), .C(i_div_ratio[1]), .D(
        n47), .Y(n49) );
  OR4X1M U28 ( .A(i_div_ratio[5]), .B(i_div_ratio[4]), .C(i_div_ratio[7]), .D(
        i_div_ratio[6]), .Y(n47) );
  NAND2X2M U29 ( .A(i_clk_en), .B(n49), .Y(n53) );
  NOR2BX2M U30 ( .AN(i_clk_en), .B(n49), .Y(N0) );
  CLKINVX1M U31 ( .A(i_div_ratio[1]), .Y(N11) );
  OR2X1M U32 ( .A(n3), .B(i_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U33 ( .A0N(n3), .A1N(i_div_ratio[3]), .B0(n4), .Y(N13) );
  OR2X1M U34 ( .A(n4), .B(i_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U35 ( .A0N(n4), .A1N(i_div_ratio[4]), .B0(n5), .Y(N14) );
  OR2X1M U36 ( .A(n5), .B(i_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U37 ( .A0N(n5), .A1N(i_div_ratio[5]), .B0(n6), .Y(N15) );
  XNOR2X1M U38 ( .A(i_div_ratio[6]), .B(n6), .Y(N16) );
  NOR3X1M U39 ( .A(i_div_ratio[6]), .B(i_div_ratio[7]), .C(n6), .Y(N18) );
  OAI21X1M U40 ( .A0(i_div_ratio[6]), .A1(n6), .B0(i_div_ratio[7]), .Y(n7) );
  NAND2BX1M U41 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U42 ( .A(N13), .B(counter[2]), .Y(n27) );
  NOR2X1M U43 ( .A(n28), .B(N11), .Y(n8) );
  OAI22X1M U44 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n1), .Y(n26) );
  CLKNAND2X2M U45 ( .A(N11), .B(n28), .Y(n9) );
  AOI22X1M U46 ( .A0(n9), .A1(n1), .B0(n9), .B1(counter[1]), .Y(n10) );
  NOR3X1M U47 ( .A(n10), .B(N18), .C(counter[7]), .Y(n25) );
  CLKXOR2X2M U48 ( .A(N14), .B(counter[3]), .Y(n23) );
  CLKXOR2X2M U49 ( .A(N15), .B(counter[4]), .Y(n13) );
  CLKXOR2X2M U50 ( .A(N16), .B(counter[5]), .Y(n12) );
  CLKXOR2X2M U51 ( .A(N17), .B(counter[6]), .Y(n11) );
  NOR4X1M U52 ( .A(n23), .B(n13), .C(n12), .D(n11), .Y(n24) );
  NOR2BX1M U53 ( .AN(counter[0]), .B(i_div_ratio[1]), .Y(n29) );
  OAI2B2X1M U54 ( .A1N(i_div_ratio[2]), .A0(n29), .B0(counter[1]), .B1(n29), 
        .Y(n33) );
  XNOR2X1M U55 ( .A(i_div_ratio[3]), .B(counter[2]), .Y(n32) );
  NOR2BX1M U56 ( .AN(i_div_ratio[1]), .B(counter[0]), .Y(n30) );
  OAI2B2X1M U57 ( .A1N(counter[1]), .A0(n30), .B0(i_div_ratio[2]), .B1(n30), 
        .Y(n31) );
  NAND4BX1M U58 ( .AN(counter[7]), .B(n33), .C(n32), .D(n31), .Y(n39) );
  XNOR2X1M U59 ( .A(i_div_ratio[7]), .B(counter[6]), .Y(n37) );
  XNOR2X1M U60 ( .A(i_div_ratio[6]), .B(counter[5]), .Y(n36) );
  XNOR2X1M U61 ( .A(i_div_ratio[5]), .B(counter[4]), .Y(n35) );
  XNOR2X1M U62 ( .A(i_div_ratio[4]), .B(counter[3]), .Y(n34) );
  NAND4X1M U63 ( .A(n37), .B(n36), .C(n35), .D(n34), .Y(n38) );
  NOR2X1M U64 ( .A(n39), .B(n38), .Y(N22) );
endmodule


module RST_SYNC_NUM_STAGES2_0 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \sync_stages[0] ;

  DFFRQX2M \sync_stages_reg[1]  ( .D(\sync_stages[0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC_RST) );
  DFFRQX2M \sync_stages_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(
        \sync_stages[0] ) );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \sync_stages[0] ;

  DFFRQX2M \sync_stages_reg[1]  ( .D(\sync_stages[0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC_RST) );
  DFFRQX2M \sync_stages_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(
        \sync_stages[0] ) );
endmodule


module Register_File_Add_Width4_Data_Width8_Reg_Depth16 ( CLK, RST, WrEn, RdEn, 
        Address, WrData, RdData, RdData_Valid, REG0, REG1, REG2, REG3 );
  input [3:0] Address;
  input [7:0] WrData;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, WrEn, RdEn;
  output RdData_Valid;
  wire   N9, N10, N11, N12, \Register[15][7] , \Register[15][6] ,
         \Register[15][5] , \Register[15][4] , \Register[15][3] ,
         \Register[15][2] , \Register[15][1] , \Register[15][0] ,
         \Register[14][7] , \Register[14][6] , \Register[14][5] ,
         \Register[14][4] , \Register[14][3] , \Register[14][2] ,
         \Register[14][1] , \Register[14][0] , \Register[13][7] ,
         \Register[13][6] , \Register[13][5] , \Register[13][4] ,
         \Register[13][3] , \Register[13][2] , \Register[13][1] ,
         \Register[13][0] , \Register[12][7] , \Register[12][6] ,
         \Register[12][5] , \Register[12][4] , \Register[12][3] ,
         \Register[12][2] , \Register[12][1] , \Register[12][0] ,
         \Register[11][7] , \Register[11][6] , \Register[11][5] ,
         \Register[11][4] , \Register[11][3] , \Register[11][2] ,
         \Register[11][1] , \Register[11][0] , \Register[10][7] ,
         \Register[10][6] , \Register[10][5] , \Register[10][4] ,
         \Register[10][3] , \Register[10][2] , \Register[10][1] ,
         \Register[10][0] , \Register[9][7] , \Register[9][6] ,
         \Register[9][5] , \Register[9][4] , \Register[9][3] ,
         \Register[9][2] , \Register[9][1] , \Register[9][0] ,
         \Register[8][7] , \Register[8][6] , \Register[8][5] ,
         \Register[8][4] , \Register[8][3] , \Register[8][2] ,
         \Register[8][1] , \Register[8][0] , \Register[7][7] ,
         \Register[7][6] , \Register[7][5] , \Register[7][4] ,
         \Register[7][3] , \Register[7][2] , \Register[7][1] ,
         \Register[7][0] , \Register[6][7] , \Register[6][6] ,
         \Register[6][5] , \Register[6][4] , \Register[6][3] ,
         \Register[6][2] , \Register[6][1] , \Register[6][0] ,
         \Register[5][7] , \Register[5][6] , \Register[5][5] ,
         \Register[5][4] , \Register[5][3] , \Register[5][2] ,
         \Register[5][1] , \Register[5][0] , \Register[4][7] ,
         \Register[4][6] , \Register[4][5] , \Register[4][4] ,
         \Register[4][3] , \Register[4][2] , \Register[4][1] ,
         \Register[4][0] , N48, N49, N50, N51, N52, N53, N54, N55, N56, n2,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24,
         n26, n27, n28, n29, n30, n31, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68,
         n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82,
         n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96,
         n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108,
         n109, n110, n111, n112, n113, n114, n115, n116, n117, n118, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n1, n3, n4, n5,
         n6, n7, n8, n9, n10, n25, n32, n173, n174, n175, n176, n177, n178,
         n179, n180, n181, n182, n183, n184, n185, n186, n187, n188, n189,
         n190, n191, n192, n193, n194, n195, n196, n197, n198, n199, n200,
         n201, n202, n203, n204, n205, n206, n207, n208, n209, n210, n211,
         n212, n213, n214, n215, n216, n217, n218, n219, n220, n221, n222,
         n223, n224, n225, n226, n227, n228, n229, n230, n231, n232, n233,
         n234, n235, n236, n237, n238, n239, n240, n241, n242, n243, n244,
         n245, n246, n247, n248, n249, n250, n251, n252, n253, n254, n255,
         n256, n257, n258, n259, n260, n261, n262, n263, n264, n265, n266,
         n267, n268, n269, n270, n271, n272, n273, n274, n275, n276, n277,
         n278, n279, n280, n281, n282, n283, n284, n285, n286, n287, n288,
         n289, n290, n291, n292, n293, n294, n295, n296, n297, n298, n299,
         n300, n301, n302, n303, n304, n305;
  assign N9 = Address[0];
  assign N10 = Address[1];
  assign N11 = Address[2];
  assign N12 = Address[3];

  DFFRQX2M \Register_reg[15][7]  ( .D(n172), .CK(CLK), .RN(n274), .Q(
        \Register[15][7] ) );
  DFFRQX2M \Register_reg[15][6]  ( .D(n171), .CK(CLK), .RN(n278), .Q(
        \Register[15][6] ) );
  DFFRQX2M \Register_reg[15][5]  ( .D(n170), .CK(CLK), .RN(n275), .Q(
        \Register[15][5] ) );
  DFFRQX2M \Register_reg[15][4]  ( .D(n169), .CK(CLK), .RN(n275), .Q(
        \Register[15][4] ) );
  DFFRQX2M \Register_reg[15][3]  ( .D(n168), .CK(CLK), .RN(n275), .Q(
        \Register[15][3] ) );
  DFFRQX2M \Register_reg[15][2]  ( .D(n167), .CK(CLK), .RN(n275), .Q(
        \Register[15][2] ) );
  DFFRQX2M \Register_reg[15][1]  ( .D(n166), .CK(CLK), .RN(n275), .Q(
        \Register[15][1] ) );
  DFFRQX2M \Register_reg[15][0]  ( .D(n165), .CK(CLK), .RN(n274), .Q(
        \Register[15][0] ) );
  DFFRQX2M \Register_reg[13][7]  ( .D(n156), .CK(CLK), .RN(n274), .Q(
        \Register[13][7] ) );
  DFFRQX2M \Register_reg[13][6]  ( .D(n155), .CK(CLK), .RN(n276), .Q(
        \Register[13][6] ) );
  DFFRQX2M \Register_reg[13][5]  ( .D(n154), .CK(CLK), .RN(n276), .Q(
        \Register[13][5] ) );
  DFFRQX2M \Register_reg[13][4]  ( .D(n153), .CK(CLK), .RN(n276), .Q(
        \Register[13][4] ) );
  DFFRQX2M \Register_reg[13][3]  ( .D(n152), .CK(CLK), .RN(n276), .Q(
        \Register[13][3] ) );
  DFFRQX2M \Register_reg[13][2]  ( .D(n151), .CK(CLK), .RN(n276), .Q(
        \Register[13][2] ) );
  DFFRQX2M \Register_reg[13][1]  ( .D(n150), .CK(CLK), .RN(n275), .Q(
        \Register[13][1] ) );
  DFFRQX2M \Register_reg[13][0]  ( .D(n149), .CK(CLK), .RN(n275), .Q(
        \Register[13][0] ) );
  DFFRQX2M \Register_reg[11][7]  ( .D(n140), .CK(CLK), .RN(n277), .Q(
        \Register[11][7] ) );
  DFFRQX2M \Register_reg[11][6]  ( .D(n139), .CK(CLK), .RN(n277), .Q(
        \Register[11][6] ) );
  DFFRQX2M \Register_reg[11][5]  ( .D(n138), .CK(CLK), .RN(n277), .Q(
        \Register[11][5] ) );
  DFFRQX2M \Register_reg[11][4]  ( .D(n137), .CK(CLK), .RN(n277), .Q(
        \Register[11][4] ) );
  DFFRQX2M \Register_reg[11][3]  ( .D(n136), .CK(CLK), .RN(n277), .Q(
        \Register[11][3] ) );
  DFFRQX2M \Register_reg[11][2]  ( .D(n135), .CK(CLK), .RN(n276), .Q(
        \Register[11][2] ) );
  DFFRQX2M \Register_reg[11][1]  ( .D(n134), .CK(CLK), .RN(n276), .Q(
        \Register[11][1] ) );
  DFFRQX2M \Register_reg[11][0]  ( .D(n133), .CK(CLK), .RN(n276), .Q(
        \Register[11][0] ) );
  DFFRQX2M \Register_reg[9][7]  ( .D(n124), .CK(CLK), .RN(n278), .Q(
        \Register[9][7] ) );
  DFFRQX2M \Register_reg[9][6]  ( .D(n123), .CK(CLK), .RN(n278), .Q(
        \Register[9][6] ) );
  DFFRQX2M \Register_reg[9][5]  ( .D(n122), .CK(CLK), .RN(n278), .Q(
        \Register[9][5] ) );
  DFFRQX2M \Register_reg[9][4]  ( .D(n121), .CK(CLK), .RN(n278), .Q(
        \Register[9][4] ) );
  DFFRQX2M \Register_reg[9][3]  ( .D(n120), .CK(CLK), .RN(n277), .Q(
        \Register[9][3] ) );
  DFFRQX2M \Register_reg[9][2]  ( .D(n119), .CK(CLK), .RN(n277), .Q(
        \Register[9][2] ) );
  DFFRQX2M \Register_reg[9][1]  ( .D(n118), .CK(CLK), .RN(n277), .Q(
        \Register[9][1] ) );
  DFFRQX2M \Register_reg[9][0]  ( .D(n117), .CK(CLK), .RN(n277), .Q(
        \Register[9][0] ) );
  DFFRQX2M \Register_reg[7][7]  ( .D(n108), .CK(CLK), .RN(n279), .Q(
        \Register[7][7] ) );
  DFFRQX2M \Register_reg[7][6]  ( .D(n107), .CK(CLK), .RN(n279), .Q(
        \Register[7][6] ) );
  DFFRQX2M \Register_reg[7][5]  ( .D(n106), .CK(CLK), .RN(n279), .Q(
        \Register[7][5] ) );
  DFFRQX2M \Register_reg[7][4]  ( .D(n105), .CK(CLK), .RN(n279), .Q(
        \Register[7][4] ) );
  DFFRQX2M \Register_reg[7][3]  ( .D(n104), .CK(CLK), .RN(n278), .Q(
        \Register[7][3] ) );
  DFFRQX2M \Register_reg[7][2]  ( .D(n103), .CK(CLK), .RN(n278), .Q(
        \Register[7][2] ) );
  DFFRQX2M \Register_reg[7][1]  ( .D(n102), .CK(CLK), .RN(n278), .Q(
        \Register[7][1] ) );
  DFFRQX2M \Register_reg[7][0]  ( .D(n101), .CK(CLK), .RN(n278), .Q(
        \Register[7][0] ) );
  DFFRQX2M \Register_reg[5][7]  ( .D(n92), .CK(CLK), .RN(n280), .Q(
        \Register[5][7] ) );
  DFFRQX2M \Register_reg[5][6]  ( .D(n91), .CK(CLK), .RN(n280), .Q(
        \Register[5][6] ) );
  DFFRQX2M \Register_reg[5][5]  ( .D(n90), .CK(CLK), .RN(n279), .Q(
        \Register[5][5] ) );
  DFFRQX2M \Register_reg[5][4]  ( .D(n89), .CK(CLK), .RN(n279), .Q(
        \Register[5][4] ) );
  DFFRQX2M \Register_reg[5][3]  ( .D(n88), .CK(CLK), .RN(n279), .Q(
        \Register[5][3] ) );
  DFFRQX2M \Register_reg[5][2]  ( .D(n87), .CK(CLK), .RN(n279), .Q(
        \Register[5][2] ) );
  DFFRQX2M \Register_reg[5][1]  ( .D(n86), .CK(CLK), .RN(n279), .Q(
        \Register[5][1] ) );
  DFFRQX2M \Register_reg[5][0]  ( .D(n85), .CK(CLK), .RN(n279), .Q(
        \Register[5][0] ) );
  DFFRQX2M \Register_reg[14][7]  ( .D(n164), .CK(CLK), .RN(n274), .Q(
        \Register[14][7] ) );
  DFFRQX2M \Register_reg[14][6]  ( .D(n163), .CK(CLK), .RN(n274), .Q(
        \Register[14][6] ) );
  DFFRQX2M \Register_reg[14][5]  ( .D(n162), .CK(CLK), .RN(n274), .Q(
        \Register[14][5] ) );
  DFFRQX2M \Register_reg[14][4]  ( .D(n161), .CK(CLK), .RN(n274), .Q(
        \Register[14][4] ) );
  DFFRQX2M \Register_reg[14][3]  ( .D(n160), .CK(CLK), .RN(n274), .Q(
        \Register[14][3] ) );
  DFFRQX2M \Register_reg[14][2]  ( .D(n159), .CK(CLK), .RN(n274), .Q(
        \Register[14][2] ) );
  DFFRQX2M \Register_reg[14][1]  ( .D(n158), .CK(CLK), .RN(n274), .Q(
        \Register[14][1] ) );
  DFFRQX2M \Register_reg[14][0]  ( .D(n157), .CK(CLK), .RN(n274), .Q(
        \Register[14][0] ) );
  DFFRQX2M \Register_reg[12][7]  ( .D(n148), .CK(CLK), .RN(n275), .Q(
        \Register[12][7] ) );
  DFFRQX2M \Register_reg[12][6]  ( .D(n147), .CK(CLK), .RN(n275), .Q(
        \Register[12][6] ) );
  DFFRQX2M \Register_reg[12][5]  ( .D(n146), .CK(CLK), .RN(n275), .Q(
        \Register[12][5] ) );
  DFFRQX2M \Register_reg[12][4]  ( .D(n145), .CK(CLK), .RN(n275), .Q(
        \Register[12][4] ) );
  DFFRQX2M \Register_reg[12][3]  ( .D(n144), .CK(CLK), .RN(n275), .Q(
        \Register[12][3] ) );
  DFFRQX2M \Register_reg[12][2]  ( .D(n143), .CK(CLK), .RN(n275), .Q(
        \Register[12][2] ) );
  DFFRQX2M \Register_reg[12][1]  ( .D(n142), .CK(CLK), .RN(n275), .Q(
        \Register[12][1] ) );
  DFFRQX2M \Register_reg[12][0]  ( .D(n141), .CK(CLK), .RN(n275), .Q(
        \Register[12][0] ) );
  DFFRQX2M \Register_reg[10][7]  ( .D(n132), .CK(CLK), .RN(n276), .Q(
        \Register[10][7] ) );
  DFFRQX2M \Register_reg[10][6]  ( .D(n131), .CK(CLK), .RN(n276), .Q(
        \Register[10][6] ) );
  DFFRQX2M \Register_reg[10][5]  ( .D(n130), .CK(CLK), .RN(n276), .Q(
        \Register[10][5] ) );
  DFFRQX2M \Register_reg[10][4]  ( .D(n129), .CK(CLK), .RN(n276), .Q(
        \Register[10][4] ) );
  DFFRQX2M \Register_reg[10][3]  ( .D(n128), .CK(CLK), .RN(n276), .Q(
        \Register[10][3] ) );
  DFFRQX2M \Register_reg[10][2]  ( .D(n127), .CK(CLK), .RN(n276), .Q(
        \Register[10][2] ) );
  DFFRQX2M \Register_reg[10][1]  ( .D(n126), .CK(CLK), .RN(n276), .Q(
        \Register[10][1] ) );
  DFFRQX2M \Register_reg[10][0]  ( .D(n125), .CK(CLK), .RN(n278), .Q(
        \Register[10][0] ) );
  DFFRQX2M \Register_reg[8][7]  ( .D(n116), .CK(CLK), .RN(n277), .Q(
        \Register[8][7] ) );
  DFFRQX2M \Register_reg[8][6]  ( .D(n115), .CK(CLK), .RN(n277), .Q(
        \Register[8][6] ) );
  DFFRQX2M \Register_reg[8][5]  ( .D(n114), .CK(CLK), .RN(n277), .Q(
        \Register[8][5] ) );
  DFFRQX2M \Register_reg[8][4]  ( .D(n113), .CK(CLK), .RN(n277), .Q(
        \Register[8][4] ) );
  DFFRQX2M \Register_reg[8][3]  ( .D(n112), .CK(CLK), .RN(n277), .Q(
        \Register[8][3] ) );
  DFFRQX2M \Register_reg[8][2]  ( .D(n111), .CK(CLK), .RN(n277), .Q(
        \Register[8][2] ) );
  DFFRQX2M \Register_reg[8][1]  ( .D(n110), .CK(CLK), .RN(n279), .Q(
        \Register[8][1] ) );
  DFFRQX2M \Register_reg[8][0]  ( .D(n109), .CK(CLK), .RN(n279), .Q(
        \Register[8][0] ) );
  DFFRQX2M \Register_reg[6][7]  ( .D(n100), .CK(CLK), .RN(n278), .Q(
        \Register[6][7] ) );
  DFFRQX2M \Register_reg[6][6]  ( .D(n99), .CK(CLK), .RN(n278), .Q(
        \Register[6][6] ) );
  DFFRQX2M \Register_reg[6][5]  ( .D(n98), .CK(CLK), .RN(n278), .Q(
        \Register[6][5] ) );
  DFFRQX2M \Register_reg[6][4]  ( .D(n97), .CK(CLK), .RN(n278), .Q(
        \Register[6][4] ) );
  DFFRQX2M \Register_reg[6][3]  ( .D(n96), .CK(CLK), .RN(n280), .Q(
        \Register[6][3] ) );
  DFFRQX2M \Register_reg[6][2]  ( .D(n95), .CK(CLK), .RN(n280), .Q(
        \Register[6][2] ) );
  DFFRQX2M \Register_reg[6][1]  ( .D(n94), .CK(CLK), .RN(n280), .Q(
        \Register[6][1] ) );
  DFFRQX2M \Register_reg[6][0]  ( .D(n93), .CK(CLK), .RN(n280), .Q(
        \Register[6][0] ) );
  DFFRQX2M \Register_reg[4][7]  ( .D(n84), .CK(CLK), .RN(n279), .Q(
        \Register[4][7] ) );
  DFFRQX2M \Register_reg[4][6]  ( .D(n83), .CK(CLK), .RN(n279), .Q(
        \Register[4][6] ) );
  DFFRQX2M \Register_reg[4][5]  ( .D(n82), .CK(CLK), .RN(n279), .Q(
        \Register[4][5] ) );
  DFFRQX2M \Register_reg[4][4]  ( .D(n81), .CK(CLK), .RN(n281), .Q(
        \Register[4][4] ) );
  DFFRQX2M \Register_reg[4][3]  ( .D(n80), .CK(CLK), .RN(n281), .Q(
        \Register[4][3] ) );
  DFFRQX2M \Register_reg[4][2]  ( .D(n79), .CK(CLK), .RN(n281), .Q(
        \Register[4][2] ) );
  DFFRQX2M \Register_reg[4][1]  ( .D(n78), .CK(CLK), .RN(n281), .Q(
        \Register[4][1] ) );
  DFFRQX2M \Register_reg[4][0]  ( .D(n77), .CK(CLK), .RN(n281), .Q(
        \Register[4][0] ) );
  DFFRQX2M \RdData_reg[7]  ( .D(n44), .CK(CLK), .RN(n280), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n43), .CK(CLK), .RN(n282), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n42), .CK(CLK), .RN(n282), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n41), .CK(CLK), .RN(n282), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n40), .CK(CLK), .RN(n282), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n39), .CK(CLK), .RN(n282), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n38), .CK(CLK), .RN(n282), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n37), .CK(CLK), .RN(n278), .Q(RdData[0]) );
  DFFSQX2M \Register_reg[3][5]  ( .D(n74), .CK(CLK), .SN(n274), .Q(REG3[5]) );
  DFFRQX2M \Register_reg[2][1]  ( .D(n62), .CK(CLK), .RN(n282), .Q(REG2[1]) );
  DFFRQX2M \Register_reg[3][4]  ( .D(n73), .CK(CLK), .RN(n280), .Q(REG3[4]) );
  DFFRQX2M \Register_reg[3][3]  ( .D(n72), .CK(CLK), .RN(n280), .Q(REG3[3]) );
  DFFRQX2M \Register_reg[3][2]  ( .D(n71), .CK(CLK), .RN(n280), .Q(REG3[2]) );
  DFFRQX2M \Register_reg[3][7]  ( .D(n76), .CK(CLK), .RN(n281), .Q(REG3[7]) );
  DFFRQX2M \Register_reg[3][6]  ( .D(n75), .CK(CLK), .RN(n280), .Q(REG3[6]) );
  DFFRQX2M \Register_reg[3][0]  ( .D(n69), .CK(CLK), .RN(n280), .Q(REG3[0]) );
  DFFRQX2M \Register_reg[3][1]  ( .D(n70), .CK(CLK), .RN(n280), .Q(REG3[1]) );
  DFFRQX2M \Register_reg[2][4]  ( .D(n65), .CK(CLK), .RN(n282), .Q(REG2[4]) );
  DFFRQX2M \Register_reg[2][3]  ( .D(n64), .CK(CLK), .RN(n282), .Q(REG2[3]) );
  DFFSQX2M \Register_reg[2][0]  ( .D(n61), .CK(CLK), .SN(n274), .Q(REG2[0]) );
  DFFRQX2M \Register_reg[2][2]  ( .D(n63), .CK(CLK), .RN(n282), .Q(REG2[2]) );
  DFFSQX2M \Register_reg[2][7]  ( .D(n68), .CK(CLK), .SN(n274), .Q(REG2[7]) );
  DFFRQX2M RdData_Valid_reg ( .D(N48), .CK(CLK), .RN(n282), .Q(RdData_Valid)
         );
  DFFRQX2M \Register_reg[0][1]  ( .D(n46), .CK(CLK), .RN(n283), .Q(REG0[1]) );
  DFFRQX2M \Register_reg[0][0]  ( .D(n45), .CK(CLK), .RN(n282), .Q(REG0[0]) );
  DFFRQX2M \Register_reg[0][2]  ( .D(n47), .CK(CLK), .RN(n282), .Q(REG0[2]) );
  DFFRQX2M \Register_reg[0][3]  ( .D(n48), .CK(CLK), .RN(n274), .Q(REG0[3]) );
  DFFRQX2M \Register_reg[0][4]  ( .D(n49), .CK(CLK), .RN(n283), .Q(REG0[4]) );
  DFFRQX2M \Register_reg[0][5]  ( .D(n50), .CK(CLK), .RN(n281), .Q(REG0[5]) );
  DFFRQX2M \Register_reg[0][7]  ( .D(n52), .CK(CLK), .RN(n281), .Q(REG0[7]) );
  DFFRQX2M \Register_reg[0][6]  ( .D(n51), .CK(CLK), .RN(n281), .Q(REG0[6]) );
  DFFRQX2M \Register_reg[1][7]  ( .D(n60), .CK(CLK), .RN(n282), .Q(REG1[7]) );
  DFFRQX2M \Register_reg[1][6]  ( .D(n59), .CK(CLK), .RN(n281), .Q(REG1[6]) );
  DFFRQX2M \Register_reg[1][1]  ( .D(n54), .CK(CLK), .RN(n281), .Q(REG1[1]) );
  DFFRQX2M \Register_reg[1][4]  ( .D(n57), .CK(CLK), .RN(n281), .Q(REG1[4]) );
  DFFRQX2M \Register_reg[1][5]  ( .D(n58), .CK(CLK), .RN(n282), .Q(REG1[5]) );
  DFFRQX2M \Register_reg[2][5]  ( .D(n66), .CK(CLK), .RN(n280), .Q(REG2[5]) );
  DFFRQX2M \Register_reg[2][6]  ( .D(n67), .CK(CLK), .RN(n280), .Q(REG2[6]) );
  DFFRQX2M \Register_reg[1][2]  ( .D(n55), .CK(CLK), .RN(n281), .Q(REG1[2]) );
  DFFRQX2M \Register_reg[1][3]  ( .D(n56), .CK(CLK), .RN(n281), .Q(REG1[3]) );
  DFFRQX2M \Register_reg[1][0]  ( .D(n53), .CK(CLK), .RN(n281), .Q(REG1[0]) );
  NOR3BX2M U3 ( .AN(n23), .B(N12), .C(N9), .Y(n11) );
  NOR3BX2M U4 ( .AN(n23), .B(N12), .C(n269), .Y(n14) );
  NOR2X2M U5 ( .A(n268), .B(N11), .Y(n16) );
  NOR2X2M U6 ( .A(N11), .B(N10), .Y(n12) );
  INVX2M U7 ( .A(n1), .Y(n270) );
  INVX2M U8 ( .A(N48), .Y(n305) );
  OR2X2M U9 ( .A(n268), .B(n269), .Y(n1) );
  NOR2BX2M U10 ( .AN(WrEn), .B(RdEn), .Y(n23) );
  BUFX2M U11 ( .A(n15), .Y(n294) );
  NAND2X2M U12 ( .A(n16), .B(n11), .Y(n15) );
  BUFX2M U13 ( .A(n18), .Y(n292) );
  NAND2X2M U14 ( .A(n19), .B(n11), .Y(n18) );
  BUFX2M U15 ( .A(n21), .Y(n290) );
  NAND2X2M U16 ( .A(n22), .B(n11), .Y(n21) );
  BUFX2M U17 ( .A(n17), .Y(n293) );
  NAND2X2M U18 ( .A(n16), .B(n14), .Y(n17) );
  BUFX2M U19 ( .A(n20), .Y(n291) );
  NAND2X2M U20 ( .A(n19), .B(n14), .Y(n20) );
  BUFX2M U21 ( .A(n24), .Y(n289) );
  NAND2X2M U22 ( .A(n22), .B(n14), .Y(n24) );
  BUFX2M U23 ( .A(n13), .Y(n295) );
  NAND2X2M U24 ( .A(n14), .B(n12), .Y(n13) );
  BUFX2M U25 ( .A(n2), .Y(n296) );
  NAND2X2M U26 ( .A(n11), .B(n12), .Y(n2) );
  INVX2M U27 ( .A(n4), .Y(n273) );
  INVX2M U28 ( .A(n5), .Y(n271) );
  INVX2M U29 ( .A(n3), .Y(n272) );
  NOR2BX2M U30 ( .AN(RdEn), .B(WrEn), .Y(N48) );
  NAND2X2M U31 ( .A(n27), .B(n19), .Y(n33) );
  NAND2X2M U32 ( .A(n29), .B(n19), .Y(n34) );
  NAND2X2M U33 ( .A(n27), .B(n22), .Y(n35) );
  NAND2X2M U34 ( .A(n29), .B(n22), .Y(n36) );
  NAND2X2M U35 ( .A(n27), .B(n12), .Y(n26) );
  NAND2X2M U36 ( .A(n29), .B(n12), .Y(n28) );
  NAND2X2M U37 ( .A(n27), .B(n16), .Y(n30) );
  NAND2X2M U38 ( .A(n29), .B(n16), .Y(n31) );
  BUFX2M U39 ( .A(n288), .Y(n274) );
  BUFX2M U40 ( .A(n285), .Y(n281) );
  BUFX2M U41 ( .A(n285), .Y(n280) );
  BUFX2M U42 ( .A(n286), .Y(n279) );
  BUFX2M U43 ( .A(n287), .Y(n277) );
  BUFX2M U44 ( .A(n287), .Y(n276) );
  BUFX2M U45 ( .A(n288), .Y(n275) );
  BUFX2M U46 ( .A(n286), .Y(n278) );
  BUFX2M U47 ( .A(n284), .Y(n282) );
  BUFX2M U48 ( .A(n284), .Y(n283) );
  OR2X2M U49 ( .A(n269), .B(N10), .Y(n3) );
  OR2X2M U50 ( .A(N9), .B(N10), .Y(n4) );
  OR2X2M U51 ( .A(n268), .B(N9), .Y(n5) );
  INVX2M U52 ( .A(N9), .Y(n269) );
  INVX2M U53 ( .A(N10), .Y(n268) );
  AND3X2M U54 ( .A(N9), .B(n23), .C(N12), .Y(n29) );
  AND3X2M U55 ( .A(n23), .B(n269), .C(N12), .Y(n27) );
  INVX2M U56 ( .A(WrData[0]), .Y(n297) );
  INVX2M U57 ( .A(WrData[1]), .Y(n298) );
  INVX2M U58 ( .A(WrData[2]), .Y(n299) );
  INVX2M U59 ( .A(WrData[3]), .Y(n300) );
  INVX2M U60 ( .A(WrData[4]), .Y(n301) );
  INVX2M U61 ( .A(WrData[5]), .Y(n302) );
  INVX2M U62 ( .A(WrData[6]), .Y(n303) );
  INVX2M U63 ( .A(WrData[7]), .Y(n304) );
  AND2X2M U64 ( .A(N11), .B(n268), .Y(n19) );
  AND2X2M U65 ( .A(N11), .B(N10), .Y(n22) );
  INVX2M U66 ( .A(N11), .Y(n267) );
  INVX2M U67 ( .A(N12), .Y(n266) );
  BUFX2M U68 ( .A(RST), .Y(n285) );
  BUFX2M U69 ( .A(RST), .Y(n287) );
  BUFX2M U70 ( .A(RST), .Y(n286) );
  BUFX2M U71 ( .A(RST), .Y(n288) );
  BUFX2M U72 ( .A(RST), .Y(n284) );
  AO22X1M U73 ( .A0(N55), .A1(N48), .B0(RdData[1]), .B1(n305), .Y(n38) );
  AO22X1M U74 ( .A0(N53), .A1(N48), .B0(RdData[3]), .B1(n305), .Y(n40) );
  AO22X1M U75 ( .A0(N52), .A1(N48), .B0(RdData[4]), .B1(n305), .Y(n41) );
  AO22X1M U76 ( .A0(N51), .A1(N48), .B0(RdData[5]), .B1(n305), .Y(n42) );
  AO22X1M U77 ( .A0(N50), .A1(N48), .B0(RdData[6]), .B1(n305), .Y(n43) );
  AO22X1M U78 ( .A0(N49), .A1(N48), .B0(RdData[7]), .B1(n305), .Y(n44) );
  OAI2BB2X1M U79 ( .B0(n297), .B1(n295), .A0N(REG1[0]), .A1N(n295), .Y(n53) );
  OAI2BB2X1M U80 ( .B0(n298), .B1(n295), .A0N(REG1[1]), .A1N(n295), .Y(n54) );
  OAI2BB2X1M U81 ( .B0(n299), .B1(n295), .A0N(REG1[2]), .A1N(n295), .Y(n55) );
  OAI2BB2X1M U82 ( .B0(n300), .B1(n295), .A0N(REG1[3]), .A1N(n295), .Y(n56) );
  OAI2BB2X1M U83 ( .B0(n301), .B1(n295), .A0N(REG1[4]), .A1N(n295), .Y(n57) );
  OAI2BB2X1M U84 ( .B0(n302), .B1(n295), .A0N(REG1[5]), .A1N(n295), .Y(n58) );
  OAI2BB2X1M U85 ( .B0(n303), .B1(n295), .A0N(REG1[6]), .A1N(n295), .Y(n59) );
  OAI2BB2X1M U86 ( .B0(n304), .B1(n295), .A0N(REG1[7]), .A1N(n295), .Y(n60) );
  OAI2BB2X1M U87 ( .B0(n298), .B1(n294), .A0N(REG2[1]), .A1N(n294), .Y(n62) );
  OAI2BB2X1M U88 ( .B0(n299), .B1(n294), .A0N(REG2[2]), .A1N(n294), .Y(n63) );
  OAI2BB2X1M U89 ( .B0(n300), .B1(n294), .A0N(REG2[3]), .A1N(n294), .Y(n64) );
  OAI2BB2X1M U90 ( .B0(n301), .B1(n294), .A0N(REG2[4]), .A1N(n294), .Y(n65) );
  OAI2BB2X1M U91 ( .B0(n302), .B1(n294), .A0N(REG2[5]), .A1N(n294), .Y(n66) );
  OAI2BB2X1M U92 ( .B0(n303), .B1(n294), .A0N(REG2[6]), .A1N(n294), .Y(n67) );
  OAI2BB2X1M U93 ( .B0(n297), .B1(n293), .A0N(REG3[0]), .A1N(n293), .Y(n69) );
  OAI2BB2X1M U94 ( .B0(n298), .B1(n293), .A0N(REG3[1]), .A1N(n293), .Y(n70) );
  OAI2BB2X1M U95 ( .B0(n299), .B1(n293), .A0N(REG3[2]), .A1N(n293), .Y(n71) );
  OAI2BB2X1M U96 ( .B0(n300), .B1(n293), .A0N(REG3[3]), .A1N(n293), .Y(n72) );
  OAI2BB2X1M U97 ( .B0(n301), .B1(n293), .A0N(REG3[4]), .A1N(n293), .Y(n73) );
  OAI2BB2X1M U98 ( .B0(n303), .B1(n293), .A0N(REG3[6]), .A1N(n293), .Y(n75) );
  OAI2BB2X1M U99 ( .B0(n304), .B1(n293), .A0N(REG3[7]), .A1N(n293), .Y(n76) );
  OAI2BB2X1M U100 ( .B0(n297), .B1(n292), .A0N(\Register[4][0] ), .A1N(n292), 
        .Y(n77) );
  OAI2BB2X1M U101 ( .B0(n298), .B1(n292), .A0N(\Register[4][1] ), .A1N(n292), 
        .Y(n78) );
  OAI2BB2X1M U102 ( .B0(n299), .B1(n292), .A0N(\Register[4][2] ), .A1N(n292), 
        .Y(n79) );
  OAI2BB2X1M U103 ( .B0(n300), .B1(n292), .A0N(\Register[4][3] ), .A1N(n292), 
        .Y(n80) );
  OAI2BB2X1M U104 ( .B0(n301), .B1(n292), .A0N(\Register[4][4] ), .A1N(n292), 
        .Y(n81) );
  OAI2BB2X1M U105 ( .B0(n302), .B1(n292), .A0N(\Register[4][5] ), .A1N(n292), 
        .Y(n82) );
  OAI2BB2X1M U106 ( .B0(n303), .B1(n292), .A0N(\Register[4][6] ), .A1N(n292), 
        .Y(n83) );
  OAI2BB2X1M U107 ( .B0(n304), .B1(n292), .A0N(\Register[4][7] ), .A1N(n292), 
        .Y(n84) );
  OAI2BB2X1M U108 ( .B0(n297), .B1(n291), .A0N(\Register[5][0] ), .A1N(n291), 
        .Y(n85) );
  OAI2BB2X1M U109 ( .B0(n298), .B1(n291), .A0N(\Register[5][1] ), .A1N(n291), 
        .Y(n86) );
  OAI2BB2X1M U110 ( .B0(n299), .B1(n291), .A0N(\Register[5][2] ), .A1N(n291), 
        .Y(n87) );
  OAI2BB2X1M U111 ( .B0(n300), .B1(n291), .A0N(\Register[5][3] ), .A1N(n291), 
        .Y(n88) );
  OAI2BB2X1M U112 ( .B0(n301), .B1(n291), .A0N(\Register[5][4] ), .A1N(n291), 
        .Y(n89) );
  OAI2BB2X1M U113 ( .B0(n302), .B1(n291), .A0N(\Register[5][5] ), .A1N(n291), 
        .Y(n90) );
  OAI2BB2X1M U114 ( .B0(n303), .B1(n291), .A0N(\Register[5][6] ), .A1N(n291), 
        .Y(n91) );
  OAI2BB2X1M U115 ( .B0(n304), .B1(n291), .A0N(\Register[5][7] ), .A1N(n291), 
        .Y(n92) );
  OAI2BB2X1M U116 ( .B0(n297), .B1(n290), .A0N(\Register[6][0] ), .A1N(n290), 
        .Y(n93) );
  OAI2BB2X1M U117 ( .B0(n298), .B1(n290), .A0N(\Register[6][1] ), .A1N(n290), 
        .Y(n94) );
  OAI2BB2X1M U118 ( .B0(n299), .B1(n290), .A0N(\Register[6][2] ), .A1N(n290), 
        .Y(n95) );
  OAI2BB2X1M U119 ( .B0(n300), .B1(n290), .A0N(\Register[6][3] ), .A1N(n290), 
        .Y(n96) );
  OAI2BB2X1M U120 ( .B0(n301), .B1(n290), .A0N(\Register[6][4] ), .A1N(n290), 
        .Y(n97) );
  OAI2BB2X1M U121 ( .B0(n302), .B1(n290), .A0N(\Register[6][5] ), .A1N(n290), 
        .Y(n98) );
  OAI2BB2X1M U122 ( .B0(n303), .B1(n290), .A0N(\Register[6][6] ), .A1N(n290), 
        .Y(n99) );
  OAI2BB2X1M U123 ( .B0(n304), .B1(n290), .A0N(\Register[6][7] ), .A1N(n290), 
        .Y(n100) );
  OAI2BB2X1M U124 ( .B0(n297), .B1(n289), .A0N(\Register[7][0] ), .A1N(n289), 
        .Y(n101) );
  OAI2BB2X1M U125 ( .B0(n298), .B1(n289), .A0N(\Register[7][1] ), .A1N(n289), 
        .Y(n102) );
  OAI2BB2X1M U126 ( .B0(n299), .B1(n289), .A0N(\Register[7][2] ), .A1N(n289), 
        .Y(n103) );
  OAI2BB2X1M U127 ( .B0(n300), .B1(n289), .A0N(\Register[7][3] ), .A1N(n289), 
        .Y(n104) );
  OAI2BB2X1M U128 ( .B0(n301), .B1(n289), .A0N(\Register[7][4] ), .A1N(n289), 
        .Y(n105) );
  OAI2BB2X1M U129 ( .B0(n302), .B1(n289), .A0N(\Register[7][5] ), .A1N(n289), 
        .Y(n106) );
  OAI2BB2X1M U130 ( .B0(n303), .B1(n289), .A0N(\Register[7][6] ), .A1N(n289), 
        .Y(n107) );
  OAI2BB2X1M U131 ( .B0(n304), .B1(n289), .A0N(\Register[7][7] ), .A1N(n289), 
        .Y(n108) );
  OAI2BB2X1M U132 ( .B0(n296), .B1(n297), .A0N(REG0[0]), .A1N(n296), .Y(n45)
         );
  OAI2BB2X1M U133 ( .B0(n296), .B1(n298), .A0N(REG0[1]), .A1N(n296), .Y(n46)
         );
  OAI2BB2X1M U134 ( .B0(n296), .B1(n299), .A0N(REG0[2]), .A1N(n296), .Y(n47)
         );
  OAI2BB2X1M U135 ( .B0(n296), .B1(n300), .A0N(REG0[3]), .A1N(n296), .Y(n48)
         );
  OAI2BB2X1M U136 ( .B0(n296), .B1(n301), .A0N(REG0[4]), .A1N(n296), .Y(n49)
         );
  OAI2BB2X1M U137 ( .B0(n296), .B1(n302), .A0N(REG0[5]), .A1N(n296), .Y(n50)
         );
  OAI2BB2X1M U138 ( .B0(n296), .B1(n303), .A0N(REG0[6]), .A1N(n296), .Y(n51)
         );
  OAI2BB2X1M U139 ( .B0(n296), .B1(n304), .A0N(REG0[7]), .A1N(n296), .Y(n52)
         );
  OAI2BB2X1M U140 ( .B0(n297), .B1(n294), .A0N(REG2[0]), .A1N(n294), .Y(n61)
         );
  OAI2BB2X1M U141 ( .B0(n304), .B1(n294), .A0N(REG2[7]), .A1N(n294), .Y(n68)
         );
  OAI2BB2X1M U142 ( .B0(n302), .B1(n293), .A0N(REG3[5]), .A1N(n293), .Y(n74)
         );
  AO22X1M U143 ( .A0(N56), .A1(N48), .B0(RdData[0]), .B1(n305), .Y(n37) );
  AO22X1M U144 ( .A0(N54), .A1(N48), .B0(RdData[2]), .B1(n305), .Y(n39) );
  OAI2BB2X1M U145 ( .B0(n297), .B1(n26), .A0N(\Register[8][0] ), .A1N(n26), 
        .Y(n109) );
  OAI2BB2X1M U146 ( .B0(n298), .B1(n26), .A0N(\Register[8][1] ), .A1N(n26), 
        .Y(n110) );
  OAI2BB2X1M U147 ( .B0(n299), .B1(n26), .A0N(\Register[8][2] ), .A1N(n26), 
        .Y(n111) );
  OAI2BB2X1M U148 ( .B0(n300), .B1(n26), .A0N(\Register[8][3] ), .A1N(n26), 
        .Y(n112) );
  OAI2BB2X1M U149 ( .B0(n301), .B1(n26), .A0N(\Register[8][4] ), .A1N(n26), 
        .Y(n113) );
  OAI2BB2X1M U150 ( .B0(n302), .B1(n26), .A0N(\Register[8][5] ), .A1N(n26), 
        .Y(n114) );
  OAI2BB2X1M U151 ( .B0(n303), .B1(n26), .A0N(\Register[8][6] ), .A1N(n26), 
        .Y(n115) );
  OAI2BB2X1M U152 ( .B0(n304), .B1(n26), .A0N(\Register[8][7] ), .A1N(n26), 
        .Y(n116) );
  OAI2BB2X1M U153 ( .B0(n297), .B1(n28), .A0N(\Register[9][0] ), .A1N(n28), 
        .Y(n117) );
  OAI2BB2X1M U154 ( .B0(n298), .B1(n28), .A0N(\Register[9][1] ), .A1N(n28), 
        .Y(n118) );
  OAI2BB2X1M U155 ( .B0(n299), .B1(n28), .A0N(\Register[9][2] ), .A1N(n28), 
        .Y(n119) );
  OAI2BB2X1M U156 ( .B0(n300), .B1(n28), .A0N(\Register[9][3] ), .A1N(n28), 
        .Y(n120) );
  OAI2BB2X1M U157 ( .B0(n301), .B1(n28), .A0N(\Register[9][4] ), .A1N(n28), 
        .Y(n121) );
  OAI2BB2X1M U158 ( .B0(n302), .B1(n28), .A0N(\Register[9][5] ), .A1N(n28), 
        .Y(n122) );
  OAI2BB2X1M U159 ( .B0(n303), .B1(n28), .A0N(\Register[9][6] ), .A1N(n28), 
        .Y(n123) );
  OAI2BB2X1M U160 ( .B0(n304), .B1(n28), .A0N(\Register[9][7] ), .A1N(n28), 
        .Y(n124) );
  OAI2BB2X1M U161 ( .B0(n297), .B1(n30), .A0N(\Register[10][0] ), .A1N(n30), 
        .Y(n125) );
  OAI2BB2X1M U162 ( .B0(n298), .B1(n30), .A0N(\Register[10][1] ), .A1N(n30), 
        .Y(n126) );
  OAI2BB2X1M U163 ( .B0(n299), .B1(n30), .A0N(\Register[10][2] ), .A1N(n30), 
        .Y(n127) );
  OAI2BB2X1M U164 ( .B0(n300), .B1(n30), .A0N(\Register[10][3] ), .A1N(n30), 
        .Y(n128) );
  OAI2BB2X1M U165 ( .B0(n301), .B1(n30), .A0N(\Register[10][4] ), .A1N(n30), 
        .Y(n129) );
  OAI2BB2X1M U166 ( .B0(n302), .B1(n30), .A0N(\Register[10][5] ), .A1N(n30), 
        .Y(n130) );
  OAI2BB2X1M U167 ( .B0(n303), .B1(n30), .A0N(\Register[10][6] ), .A1N(n30), 
        .Y(n131) );
  OAI2BB2X1M U168 ( .B0(n304), .B1(n30), .A0N(\Register[10][7] ), .A1N(n30), 
        .Y(n132) );
  OAI2BB2X1M U169 ( .B0(n297), .B1(n31), .A0N(\Register[11][0] ), .A1N(n31), 
        .Y(n133) );
  OAI2BB2X1M U170 ( .B0(n298), .B1(n31), .A0N(\Register[11][1] ), .A1N(n31), 
        .Y(n134) );
  OAI2BB2X1M U171 ( .B0(n299), .B1(n31), .A0N(\Register[11][2] ), .A1N(n31), 
        .Y(n135) );
  OAI2BB2X1M U172 ( .B0(n300), .B1(n31), .A0N(\Register[11][3] ), .A1N(n31), 
        .Y(n136) );
  OAI2BB2X1M U173 ( .B0(n301), .B1(n31), .A0N(\Register[11][4] ), .A1N(n31), 
        .Y(n137) );
  OAI2BB2X1M U174 ( .B0(n302), .B1(n31), .A0N(\Register[11][5] ), .A1N(n31), 
        .Y(n138) );
  OAI2BB2X1M U175 ( .B0(n303), .B1(n31), .A0N(\Register[11][6] ), .A1N(n31), 
        .Y(n139) );
  OAI2BB2X1M U176 ( .B0(n304), .B1(n31), .A0N(\Register[11][7] ), .A1N(n31), 
        .Y(n140) );
  OAI2BB2X1M U177 ( .B0(n297), .B1(n34), .A0N(\Register[13][0] ), .A1N(n34), 
        .Y(n149) );
  OAI2BB2X1M U178 ( .B0(n298), .B1(n34), .A0N(\Register[13][1] ), .A1N(n34), 
        .Y(n150) );
  OAI2BB2X1M U179 ( .B0(n299), .B1(n34), .A0N(\Register[13][2] ), .A1N(n34), 
        .Y(n151) );
  OAI2BB2X1M U180 ( .B0(n300), .B1(n34), .A0N(\Register[13][3] ), .A1N(n34), 
        .Y(n152) );
  OAI2BB2X1M U181 ( .B0(n301), .B1(n34), .A0N(\Register[13][4] ), .A1N(n34), 
        .Y(n153) );
  OAI2BB2X1M U182 ( .B0(n302), .B1(n34), .A0N(\Register[13][5] ), .A1N(n34), 
        .Y(n154) );
  OAI2BB2X1M U183 ( .B0(n303), .B1(n34), .A0N(\Register[13][6] ), .A1N(n34), 
        .Y(n155) );
  OAI2BB2X1M U184 ( .B0(n304), .B1(n34), .A0N(\Register[13][7] ), .A1N(n34), 
        .Y(n156) );
  OAI2BB2X1M U185 ( .B0(n297), .B1(n36), .A0N(\Register[15][0] ), .A1N(n36), 
        .Y(n165) );
  OAI2BB2X1M U186 ( .B0(n298), .B1(n36), .A0N(\Register[15][1] ), .A1N(n36), 
        .Y(n166) );
  OAI2BB2X1M U187 ( .B0(n299), .B1(n36), .A0N(\Register[15][2] ), .A1N(n36), 
        .Y(n167) );
  OAI2BB2X1M U188 ( .B0(n300), .B1(n36), .A0N(\Register[15][3] ), .A1N(n36), 
        .Y(n168) );
  OAI2BB2X1M U189 ( .B0(n301), .B1(n36), .A0N(\Register[15][4] ), .A1N(n36), 
        .Y(n169) );
  OAI2BB2X1M U190 ( .B0(n302), .B1(n36), .A0N(\Register[15][5] ), .A1N(n36), 
        .Y(n170) );
  OAI2BB2X1M U191 ( .B0(n303), .B1(n36), .A0N(\Register[15][6] ), .A1N(n36), 
        .Y(n171) );
  OAI2BB2X1M U192 ( .B0(n304), .B1(n36), .A0N(\Register[15][7] ), .A1N(n36), 
        .Y(n172) );
  OAI2BB2X1M U193 ( .B0(n297), .B1(n33), .A0N(\Register[12][0] ), .A1N(n33), 
        .Y(n141) );
  OAI2BB2X1M U194 ( .B0(n298), .B1(n33), .A0N(\Register[12][1] ), .A1N(n33), 
        .Y(n142) );
  OAI2BB2X1M U195 ( .B0(n299), .B1(n33), .A0N(\Register[12][2] ), .A1N(n33), 
        .Y(n143) );
  OAI2BB2X1M U196 ( .B0(n300), .B1(n33), .A0N(\Register[12][3] ), .A1N(n33), 
        .Y(n144) );
  OAI2BB2X1M U197 ( .B0(n301), .B1(n33), .A0N(\Register[12][4] ), .A1N(n33), 
        .Y(n145) );
  OAI2BB2X1M U198 ( .B0(n302), .B1(n33), .A0N(\Register[12][5] ), .A1N(n33), 
        .Y(n146) );
  OAI2BB2X1M U199 ( .B0(n303), .B1(n33), .A0N(\Register[12][6] ), .A1N(n33), 
        .Y(n147) );
  OAI2BB2X1M U200 ( .B0(n304), .B1(n33), .A0N(\Register[12][7] ), .A1N(n33), 
        .Y(n148) );
  OAI2BB2X1M U201 ( .B0(n297), .B1(n35), .A0N(\Register[14][0] ), .A1N(n35), 
        .Y(n157) );
  OAI2BB2X1M U202 ( .B0(n298), .B1(n35), .A0N(\Register[14][1] ), .A1N(n35), 
        .Y(n158) );
  OAI2BB2X1M U203 ( .B0(n299), .B1(n35), .A0N(\Register[14][2] ), .A1N(n35), 
        .Y(n159) );
  OAI2BB2X1M U204 ( .B0(n300), .B1(n35), .A0N(\Register[14][3] ), .A1N(n35), 
        .Y(n160) );
  OAI2BB2X1M U205 ( .B0(n301), .B1(n35), .A0N(\Register[14][4] ), .A1N(n35), 
        .Y(n161) );
  OAI2BB2X1M U206 ( .B0(n302), .B1(n35), .A0N(\Register[14][5] ), .A1N(n35), 
        .Y(n162) );
  OAI2BB2X1M U207 ( .B0(n303), .B1(n35), .A0N(\Register[14][6] ), .A1N(n35), 
        .Y(n163) );
  OAI2BB2X1M U208 ( .B0(n304), .B1(n35), .A0N(\Register[14][7] ), .A1N(n35), 
        .Y(n164) );
  AOI22X1M U209 ( .A0(\Register[10][0] ), .A1(n271), .B0(\Register[11][0] ), 
        .B1(n270), .Y(n7) );
  AOI22X1M U210 ( .A0(\Register[8][0] ), .A1(n273), .B0(\Register[9][0] ), 
        .B1(n272), .Y(n6) );
  CLKNAND2X2M U211 ( .A(N12), .B(n267), .Y(n250) );
  AOI21X1M U212 ( .A0(n7), .A1(n6), .B0(n250), .Y(n177) );
  AOI22X1M U213 ( .A0(\Register[14][0] ), .A1(n271), .B0(\Register[15][0] ), 
        .B1(n270), .Y(n9) );
  AOI22X1M U214 ( .A0(\Register[12][0] ), .A1(n273), .B0(\Register[13][0] ), 
        .B1(n272), .Y(n8) );
  CLKNAND2X2M U215 ( .A(N12), .B(N11), .Y(n253) );
  AOI21X1M U216 ( .A0(n9), .A1(n8), .B0(n253), .Y(n176) );
  AOI22X1M U217 ( .A0(REG2[0]), .A1(n271), .B0(REG3[0]), .B1(n270), .Y(n25) );
  AOI22X1M U218 ( .A0(REG0[0]), .A1(n273), .B0(REG1[0]), .B1(n272), .Y(n10) );
  CLKNAND2X2M U219 ( .A(n267), .B(n266), .Y(n256) );
  AOI21X1M U220 ( .A0(n25), .A1(n10), .B0(n256), .Y(n175) );
  AOI22X1M U221 ( .A0(\Register[6][0] ), .A1(n271), .B0(\Register[7][0] ), 
        .B1(n270), .Y(n173) );
  AOI22X1M U222 ( .A0(\Register[4][0] ), .A1(n273), .B0(\Register[5][0] ), 
        .B1(n272), .Y(n32) );
  CLKNAND2X2M U223 ( .A(N11), .B(n266), .Y(n259) );
  AOI21X1M U224 ( .A0(n173), .A1(n32), .B0(n259), .Y(n174) );
  OR4X1M U225 ( .A(n177), .B(n176), .C(n175), .D(n174), .Y(N56) );
  AOI22X1M U226 ( .A0(\Register[10][1] ), .A1(n271), .B0(\Register[11][1] ), 
        .B1(n270), .Y(n179) );
  AOI22X1M U227 ( .A0(\Register[8][1] ), .A1(n273), .B0(\Register[9][1] ), 
        .B1(n272), .Y(n178) );
  AOI21X1M U228 ( .A0(n179), .A1(n178), .B0(n250), .Y(n189) );
  AOI22X1M U229 ( .A0(\Register[14][1] ), .A1(n271), .B0(\Register[15][1] ), 
        .B1(n270), .Y(n181) );
  AOI22X1M U230 ( .A0(\Register[12][1] ), .A1(n273), .B0(\Register[13][1] ), 
        .B1(n272), .Y(n180) );
  AOI21X1M U231 ( .A0(n181), .A1(n180), .B0(n253), .Y(n188) );
  AOI22X1M U232 ( .A0(REG2[1]), .A1(n271), .B0(REG3[1]), .B1(n270), .Y(n183)
         );
  AOI22X1M U233 ( .A0(REG0[1]), .A1(n273), .B0(REG1[1]), .B1(n272), .Y(n182)
         );
  AOI21X1M U234 ( .A0(n183), .A1(n182), .B0(n256), .Y(n187) );
  AOI22X1M U235 ( .A0(\Register[6][1] ), .A1(n271), .B0(\Register[7][1] ), 
        .B1(n270), .Y(n185) );
  AOI22X1M U236 ( .A0(\Register[4][1] ), .A1(n273), .B0(\Register[5][1] ), 
        .B1(n272), .Y(n184) );
  AOI21X1M U237 ( .A0(n185), .A1(n184), .B0(n259), .Y(n186) );
  OR4X1M U238 ( .A(n189), .B(n188), .C(n187), .D(n186), .Y(N55) );
  AOI22X1M U239 ( .A0(\Register[10][2] ), .A1(n271), .B0(\Register[11][2] ), 
        .B1(n270), .Y(n191) );
  AOI22X1M U240 ( .A0(\Register[8][2] ), .A1(n273), .B0(\Register[9][2] ), 
        .B1(n272), .Y(n190) );
  AOI21X1M U241 ( .A0(n191), .A1(n190), .B0(n250), .Y(n201) );
  AOI22X1M U242 ( .A0(\Register[14][2] ), .A1(n271), .B0(\Register[15][2] ), 
        .B1(n270), .Y(n193) );
  AOI22X1M U243 ( .A0(\Register[12][2] ), .A1(n273), .B0(\Register[13][2] ), 
        .B1(n272), .Y(n192) );
  AOI21X1M U244 ( .A0(n193), .A1(n192), .B0(n253), .Y(n200) );
  AOI22X1M U245 ( .A0(REG2[2]), .A1(n271), .B0(REG3[2]), .B1(n270), .Y(n195)
         );
  AOI22X1M U246 ( .A0(REG0[2]), .A1(n273), .B0(REG1[2]), .B1(n272), .Y(n194)
         );
  AOI21X1M U247 ( .A0(n195), .A1(n194), .B0(n256), .Y(n199) );
  AOI22X1M U248 ( .A0(\Register[6][2] ), .A1(n271), .B0(\Register[7][2] ), 
        .B1(n270), .Y(n197) );
  AOI22X1M U249 ( .A0(\Register[4][2] ), .A1(n273), .B0(\Register[5][2] ), 
        .B1(n272), .Y(n196) );
  AOI21X1M U250 ( .A0(n197), .A1(n196), .B0(n259), .Y(n198) );
  OR4X1M U251 ( .A(n201), .B(n200), .C(n199), .D(n198), .Y(N54) );
  AOI22X1M U252 ( .A0(\Register[10][3] ), .A1(n271), .B0(\Register[11][3] ), 
        .B1(n270), .Y(n203) );
  AOI22X1M U253 ( .A0(\Register[8][3] ), .A1(n273), .B0(\Register[9][3] ), 
        .B1(n272), .Y(n202) );
  AOI21X1M U254 ( .A0(n203), .A1(n202), .B0(n250), .Y(n213) );
  AOI22X1M U255 ( .A0(\Register[14][3] ), .A1(n271), .B0(\Register[15][3] ), 
        .B1(n270), .Y(n205) );
  AOI22X1M U256 ( .A0(\Register[12][3] ), .A1(n273), .B0(\Register[13][3] ), 
        .B1(n272), .Y(n204) );
  AOI21X1M U257 ( .A0(n205), .A1(n204), .B0(n253), .Y(n212) );
  AOI22X1M U258 ( .A0(REG2[3]), .A1(n271), .B0(REG3[3]), .B1(n270), .Y(n207)
         );
  AOI22X1M U259 ( .A0(REG0[3]), .A1(n273), .B0(REG1[3]), .B1(n272), .Y(n206)
         );
  AOI21X1M U260 ( .A0(n207), .A1(n206), .B0(n256), .Y(n211) );
  AOI22X1M U261 ( .A0(\Register[6][3] ), .A1(n271), .B0(\Register[7][3] ), 
        .B1(n270), .Y(n209) );
  AOI22X1M U262 ( .A0(\Register[4][3] ), .A1(n273), .B0(\Register[5][3] ), 
        .B1(n272), .Y(n208) );
  AOI21X1M U263 ( .A0(n209), .A1(n208), .B0(n259), .Y(n210) );
  OR4X1M U264 ( .A(n213), .B(n212), .C(n211), .D(n210), .Y(N53) );
  AOI22X1M U265 ( .A0(\Register[10][4] ), .A1(n271), .B0(\Register[11][4] ), 
        .B1(n270), .Y(n215) );
  AOI22X1M U266 ( .A0(\Register[8][4] ), .A1(n273), .B0(\Register[9][4] ), 
        .B1(n272), .Y(n214) );
  AOI21X1M U267 ( .A0(n215), .A1(n214), .B0(n250), .Y(n225) );
  AOI22X1M U268 ( .A0(\Register[14][4] ), .A1(n271), .B0(\Register[15][4] ), 
        .B1(n270), .Y(n217) );
  AOI22X1M U269 ( .A0(\Register[12][4] ), .A1(n273), .B0(\Register[13][4] ), 
        .B1(n272), .Y(n216) );
  AOI21X1M U270 ( .A0(n217), .A1(n216), .B0(n253), .Y(n224) );
  AOI22X1M U271 ( .A0(REG2[4]), .A1(n271), .B0(REG3[4]), .B1(n270), .Y(n219)
         );
  AOI22X1M U272 ( .A0(REG0[4]), .A1(n273), .B0(REG1[4]), .B1(n272), .Y(n218)
         );
  AOI21X1M U273 ( .A0(n219), .A1(n218), .B0(n256), .Y(n223) );
  AOI22X1M U274 ( .A0(\Register[6][4] ), .A1(n271), .B0(\Register[7][4] ), 
        .B1(n270), .Y(n221) );
  AOI22X1M U275 ( .A0(\Register[4][4] ), .A1(n273), .B0(\Register[5][4] ), 
        .B1(n272), .Y(n220) );
  AOI21X1M U276 ( .A0(n221), .A1(n220), .B0(n259), .Y(n222) );
  OR4X1M U277 ( .A(n225), .B(n224), .C(n223), .D(n222), .Y(N52) );
  AOI22X1M U278 ( .A0(\Register[10][5] ), .A1(n271), .B0(\Register[11][5] ), 
        .B1(n270), .Y(n227) );
  AOI22X1M U279 ( .A0(\Register[8][5] ), .A1(n273), .B0(\Register[9][5] ), 
        .B1(n272), .Y(n226) );
  AOI21X1M U280 ( .A0(n227), .A1(n226), .B0(n250), .Y(n237) );
  AOI22X1M U281 ( .A0(\Register[14][5] ), .A1(n271), .B0(\Register[15][5] ), 
        .B1(n270), .Y(n229) );
  AOI22X1M U282 ( .A0(\Register[12][5] ), .A1(n273), .B0(\Register[13][5] ), 
        .B1(n272), .Y(n228) );
  AOI21X1M U283 ( .A0(n229), .A1(n228), .B0(n253), .Y(n236) );
  AOI22X1M U284 ( .A0(REG2[5]), .A1(n271), .B0(REG3[5]), .B1(n270), .Y(n231)
         );
  AOI22X1M U285 ( .A0(REG0[5]), .A1(n273), .B0(REG1[5]), .B1(n272), .Y(n230)
         );
  AOI21X1M U286 ( .A0(n231), .A1(n230), .B0(n256), .Y(n235) );
  AOI22X1M U287 ( .A0(\Register[6][5] ), .A1(n271), .B0(\Register[7][5] ), 
        .B1(n270), .Y(n233) );
  AOI22X1M U288 ( .A0(\Register[4][5] ), .A1(n273), .B0(\Register[5][5] ), 
        .B1(n272), .Y(n232) );
  AOI21X1M U289 ( .A0(n233), .A1(n232), .B0(n259), .Y(n234) );
  OR4X1M U290 ( .A(n237), .B(n236), .C(n235), .D(n234), .Y(N51) );
  AOI22X1M U291 ( .A0(\Register[10][6] ), .A1(n271), .B0(\Register[11][6] ), 
        .B1(n270), .Y(n239) );
  AOI22X1M U292 ( .A0(\Register[8][6] ), .A1(n273), .B0(\Register[9][6] ), 
        .B1(n272), .Y(n238) );
  AOI21X1M U293 ( .A0(n239), .A1(n238), .B0(n250), .Y(n249) );
  AOI22X1M U294 ( .A0(\Register[14][6] ), .A1(n271), .B0(\Register[15][6] ), 
        .B1(n270), .Y(n241) );
  AOI22X1M U295 ( .A0(\Register[12][6] ), .A1(n273), .B0(\Register[13][6] ), 
        .B1(n272), .Y(n240) );
  AOI21X1M U296 ( .A0(n241), .A1(n240), .B0(n253), .Y(n248) );
  AOI22X1M U297 ( .A0(REG2[6]), .A1(n271), .B0(REG3[6]), .B1(n270), .Y(n243)
         );
  AOI22X1M U298 ( .A0(REG0[6]), .A1(n273), .B0(REG1[6]), .B1(n272), .Y(n242)
         );
  AOI21X1M U299 ( .A0(n243), .A1(n242), .B0(n256), .Y(n247) );
  AOI22X1M U300 ( .A0(\Register[6][6] ), .A1(n271), .B0(\Register[7][6] ), 
        .B1(n270), .Y(n245) );
  AOI22X1M U301 ( .A0(\Register[4][6] ), .A1(n273), .B0(\Register[5][6] ), 
        .B1(n272), .Y(n244) );
  AOI21X1M U302 ( .A0(n245), .A1(n244), .B0(n259), .Y(n246) );
  OR4X1M U303 ( .A(n249), .B(n248), .C(n247), .D(n246), .Y(N50) );
  AOI22X1M U304 ( .A0(\Register[10][7] ), .A1(n271), .B0(\Register[11][7] ), 
        .B1(n270), .Y(n252) );
  AOI22X1M U305 ( .A0(\Register[8][7] ), .A1(n273), .B0(\Register[9][7] ), 
        .B1(n272), .Y(n251) );
  AOI21X1M U306 ( .A0(n252), .A1(n251), .B0(n250), .Y(n265) );
  AOI22X1M U307 ( .A0(\Register[14][7] ), .A1(n271), .B0(\Register[15][7] ), 
        .B1(n270), .Y(n255) );
  AOI22X1M U308 ( .A0(\Register[12][7] ), .A1(n273), .B0(\Register[13][7] ), 
        .B1(n272), .Y(n254) );
  AOI21X1M U309 ( .A0(n255), .A1(n254), .B0(n253), .Y(n264) );
  AOI22X1M U310 ( .A0(REG2[7]), .A1(n271), .B0(REG3[7]), .B1(n270), .Y(n258)
         );
  AOI22X1M U311 ( .A0(REG0[7]), .A1(n273), .B0(REG1[7]), .B1(n272), .Y(n257)
         );
  AOI21X1M U312 ( .A0(n258), .A1(n257), .B0(n256), .Y(n263) );
  AOI22X1M U313 ( .A0(\Register[6][7] ), .A1(n271), .B0(\Register[7][7] ), 
        .B1(n270), .Y(n261) );
  AOI22X1M U314 ( .A0(\Register[4][7] ), .A1(n273), .B0(\Register[5][7] ), 
        .B1(n272), .Y(n260) );
  AOI21X1M U315 ( .A0(n261), .A1(n260), .B0(n259), .Y(n262) );
  OR4X1M U316 ( .A(n265), .B(n264), .C(n263), .D(n262), .Y(N49) );
endmodule


module ALU_op_width8_DW_div_uns_0 ( a, b, quotient, remainder, divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/SumTmp[7][0] , \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] ,
         \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] ,
         \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] ,
         \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] ,
         \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] ,
         \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] ,
         \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] ,
         \u_div/CryTmp[3][1] , \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] ,
         \u_div/CryTmp[3][4] , \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] ,
         \u_div/CryTmp[6][1] , \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] ,
         \u_div/PartRem[1][1] , \u_div/PartRem[1][2] , \u_div/PartRem[1][3] ,
         \u_div/PartRem[1][4] , \u_div/PartRem[1][5] , \u_div/PartRem[1][6] ,
         \u_div/PartRem[1][7] , \u_div/PartRem[2][1] , \u_div/PartRem[2][2] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[3][2] ,
         \u_div/PartRem[3][3] , \u_div/PartRem[3][4] , \u_div/PartRem[3][5] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[5][1] , \u_div/PartRem[5][2] ,
         \u_div/PartRem[5][3] , \u_div/PartRem[6][1] , \u_div/PartRem[6][2] ,
         \u_div/PartRem[7][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21;

  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n11), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n13), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n15), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n16), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n17), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n14), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n17), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n16), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n17), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n17), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n17), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n17), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n17), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n13), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n12), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n15), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n14), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n14), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n13), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n15), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n16), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n14), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n15), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n15), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n16), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n16), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n16), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n12), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  INVX2M U1 ( .A(b[0]), .Y(n18) );
  XNOR2X2M U2 ( .A(n18), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U3 ( .A(n18), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U4 ( .A(n18), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U5 ( .A(n18), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U6 ( .A(n18), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U7 ( .A(n18), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  XNOR2X2M U8 ( .A(n18), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  OR2X2M U9 ( .A(n18), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  INVX2M U10 ( .A(b[1]), .Y(n17) );
  NAND2X2M U11 ( .A(n3), .B(n4), .Y(\u_div/CryTmp[5][1] ) );
  INVX2M U12 ( .A(a[5]), .Y(n4) );
  INVX2M U13 ( .A(n18), .Y(n3) );
  NAND2X2M U14 ( .A(n5), .B(n6), .Y(\u_div/CryTmp[4][1] ) );
  INVX2M U15 ( .A(a[4]), .Y(n6) );
  INVX2M U16 ( .A(n18), .Y(n5) );
  NAND2X2M U17 ( .A(n5), .B(n7), .Y(\u_div/CryTmp[3][1] ) );
  INVX2M U18 ( .A(a[3]), .Y(n7) );
  NAND2X2M U19 ( .A(n5), .B(n8), .Y(\u_div/CryTmp[2][1] ) );
  INVX2M U20 ( .A(a[2]), .Y(n8) );
  NAND2X2M U21 ( .A(n5), .B(n9), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U22 ( .A(a[1]), .Y(n9) );
  NAND2X2M U23 ( .A(n5), .B(n10), .Y(\u_div/CryTmp[0][1] ) );
  NAND2X2M U24 ( .A(n1), .B(n2), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U25 ( .A(a[6]), .Y(n2) );
  INVX2M U26 ( .A(n18), .Y(n1) );
  INVX2M U27 ( .A(b[6]), .Y(n12) );
  INVX2M U28 ( .A(a[0]), .Y(n10) );
  INVX2M U29 ( .A(b[7]), .Y(n11) );
  INVX2M U30 ( .A(b[2]), .Y(n16) );
  INVX2M U31 ( .A(b[3]), .Y(n15) );
  INVX2M U32 ( .A(b[4]), .Y(n14) );
  INVX2M U33 ( .A(b[5]), .Y(n13) );
  CLKMX2X2M U34 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U37 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U38 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U39 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U40 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U46 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U47 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U49 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U51 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U52 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U53 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U54 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U55 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U56 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U58 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U59 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U60 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U61 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U62 ( .A(\u_div/CryTmp[7][1] ), .B(n19), .C(n17), .D(n16), .Y(
        quotient[7]) );
  AND3X1M U63 ( .A(n19), .B(n16), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U64 ( .A(\u_div/CryTmp[5][3] ), .B(n19), .Y(quotient[5]) );
  AND2X1M U65 ( .A(n20), .B(n15), .Y(n19) );
  AND2X1M U66 ( .A(\u_div/CryTmp[4][4] ), .B(n20), .Y(quotient[4]) );
  AND3X1M U67 ( .A(n21), .B(n14), .C(n13), .Y(n20) );
  AND3X1M U68 ( .A(n21), .B(n13), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  AND2X1M U69 ( .A(\u_div/CryTmp[2][6] ), .B(n21), .Y(quotient[2]) );
  NOR2X1M U70 ( .A(b[6]), .B(b[7]), .Y(n21) );
  AND2X1M U71 ( .A(\u_div/CryTmp[1][7] ), .B(n11), .Y(quotient[1]) );
endmodule


module ALU_op_width8_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  INVX2M U1 ( .A(B[6]), .Y(n3) );
  INVX2M U2 ( .A(B[1]), .Y(n8) );
  NAND2X2M U3 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U4 ( .A(A[0]), .Y(n1) );
  INVX2M U5 ( .A(B[7]), .Y(n2) );
  XNOR2X2M U6 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U7 ( .A(B[0]), .Y(n9) );
  INVX2M U8 ( .A(B[2]), .Y(n7) );
  INVX2M U9 ( .A(B[3]), .Y(n6) );
  INVX2M U10 ( .A(B[4]), .Y(n5) );
  INVX2M U11 ( .A(B[5]), .Y(n4) );
  CLKINVX1M U12 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_op_width8_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [8:1] carry;

  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  CLKXOR2X2M U2 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
endmodule


module ALU_op_width8_DW01_add_1 ( A, B, CI, SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n1, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27;

  AOI21BX2M U2 ( .A0(n18), .A1(A[12]), .B0N(n19), .Y(n1) );
  NAND2X2M U3 ( .A(A[7]), .B(B[7]), .Y(n15) );
  XNOR2X2M U4 ( .A(B[13]), .B(n1), .Y(SUM[13]) );
  XNOR2X2M U5 ( .A(A[7]), .B(n8), .Y(SUM[7]) );
  INVX2M U6 ( .A(B[7]), .Y(n8) );
  INVX2M U7 ( .A(A[6]), .Y(n9) );
  INVX2M U8 ( .A(n9), .Y(SUM[6]) );
  BUFX2M U9 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U10 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U11 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U12 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U13 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U14 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U15 ( .A(n10), .B(n11), .Y(SUM[9]) );
  NOR2X1M U16 ( .A(n12), .B(n13), .Y(n11) );
  CLKXOR2X2M U17 ( .A(n14), .B(n15), .Y(SUM[8]) );
  NAND2BX1M U18 ( .AN(n16), .B(n17), .Y(n14) );
  OAI21X1M U19 ( .A0(A[12]), .A1(n18), .B0(B[12]), .Y(n19) );
  XOR3XLM U20 ( .A(B[12]), .B(A[12]), .C(n18), .Y(SUM[12]) );
  OAI21BX1M U21 ( .A0(n20), .A1(n21), .B0N(n22), .Y(n18) );
  XNOR2X1M U22 ( .A(n21), .B(n23), .Y(SUM[11]) );
  NOR2X1M U23 ( .A(n22), .B(n20), .Y(n23) );
  NOR2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n20) );
  AND2X1M U25 ( .A(B[11]), .B(A[11]), .Y(n22) );
  OA21X1M U26 ( .A0(n24), .A1(n25), .B0(n26), .Y(n21) );
  CLKXOR2X2M U27 ( .A(n27), .B(n25), .Y(SUM[10]) );
  AOI2BB1X1M U28 ( .A0N(n10), .A1N(n13), .B0(n12), .Y(n25) );
  AND2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n12) );
  NOR2X1M U30 ( .A(B[9]), .B(A[9]), .Y(n13) );
  OA21X1M U31 ( .A0(n15), .A1(n16), .B0(n17), .Y(n10) );
  CLKNAND2X2M U32 ( .A(B[8]), .B(A[8]), .Y(n17) );
  NOR2X1M U33 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NAND2BX1M U34 ( .AN(n24), .B(n26), .Y(n27) );
  CLKNAND2X2M U35 ( .A(B[10]), .B(A[10]), .Y(n26) );
  NOR2X1M U36 ( .A(B[10]), .B(A[10]), .Y(n24) );
endmodule


module ALU_op_width8_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][6] , \CARRYB[7][5] ,
         \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] , \CARRYB[7][1] ,
         \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] , \CARRYB[6][4] ,
         \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] , \CARRYB[6][0] ,
         \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] , \CARRYB[5][3] ,
         \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][6] ,
         \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] , \CARRYB[3][5] ,
         \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] , \CARRYB[3][1] ,
         \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] , \CARRYB[2][4] ,
         \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] ,
         \SUMB[7][6] , \SUMB[7][5] , \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] ,
         \SUMB[7][1] , \SUMB[7][0] , \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] ,
         \SUMB[6][3] , \SUMB[6][2] , \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] ,
         \SUMB[5][4] , \SUMB[5][3] , \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] ,
         \SUMB[4][5] , \SUMB[4][4] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][6] , \SUMB[3][5] , \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] ,
         \SUMB[3][1] , \SUMB[2][6] , \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] ,
         \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] ,
         \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] , \A1[12] , \A1[11] ,
         \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39;

  ALU_op_width8_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , \A1[10] , 
        \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , \A1[3] , 
        \A1[2] , \A1[1] , \A1[0] }), .B({n10, n16, n15, n14, n13, n11, n12, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n6), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n9), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n8), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n3), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n7), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  AND2X2M U2 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  INVX2M U10 ( .A(\ab[0][6] ), .Y(n22) );
  INVX2M U11 ( .A(\ab[0][7] ), .Y(n23) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  CLKXOR2X2M U13 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U14 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  INVX2M U15 ( .A(\ab[0][3] ), .Y(n19) );
  INVX2M U16 ( .A(\ab[0][4] ), .Y(n20) );
  INVX2M U17 ( .A(\ab[0][5] ), .Y(n21) );
  XNOR2X2M U18 ( .A(\ab[1][2] ), .B(n19), .Y(\SUMB[1][2] ) );
  AND2X2M U19 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  AND2X2M U20 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U21 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U22 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U23 ( .A(\ab[0][2] ), .Y(n18) );
  AND2X2M U24 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n13) );
  AND2X2M U25 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U26 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  CLKXOR2X2M U27 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  XNOR2X2M U28 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U29 ( .A(\SUMB[7][1] ), .Y(n17) );
  AND2X2M U30 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  CLKXOR2X2M U31 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  XNOR2X2M U32 ( .A(\ab[1][4] ), .B(n21), .Y(\SUMB[1][4] ) );
  XNOR2X2M U33 ( .A(\ab[1][5] ), .B(n22), .Y(\SUMB[1][5] ) );
  XNOR2X2M U34 ( .A(\ab[1][6] ), .B(n23), .Y(\SUMB[1][6] ) );
  XNOR2X2M U35 ( .A(\ab[1][3] ), .B(n20), .Y(\SUMB[1][3] ) );
  INVX2M U36 ( .A(A[1]), .Y(n38) );
  INVX2M U37 ( .A(A[0]), .Y(n39) );
  INVX2M U38 ( .A(B[6]), .Y(n25) );
  INVX2M U39 ( .A(B[7]), .Y(n24) );
  XNOR2X2M U40 ( .A(\ab[1][1] ), .B(n18), .Y(\SUMB[1][1] ) );
  INVX2M U41 ( .A(A[2]), .Y(n37) );
  INVX2M U42 ( .A(A[3]), .Y(n36) );
  INVX2M U43 ( .A(A[4]), .Y(n35) );
  INVX2M U44 ( .A(B[1]), .Y(n30) );
  INVX2M U45 ( .A(A[6]), .Y(n33) );
  INVX2M U46 ( .A(A[7]), .Y(n32) );
  INVX2M U47 ( .A(A[5]), .Y(n34) );
  INVX2M U48 ( .A(B[3]), .Y(n28) );
  INVX2M U49 ( .A(B[5]), .Y(n26) );
  INVX2M U50 ( .A(B[4]), .Y(n27) );
  INVX2M U51 ( .A(B[0]), .Y(n31) );
  INVX2M U52 ( .A(B[2]), .Y(n29) );
  NOR2X1M U54 ( .A(n32), .B(n24), .Y(\ab[7][7] ) );
  NOR2X1M U55 ( .A(n32), .B(n25), .Y(\ab[7][6] ) );
  NOR2X1M U56 ( .A(n32), .B(n26), .Y(\ab[7][5] ) );
  NOR2X1M U57 ( .A(n32), .B(n27), .Y(\ab[7][4] ) );
  NOR2X1M U58 ( .A(n32), .B(n28), .Y(\ab[7][3] ) );
  NOR2X1M U59 ( .A(n32), .B(n29), .Y(\ab[7][2] ) );
  NOR2X1M U60 ( .A(n32), .B(n30), .Y(\ab[7][1] ) );
  NOR2X1M U61 ( .A(n32), .B(n31), .Y(\ab[7][0] ) );
  NOR2X1M U62 ( .A(n24), .B(n33), .Y(\ab[6][7] ) );
  NOR2X1M U63 ( .A(n25), .B(n33), .Y(\ab[6][6] ) );
  NOR2X1M U64 ( .A(n26), .B(n33), .Y(\ab[6][5] ) );
  NOR2X1M U65 ( .A(n27), .B(n33), .Y(\ab[6][4] ) );
  NOR2X1M U66 ( .A(n28), .B(n33), .Y(\ab[6][3] ) );
  NOR2X1M U67 ( .A(n29), .B(n33), .Y(\ab[6][2] ) );
  NOR2X1M U68 ( .A(n30), .B(n33), .Y(\ab[6][1] ) );
  NOR2X1M U69 ( .A(n31), .B(n33), .Y(\ab[6][0] ) );
  NOR2X1M U70 ( .A(n24), .B(n34), .Y(\ab[5][7] ) );
  NOR2X1M U71 ( .A(n25), .B(n34), .Y(\ab[5][6] ) );
  NOR2X1M U72 ( .A(n26), .B(n34), .Y(\ab[5][5] ) );
  NOR2X1M U73 ( .A(n27), .B(n34), .Y(\ab[5][4] ) );
  NOR2X1M U74 ( .A(n28), .B(n34), .Y(\ab[5][3] ) );
  NOR2X1M U75 ( .A(n29), .B(n34), .Y(\ab[5][2] ) );
  NOR2X1M U76 ( .A(n30), .B(n34), .Y(\ab[5][1] ) );
  NOR2X1M U77 ( .A(n31), .B(n34), .Y(\ab[5][0] ) );
  NOR2X1M U78 ( .A(n24), .B(n35), .Y(\ab[4][7] ) );
  NOR2X1M U79 ( .A(n25), .B(n35), .Y(\ab[4][6] ) );
  NOR2X1M U80 ( .A(n26), .B(n35), .Y(\ab[4][5] ) );
  NOR2X1M U81 ( .A(n27), .B(n35), .Y(\ab[4][4] ) );
  NOR2X1M U82 ( .A(n28), .B(n35), .Y(\ab[4][3] ) );
  NOR2X1M U83 ( .A(n29), .B(n35), .Y(\ab[4][2] ) );
  NOR2X1M U84 ( .A(n30), .B(n35), .Y(\ab[4][1] ) );
  NOR2X1M U85 ( .A(n31), .B(n35), .Y(\ab[4][0] ) );
  NOR2X1M U86 ( .A(n24), .B(n36), .Y(\ab[3][7] ) );
  NOR2X1M U87 ( .A(n25), .B(n36), .Y(\ab[3][6] ) );
  NOR2X1M U88 ( .A(n26), .B(n36), .Y(\ab[3][5] ) );
  NOR2X1M U89 ( .A(n27), .B(n36), .Y(\ab[3][4] ) );
  NOR2X1M U90 ( .A(n28), .B(n36), .Y(\ab[3][3] ) );
  NOR2X1M U91 ( .A(n29), .B(n36), .Y(\ab[3][2] ) );
  NOR2X1M U92 ( .A(n30), .B(n36), .Y(\ab[3][1] ) );
  NOR2X1M U93 ( .A(n31), .B(n36), .Y(\ab[3][0] ) );
  NOR2X1M U94 ( .A(n24), .B(n37), .Y(\ab[2][7] ) );
  NOR2X1M U95 ( .A(n25), .B(n37), .Y(\ab[2][6] ) );
  NOR2X1M U96 ( .A(n26), .B(n37), .Y(\ab[2][5] ) );
  NOR2X1M U97 ( .A(n27), .B(n37), .Y(\ab[2][4] ) );
  NOR2X1M U98 ( .A(n28), .B(n37), .Y(\ab[2][3] ) );
  NOR2X1M U99 ( .A(n29), .B(n37), .Y(\ab[2][2] ) );
  NOR2X1M U100 ( .A(n30), .B(n37), .Y(\ab[2][1] ) );
  NOR2X1M U101 ( .A(n31), .B(n37), .Y(\ab[2][0] ) );
  NOR2X1M U102 ( .A(n24), .B(n38), .Y(\ab[1][7] ) );
  NOR2X1M U103 ( .A(n25), .B(n38), .Y(\ab[1][6] ) );
  NOR2X1M U104 ( .A(n26), .B(n38), .Y(\ab[1][5] ) );
  NOR2X1M U105 ( .A(n27), .B(n38), .Y(\ab[1][4] ) );
  NOR2X1M U106 ( .A(n28), .B(n38), .Y(\ab[1][3] ) );
  NOR2X1M U107 ( .A(n29), .B(n38), .Y(\ab[1][2] ) );
  NOR2X1M U108 ( .A(n30), .B(n38), .Y(\ab[1][1] ) );
  NOR2X1M U109 ( .A(n31), .B(n38), .Y(\ab[1][0] ) );
  NOR2X1M U110 ( .A(n24), .B(n39), .Y(\ab[0][7] ) );
  NOR2X1M U111 ( .A(n25), .B(n39), .Y(\ab[0][6] ) );
  NOR2X1M U112 ( .A(n26), .B(n39), .Y(\ab[0][5] ) );
  NOR2X1M U113 ( .A(n27), .B(n39), .Y(\ab[0][4] ) );
  NOR2X1M U114 ( .A(n28), .B(n39), .Y(\ab[0][3] ) );
  NOR2X1M U115 ( .A(n29), .B(n39), .Y(\ab[0][2] ) );
  NOR2X1M U116 ( .A(n30), .B(n39), .Y(\ab[0][1] ) );
  NOR2X1M U117 ( .A(n31), .B(n39), .Y(PRODUCT[0]) );
endmodule


module ALU_op_width8 ( CLK, RST, A, B, ALU_FUN, Enable, ALU_OUT, OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input CLK, RST, Enable;
  output OUT_VALID;
  wire   N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101, N102, N103,
         N104, N105, N106, N107, N108, N109, N110, N111, N112, N113, N114,
         N115, N116, N117, N118, N119, N120, N121, N122, N123, N124, N127,
         N128, N129, N130, N131, N132, N133, N134, N167, N168, N169, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64,
         n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92,
         n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105,
         n106, n107, n108, n109, n110, n111, n112, n113, n114, n115, n116,
         n117, n118, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151;
  wire   [15:0] ALU_REG;

  ALU_op_width8_DW_div_uns_0 div_37 ( .a({n14, n13, n12, n11, n10, n9, n8, n7}), .b({n6, n5, B[5:2], n4, B[0]}), .quotient({N134, N133, N132, N131, N130, 
        N129, N128, N127}) );
  ALU_op_width8_DW01_sub_0 sub_32 ( .A({1'b0, n14, n13, n12, n11, n10, n9, n8, 
        n7}), .B({1'b0, n6, n5, B[5:2], n4, B[0]}), .CI(1'b0), .DIFF({N108, 
        N107, N106, N105, N104, N103, N102, N101, N100}) );
  ALU_op_width8_DW01_add_0 add_31 ( .A({1'b0, n14, n13, n12, n11, n10, n9, n8, 
        n7}), .B({1'b0, n6, n5, B[5:2], n4, B[0]}), .CI(1'b0), .SUM({N99, N98, 
        N97, N96, N95, N94, N93, N92, N91}) );
  ALU_op_width8_DW02_mult_0 mult_33 ( .A({n14, n13, n12, n11, n10, n9, n8, n7}), .B({n6, n5, B[5:2], n4, B[0]}), .TC(1'b0), .PRODUCT({N124, N123, N122, N121, 
        N120, N119, N118, N117, N116, N115, N114, N113, N112, N111, N110, N109}) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(ALU_REG[15]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[15]) );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(ALU_REG[14]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[14]) );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(ALU_REG[13]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[13]) );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(ALU_REG[12]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[12]) );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(ALU_REG[11]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[11]) );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(ALU_REG[10]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[10]) );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(ALU_REG[9]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(ALU_REG[8]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(ALU_REG[7]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(ALU_REG[6]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(ALU_REG[5]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(ALU_REG[4]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(ALU_REG[3]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(ALU_REG[2]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[1]  ( .D(ALU_REG[1]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[1]) );
  DFFRQX2M \ALU_OUT_reg[0]  ( .D(ALU_REG[0]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[0]) );
  DFFRQX2M OUT_VALID_reg ( .D(Enable), .CK(CLK), .RN(RST), .Q(OUT_VALID) );
  NOR3BX2M U3 ( .AN(ALU_FUN[3]), .B(n138), .C(n112), .Y(n57) );
  NOR3BX2M U4 ( .AN(ALU_FUN[3]), .B(n101), .C(ALU_FUN[0]), .Y(n39) );
  NOR2X2M U5 ( .A(n101), .B(n3), .Y(n53) );
  BUFX2M U8 ( .A(A[7]), .Y(n14) );
  BUFX2M U9 ( .A(A[6]), .Y(n13) );
  BUFX2M U10 ( .A(A[1]), .Y(n8) );
  NOR3X2M U11 ( .A(n3), .B(ALU_FUN[2]), .C(n141), .Y(n40) );
  OAI2BB1X2M U12 ( .A0N(N123), .A1N(n35), .B0(n36), .Y(ALU_REG[14]) );
  OAI2BB1X2M U13 ( .A0N(N124), .A1N(n35), .B0(n36), .Y(ALU_REG[15]) );
  OAI2BB1X2M U14 ( .A0N(N120), .A1N(n35), .B0(n36), .Y(ALU_REG[11]) );
  OAI2BB1X2M U15 ( .A0N(N121), .A1N(n35), .B0(n36), .Y(ALU_REG[12]) );
  OAI2BB1X2M U16 ( .A0N(N122), .A1N(n35), .B0(n36), .Y(ALU_REG[13]) );
  OAI2BB1X2M U17 ( .A0N(N118), .A1N(n35), .B0(n36), .Y(ALU_REG[9]) );
  OAI2BB1X2M U18 ( .A0N(N119), .A1N(n35), .B0(n36), .Y(ALU_REG[10]) );
  NAND2X2M U19 ( .A(Enable), .B(n42), .Y(n36) );
  OAI2B11X2M U20 ( .A1N(N108), .A0(n102), .B0(n139), .C0(n137), .Y(n42) );
  INVX2M U21 ( .A(n53), .Y(n139) );
  INVX2M U22 ( .A(n97), .Y(n137) );
  INVX2M U23 ( .A(n47), .Y(n136) );
  INVX2M U24 ( .A(Enable), .Y(n132) );
  INVX2M U25 ( .A(n102), .Y(n135) );
  AOI31X2M U26 ( .A0(n103), .A1(n104), .A2(n105), .B0(n132), .Y(ALU_REG[0]) );
  AOI22X1M U27 ( .A0(N100), .A1(n135), .B0(N91), .B1(n41), .Y(n103) );
  AOI222X1M U28 ( .A0(N109), .A1(n40), .B0(n53), .B1(n151), .C0(n7), .C1(n136), 
        .Y(n104) );
  AOI211X2M U29 ( .A0(n8), .A1(n57), .B0(n106), .C0(n107), .Y(n105) );
  AOI31X2M U30 ( .A0(n90), .A1(n91), .A2(n92), .B0(n132), .Y(ALU_REG[1]) );
  AOI222X1M U31 ( .A0(n8), .A1(n136), .B0(n9), .B1(n57), .C0(n53), .C1(n125), 
        .Y(n91) );
  AOI222X1M U32 ( .A0(N92), .A1(n41), .B0(N110), .B1(n40), .C0(N101), .C1(n135), .Y(n90) );
  AOI211X2M U33 ( .A0(n7), .A1(n39), .B0(n93), .C0(n94), .Y(n92) );
  AOI31X2M U34 ( .A0(n83), .A1(n84), .A2(n85), .B0(n132), .Y(ALU_REG[2]) );
  AOI22X1M U35 ( .A0(N102), .A1(n135), .B0(N93), .B1(n41), .Y(n83) );
  AOI222X1M U36 ( .A0(N111), .A1(n40), .B0(n53), .B1(n150), .C0(n9), .C1(n136), 
        .Y(n84) );
  AOI221XLM U37 ( .A0(n8), .A1(n39), .B0(n10), .B1(n57), .C0(n86), .Y(n85) );
  AOI31X2M U38 ( .A0(n76), .A1(n77), .A2(n78), .B0(n132), .Y(ALU_REG[3]) );
  AOI22X1M U39 ( .A0(N103), .A1(n135), .B0(N94), .B1(n41), .Y(n76) );
  AOI222X1M U40 ( .A0(N112), .A1(n40), .B0(n53), .B1(n149), .C0(n10), .C1(n136), .Y(n77) );
  AOI221XLM U41 ( .A0(n9), .A1(n39), .B0(n11), .B1(n57), .C0(n79), .Y(n78) );
  AOI31X2M U42 ( .A0(n69), .A1(n70), .A2(n71), .B0(n132), .Y(ALU_REG[4]) );
  AOI22X1M U43 ( .A0(N104), .A1(n135), .B0(N95), .B1(n41), .Y(n69) );
  AOI222X1M U44 ( .A0(N113), .A1(n40), .B0(n53), .B1(n148), .C0(n11), .C1(n136), .Y(n70) );
  AOI221XLM U45 ( .A0(n10), .A1(n39), .B0(n57), .B1(n12), .C0(n72), .Y(n71) );
  AOI31X2M U46 ( .A0(n62), .A1(n63), .A2(n64), .B0(n132), .Y(ALU_REG[5]) );
  AOI22X1M U47 ( .A0(N105), .A1(n135), .B0(N96), .B1(n41), .Y(n62) );
  AOI222X1M U48 ( .A0(N114), .A1(n40), .B0(n53), .B1(n147), .C0(n12), .C1(n136), .Y(n63) );
  AOI221XLM U49 ( .A0(n11), .A1(n39), .B0(n57), .B1(n13), .C0(n65), .Y(n64) );
  AOI31X2M U50 ( .A0(n54), .A1(n55), .A2(n56), .B0(n132), .Y(ALU_REG[6]) );
  AOI22X1M U51 ( .A0(N106), .A1(n135), .B0(N97), .B1(n41), .Y(n54) );
  AOI221XLM U52 ( .A0(n12), .A1(n39), .B0(n57), .B1(n14), .C0(n58), .Y(n56) );
  AOI222X1M U53 ( .A0(N115), .A1(n40), .B0(n53), .B1(n146), .C0(n136), .C1(n13), .Y(n55) );
  AOI31X2M U54 ( .A0(n43), .A1(n44), .A2(n45), .B0(n132), .Y(ALU_REG[7]) );
  AOI22X1M U55 ( .A0(n13), .A1(n39), .B0(n53), .B1(n145), .Y(n43) );
  AOI222X1M U56 ( .A0(n6), .A1(n133), .B0(N134), .B1(n48), .C0(n49), .C1(n142), 
        .Y(n44) );
  AOI221XLM U57 ( .A0(N107), .A1(n135), .B0(N98), .B1(n41), .C0(n46), .Y(n45)
         );
  AOI21X2M U58 ( .A0(n37), .A1(n38), .B0(n132), .Y(ALU_REG[8]) );
  AOI21X2M U59 ( .A0(N99), .A1(n41), .B0(n42), .Y(n37) );
  AOI22X1M U60 ( .A0(n14), .A1(n39), .B0(N117), .B1(n40), .Y(n38) );
  OAI2BB2X1M U61 ( .B0(n145), .B1(n47), .A0N(N116), .A1N(n40), .Y(n46) );
  INVX2M U62 ( .A(n15), .Y(n127) );
  INVX2M U63 ( .A(n5), .Y(n131) );
  INVX2M U64 ( .A(n26), .Y(n129) );
  OAI21X2M U65 ( .A0(n59), .A1(n131), .B0(n60), .Y(n58) );
  AOI221XLM U66 ( .A0(n134), .A1(n146), .B0(n13), .B1(n52), .C0(n136), .Y(n59)
         );
  AOI22X1M U67 ( .A0(N133), .A1(n48), .B0(n61), .B1(n131), .Y(n60) );
  INVX2M U68 ( .A(n8), .Y(n125) );
  OAI2B2X1M U69 ( .A1N(n4), .A0(n95), .B0(n4), .B1(n96), .Y(n94) );
  AOI221XLM U70 ( .A0(n134), .A1(n125), .B0(n8), .B1(n52), .C0(n136), .Y(n95)
         );
  AOI221XLM U71 ( .A0(n8), .A1(n134), .B0(n97), .B1(n125), .C0(n53), .Y(n96)
         );
  OAI21X2M U72 ( .A0(n3), .A1(n112), .B0(n111), .Y(n52) );
  OAI221X1M U73 ( .A0(n9), .A1(n137), .B0(n50), .B1(n150), .C0(n139), .Y(n89)
         );
  OAI221X1M U74 ( .A0(n10), .A1(n137), .B0(n50), .B1(n149), .C0(n139), .Y(n82)
         );
  OAI221X1M U75 ( .A0(n11), .A1(n137), .B0(n50), .B1(n148), .C0(n139), .Y(n75)
         );
  OAI221X1M U76 ( .A0(n12), .A1(n137), .B0(n50), .B1(n147), .C0(n139), .Y(n68)
         );
  OAI221X1M U77 ( .A0(n13), .A1(n137), .B0(n50), .B1(n146), .C0(n139), .Y(n61)
         );
  OAI221X1M U78 ( .A0(n14), .A1(n137), .B0(n145), .B1(n50), .C0(n139), .Y(n49)
         );
  OAI2B1X2M U79 ( .A1N(n110), .A0(n101), .B0(n111), .Y(n97) );
  NAND2X2M U80 ( .A(n140), .B(n110), .Y(n47) );
  INVX2M U81 ( .A(n51), .Y(n133) );
  AOI221XLM U82 ( .A0(n52), .A1(n14), .B0(n145), .B1(n134), .C0(n136), .Y(n51)
         );
  INVX2M U83 ( .A(n50), .Y(n134) );
  INVX2M U84 ( .A(n112), .Y(n140) );
  NOR2BX2M U85 ( .AN(n113), .B(n3), .Y(n41) );
  NOR2BX2M U86 ( .AN(n40), .B(n132), .Y(n35) );
  NAND2X2M U87 ( .A(n113), .B(n110), .Y(n102) );
  INVX2M U88 ( .A(n14), .Y(n145) );
  INVX2M U89 ( .A(n13), .Y(n146) );
  INVX2M U90 ( .A(n7), .Y(n151) );
  INVX2M U91 ( .A(n9), .Y(n150) );
  INVX2M U92 ( .A(n10), .Y(n149) );
  INVX2M U93 ( .A(n12), .Y(n147) );
  INVX2M U94 ( .A(n11), .Y(n148) );
  INVX2M U95 ( .A(n6), .Y(n142) );
  BUFX2M U96 ( .A(B[6]), .Y(n5) );
  BUFX2M U97 ( .A(B[7]), .Y(n6) );
  BUFX2M U98 ( .A(B[1]), .Y(n4) );
  OAI2BB1X2M U99 ( .A0N(N127), .A1N(n48), .B0(n114), .Y(n106) );
  AOI31X2M U100 ( .A0(N167), .A1(ALU_FUN[3]), .A2(n115), .B0(n100), .Y(n114)
         );
  NOR3X2M U101 ( .A(n141), .B(ALU_FUN[2]), .C(ALU_FUN[0]), .Y(n115) );
  OAI2BB1X2M U102 ( .A0N(N128), .A1N(n48), .B0(n98), .Y(n93) );
  AOI31X2M U103 ( .A0(N168), .A1(ALU_FUN[3]), .A2(n99), .B0(n100), .Y(n98) );
  NOR3X2M U104 ( .A(n138), .B(ALU_FUN[2]), .C(n141), .Y(n99) );
  BUFX2M U105 ( .A(A[5]), .Y(n12) );
  OAI21X2M U106 ( .A0(n87), .A1(n128), .B0(n88), .Y(n86) );
  AOI221XLM U107 ( .A0(n134), .A1(n150), .B0(n9), .B1(n52), .C0(n136), .Y(n87)
         );
  AOI22X1M U108 ( .A0(N129), .A1(n48), .B0(n89), .B1(n128), .Y(n88) );
  BUFX2M U109 ( .A(A[4]), .Y(n11) );
  BUFX2M U110 ( .A(A[3]), .Y(n10) );
  OAI21X2M U111 ( .A0(n80), .A1(n130), .B0(n81), .Y(n79) );
  AOI221XLM U112 ( .A0(n134), .A1(n149), .B0(n10), .B1(n52), .C0(n136), .Y(n80) );
  AOI22X1M U113 ( .A0(N130), .A1(n48), .B0(n82), .B1(n130), .Y(n81) );
  BUFX2M U114 ( .A(A[2]), .Y(n9) );
  OAI21X2M U115 ( .A0(n73), .A1(n144), .B0(n74), .Y(n72) );
  AOI221XLM U116 ( .A0(n134), .A1(n148), .B0(n11), .B1(n52), .C0(n136), .Y(n73) );
  AOI22X1M U117 ( .A0(N131), .A1(n48), .B0(n75), .B1(n144), .Y(n74) );
  INVX2M U118 ( .A(B[4]), .Y(n144) );
  BUFX2M U119 ( .A(A[0]), .Y(n7) );
  OAI21X2M U120 ( .A0(n66), .A1(n143), .B0(n67), .Y(n65) );
  AOI221XLM U121 ( .A0(n134), .A1(n147), .B0(n12), .B1(n52), .C0(n136), .Y(n66) );
  AOI22X1M U122 ( .A0(N132), .A1(n48), .B0(n68), .B1(n143), .Y(n67) );
  INVX2M U123 ( .A(B[5]), .Y(n143) );
  INVX2M U124 ( .A(B[0]), .Y(n126) );
  INVX2M U125 ( .A(B[2]), .Y(n128) );
  AND4X2M U126 ( .A(N169), .B(n140), .C(ALU_FUN[3]), .D(n138), .Y(n100) );
  OAI2B2X1M U127 ( .A1N(B[0]), .A0(n108), .B0(B[0]), .B1(n109), .Y(n107) );
  AOI221XLM U128 ( .A0(n134), .A1(n151), .B0(n7), .B1(n52), .C0(n136), .Y(n108) );
  AOI221XLM U129 ( .A0(n7), .A1(n134), .B0(n97), .B1(n151), .C0(n53), .Y(n109)
         );
  NOR2X2M U130 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n113) );
  NOR2X2M U131 ( .A(n138), .B(ALU_FUN[3]), .Y(n110) );
  AND3X2M U132 ( .A(n110), .B(ALU_FUN[1]), .C(n116), .Y(n48) );
  AOI21X2M U133 ( .A0(n117), .A1(n118), .B0(ALU_FUN[2]), .Y(n116) );
  NOR4X1M U134 ( .A(n6), .B(n5), .C(B[5]), .D(B[4]), .Y(n118) );
  NOR4X1M U135 ( .A(B[3]), .B(B[2]), .C(n4), .D(B[0]), .Y(n117) );
  NAND3X2M U136 ( .A(n113), .B(n138), .C(ALU_FUN[3]), .Y(n50) );
  NAND2X2M U137 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n101) );
  NAND2X2M U138 ( .A(ALU_FUN[2]), .B(n141), .Y(n112) );
  INVX2M U139 ( .A(ALU_FUN[0]), .Y(n138) );
  INVX2M U140 ( .A(ALU_FUN[1]), .Y(n141) );
  NAND3X2M U141 ( .A(n113), .B(ALU_FUN[0]), .C(ALU_FUN[3]), .Y(n111) );
  OR2X2M U142 ( .A(ALU_FUN[3]), .B(ALU_FUN[0]), .Y(n3) );
  INVX2M U143 ( .A(B[3]), .Y(n130) );
  NOR2X1M U144 ( .A(n145), .B(n6), .Y(n121) );
  NAND2BX1M U145 ( .AN(B[4]), .B(n11), .Y(n30) );
  NAND2BX1M U146 ( .AN(n11), .B(B[4]), .Y(n19) );
  CLKNAND2X2M U147 ( .A(n30), .B(n19), .Y(n32) );
  NOR2X1M U148 ( .A(n130), .B(n10), .Y(n27) );
  NOR2X1M U149 ( .A(n128), .B(n9), .Y(n18) );
  NOR2X1M U150 ( .A(n126), .B(n7), .Y(n15) );
  CLKNAND2X2M U151 ( .A(n9), .B(n128), .Y(n29) );
  NAND2BX1M U152 ( .AN(n18), .B(n29), .Y(n24) );
  AOI21X1M U153 ( .A0(n15), .A1(n125), .B0(n4), .Y(n16) );
  AOI211X1M U154 ( .A0(n8), .A1(n127), .B0(n24), .C0(n16), .Y(n17) );
  CLKNAND2X2M U155 ( .A(n10), .B(n130), .Y(n28) );
  OAI31X1M U156 ( .A0(n27), .A1(n18), .A2(n17), .B0(n28), .Y(n20) );
  NAND2BX1M U157 ( .AN(n12), .B(B[5]), .Y(n119) );
  OAI211X1M U158 ( .A0(n32), .A1(n20), .B0(n19), .C0(n119), .Y(n21) );
  NAND2BX1M U159 ( .AN(B[5]), .B(n12), .Y(n31) );
  XNOR2X1M U160 ( .A(n13), .B(n5), .Y(n34) );
  AOI32X1M U161 ( .A0(n21), .A1(n31), .A2(n34), .B0(n5), .B1(n146), .Y(n22) );
  CLKNAND2X2M U162 ( .A(n6), .B(n145), .Y(n122) );
  OAI21X1M U163 ( .A0(n121), .A1(n22), .B0(n122), .Y(N169) );
  CLKNAND2X2M U164 ( .A(n7), .B(n126), .Y(n25) );
  OA21X1M U165 ( .A0(n25), .A1(n125), .B0(n4), .Y(n23) );
  AOI211X1M U166 ( .A0(n25), .A1(n125), .B0(n24), .C0(n23), .Y(n26) );
  AOI31X1M U167 ( .A0(n129), .A1(n29), .A2(n28), .B0(n27), .Y(n33) );
  OAI2B11X1M U168 ( .A1N(n33), .A0(n32), .B0(n31), .C0(n30), .Y(n120) );
  AOI32X1M U169 ( .A0(n120), .A1(n119), .A2(n34), .B0(n13), .B1(n131), .Y(n123) );
  AOI2B1X1M U170 ( .A1N(n123), .A0(n122), .B0(n121), .Y(n124) );
  CLKINVX1M U171 ( .A(n124), .Y(N168) );
  NOR2X1M U172 ( .A(N169), .B(N168), .Y(N167) );
endmodule


module DF_SYNC_NUM_STAGES2_ptr_size4_1 ( CLK, RST, Async_ptr, Sync_ptr );
  input [3:0] Async_ptr;
  output [3:0] Sync_ptr;
  input CLK, RST;
  wire   \sync_stages[3][0] , \sync_stages[2][0] , \sync_stages[1][0] ,
         \sync_stages[0][0] ;

  DFFRQX2M \sync_stages_reg[0][1]  ( .D(\sync_stages[0][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[0]) );
  DFFRQX2M \sync_stages_reg[1][1]  ( .D(\sync_stages[1][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[1]) );
  DFFRQX2M \sync_stages_reg[3][1]  ( .D(\sync_stages[3][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[3]) );
  DFFRQX2M \sync_stages_reg[2][1]  ( .D(\sync_stages[2][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[2]) );
  DFFRQX2M \sync_stages_reg[3][0]  ( .D(Async_ptr[3]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[3][0] ) );
  DFFRQX2M \sync_stages_reg[2][0]  ( .D(Async_ptr[2]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[2][0] ) );
  DFFRQX2M \sync_stages_reg[1][0]  ( .D(Async_ptr[1]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[1][0] ) );
  DFFRQX2M \sync_stages_reg[0][0]  ( .D(Async_ptr[0]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[0][0] ) );
endmodule


module DF_SYNC_NUM_STAGES2_ptr_size4_0 ( CLK, RST, Async_ptr, Sync_ptr );
  input [3:0] Async_ptr;
  output [3:0] Sync_ptr;
  input CLK, RST;
  wire   \sync_stages[3][0] , \sync_stages[2][0] , \sync_stages[1][0] ,
         \sync_stages[0][0] ;

  DFFRQX2M \sync_stages_reg[3][1]  ( .D(\sync_stages[3][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[3]) );
  DFFRQX2M \sync_stages_reg[2][1]  ( .D(\sync_stages[2][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[2]) );
  DFFRQX2M \sync_stages_reg[1][1]  ( .D(\sync_stages[1][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[1]) );
  DFFRQX2M \sync_stages_reg[0][1]  ( .D(\sync_stages[0][0] ), .CK(CLK), .RN(
        RST), .Q(Sync_ptr[0]) );
  DFFRQX2M \sync_stages_reg[3][0]  ( .D(Async_ptr[3]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[3][0] ) );
  DFFRQX2M \sync_stages_reg[2][0]  ( .D(Async_ptr[2]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[2][0] ) );
  DFFRQX2M \sync_stages_reg[1][0]  ( .D(Async_ptr[1]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[1][0] ) );
  DFFRQX2M \sync_stages_reg[0][0]  ( .D(Async_ptr[0]), .CK(CLK), .RN(RST), .Q(
        \sync_stages[0][0] ) );
endmodule


module FIFO_WR_Address_size3_ptr_size4 ( w_clk, w_rst_n, w_en, wq2_rptr, 
        w_full, w_addr, w_gray_ptr );
  input [3:0] wq2_rptr;
  output [2:0] w_addr;
  output [3:0] w_gray_ptr;
  input w_clk, w_rst_n, w_en;
  output w_full;
  wire   \w_ptr[3] , N3, N4, N5, N6, N10, n1, n2, n3, n5, n6, n9, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, \r57/carry[3] ,
         \r57/carry[2] , n4, n7, n8, n10;

  DFFRQX2M \w_ptr_reg[3]  ( .D(n19), .CK(w_clk), .RN(w_rst_n), .Q(\w_ptr[3] )
         );
  DFFRQX2M \w_ptr_reg[2]  ( .D(n21), .CK(w_clk), .RN(w_rst_n), .Q(w_addr[2])
         );
  DFFRQX2M \w_ptr_reg[1]  ( .D(n23), .CK(w_clk), .RN(w_rst_n), .Q(w_addr[1])
         );
  DFFRQX2M \w_ptr_reg[0]  ( .D(n22), .CK(w_clk), .RN(w_rst_n), .Q(w_addr[0])
         );
  DFFRQX2M \w_gray_ptr_reg_reg[0]  ( .D(n24), .CK(w_clk), .RN(w_rst_n), .Q(
        w_gray_ptr[0]) );
  DFFRQX2M \w_gray_ptr_reg_reg[1]  ( .D(n20), .CK(w_clk), .RN(w_rst_n), .Q(
        w_gray_ptr[1]) );
  DFFRQX2M \w_gray_ptr_reg_reg[3]  ( .D(n17), .CK(w_clk), .RN(w_rst_n), .Q(
        w_gray_ptr[3]) );
  DFFRQX2M \w_gray_ptr_reg_reg[2]  ( .D(n18), .CK(w_clk), .RN(w_rst_n), .Q(
        w_gray_ptr[2]) );
  INVX2M U3 ( .A(n2), .Y(n4) );
  INVX2M U4 ( .A(n1), .Y(w_full) );
  OAI222X1M U5 ( .A0(N4), .A1(n6), .B0(N5), .B1(n9), .C0(n4), .C1(n8), .Y(n20)
         );
  NAND2X2M U6 ( .A(w_en), .B(n1), .Y(n2) );
  NAND2X2M U7 ( .A(N4), .B(n4), .Y(n9) );
  NAND2X2M U8 ( .A(N5), .B(n4), .Y(n6) );
  NAND2X2M U9 ( .A(N6), .B(n4), .Y(n5) );
  NAND4X2M U10 ( .A(n13), .B(n14), .C(n15), .D(n16), .Y(n1) );
  XNOR2X2M U11 ( .A(w_gray_ptr[0]), .B(wq2_rptr[0]), .Y(n13) );
  CLKXOR2X2M U12 ( .A(wq2_rptr[3]), .B(w_gray_ptr[3]), .Y(n16) );
  CLKXOR2X2M U13 ( .A(wq2_rptr[2]), .B(w_gray_ptr[2]), .Y(n15) );
  CLKXOR2X2M U14 ( .A(n8), .B(wq2_rptr[1]), .Y(n14) );
  INVX2M U15 ( .A(w_gray_ptr[1]), .Y(n8) );
  OAI222X1M U16 ( .A0(N5), .A1(n5), .B0(N6), .B1(n6), .C0(n4), .C1(n10), .Y(
        n18) );
  INVX2M U17 ( .A(w_gray_ptr[2]), .Y(n10) );
  OAI2BB2X1M U18 ( .B0(n2), .B1(w_addr[0]), .A0N(w_addr[0]), .A1N(n2), .Y(n22)
         );
  OAI2BB1X2M U19 ( .A0N(w_addr[1]), .A1N(n2), .B0(n9), .Y(n23) );
  OAI2BB1X2M U20 ( .A0N(w_addr[2]), .A1N(n2), .B0(n6), .Y(n21) );
  OAI2BB1X2M U21 ( .A0N(\w_ptr[3] ), .A1N(n2), .B0(n5), .Y(n19) );
  AO21XLM U22 ( .A0(n2), .A1(w_gray_ptr[0]), .B0(n12), .Y(n24) );
  OAI32X1M U23 ( .A0(n2), .A1(N4), .A2(w_addr[0]), .B0(n9), .B1(N3), .Y(n12)
         );
  AO21XLM U24 ( .A0(n2), .A1(w_gray_ptr[3]), .B0(n3), .Y(n17) );
  OAI32X1M U25 ( .A0(n2), .A1(N6), .A2(n7), .B0(n5), .B1(N10), .Y(n3) );
  INVX2M U26 ( .A(N10), .Y(n7) );
  ADDHX1M U27 ( .A(\w_ptr[3] ), .B(\r57/carry[3] ), .CO(N10), .S(N6) );
  ADDHX1M U28 ( .A(w_addr[1]), .B(w_addr[0]), .CO(\r57/carry[2] ), .S(N4) );
  ADDHX1M U29 ( .A(w_addr[2]), .B(\r57/carry[2] ), .CO(\r57/carry[3] ), .S(N5)
         );
  CLKINVX1M U30 ( .A(w_addr[0]), .Y(N3) );
endmodule


module FIFO_RD_Address_size3_ptr_size4 ( r_clk, r_rst_n, r_en, rq2_wptr, 
        r_empty, r_addr, r_gray_ptr );
  input [3:0] rq2_wptr;
  output [2:0] r_addr;
  output [3:0] r_gray_ptr;
  input r_clk, r_rst_n, r_en;
  output r_empty;
  wire   \r_ptr[3] , N3, N4, N5, N6, N10, n2, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, \r57/carry[3] ,
         \r57/carry[2] , n1;

  DFFRQX2M \r_ptr_reg[3]  ( .D(n14), .CK(r_clk), .RN(r_rst_n), .Q(\r_ptr[3] )
         );
  DFFRQX2M \r_ptr_reg[0]  ( .D(n17), .CK(r_clk), .RN(r_rst_n), .Q(r_addr[0])
         );
  DFFRQX2M \r_gray_ptr_reg_reg[0]  ( .D(n19), .CK(r_clk), .RN(r_rst_n), .Q(
        r_gray_ptr[0]) );
  DFFRQX2M \r_gray_ptr_reg_reg[1]  ( .D(n15), .CK(r_clk), .RN(r_rst_n), .Q(
        r_gray_ptr[1]) );
  DFFRQX2M \r_gray_ptr_reg_reg[2]  ( .D(n13), .CK(r_clk), .RN(r_rst_n), .Q(
        r_gray_ptr[2]) );
  DFFRQX2M \r_gray_ptr_reg_reg[3]  ( .D(n12), .CK(r_clk), .RN(r_rst_n), .Q(
        r_gray_ptr[3]) );
  DFFRQX2M \r_ptr_reg[1]  ( .D(n18), .CK(r_clk), .RN(r_rst_n), .Q(r_addr[1])
         );
  DFFRQX2M \r_ptr_reg[2]  ( .D(n16), .CK(r_clk), .RN(r_rst_n), .Q(r_addr[2])
         );
  INVX2M U3 ( .A(n4), .Y(n1) );
  INVX2M U4 ( .A(n2), .Y(r_empty) );
  NAND2X2M U5 ( .A(r_en), .B(n2), .Y(n4) );
  XNOR2X2M U6 ( .A(r_gray_ptr[1]), .B(rq2_wptr[1]), .Y(n8) );
  NAND4X2M U7 ( .A(n8), .B(n9), .C(n10), .D(n11), .Y(n2) );
  XNOR2X2M U8 ( .A(r_gray_ptr[3]), .B(rq2_wptr[3]), .Y(n10) );
  XNOR2X2M U9 ( .A(r_gray_ptr[2]), .B(rq2_wptr[2]), .Y(n11) );
  XNOR2X2M U10 ( .A(r_gray_ptr[0]), .B(rq2_wptr[0]), .Y(n9) );
  OAI2BB2X1M U11 ( .B0(n3), .B1(n4), .A0N(n4), .A1N(r_gray_ptr[3]), .Y(n12) );
  XNOR2X2M U12 ( .A(N6), .B(N10), .Y(n3) );
  OAI2BB2X1M U13 ( .B0(n5), .B1(n4), .A0N(n4), .A1N(r_gray_ptr[2]), .Y(n13) );
  XNOR2X2M U14 ( .A(N5), .B(N6), .Y(n5) );
  OAI2BB2X1M U15 ( .B0(n6), .B1(n4), .A0N(n4), .A1N(r_gray_ptr[1]), .Y(n15) );
  XNOR2X2M U16 ( .A(N4), .B(N5), .Y(n6) );
  OAI2BB2X1M U17 ( .B0(n7), .B1(n4), .A0N(n4), .A1N(r_gray_ptr[0]), .Y(n19) );
  XNOR2X2M U18 ( .A(N3), .B(N4), .Y(n7) );
  AO22X1M U19 ( .A0(N6), .A1(n1), .B0(\r_ptr[3] ), .B1(n4), .Y(n14) );
  AO22X1M U20 ( .A0(n1), .A1(N5), .B0(r_addr[2]), .B1(n4), .Y(n16) );
  AO22X1M U21 ( .A0(n1), .A1(N4), .B0(r_addr[1]), .B1(n4), .Y(n18) );
  AO22X1M U22 ( .A0(n1), .A1(N3), .B0(r_addr[0]), .B1(n4), .Y(n17) );
  ADDHX1M U23 ( .A(\r_ptr[3] ), .B(\r57/carry[3] ), .CO(N10), .S(N6) );
  ADDHX1M U24 ( .A(r_addr[2]), .B(\r57/carry[2] ), .CO(\r57/carry[3] ), .S(N5)
         );
  ADDHX1M U25 ( .A(r_addr[1]), .B(r_addr[0]), .CO(\r57/carry[2] ), .S(N4) );
  CLKINVX1M U26 ( .A(r_addr[0]), .Y(N3) );
endmodule


module FIFO_MEM_CNTRL_DATA_WIDTH8_Address_size3 ( w_clk, w_en, w_rst_n, w_full, 
        w_addr, w_data, r_addr, r_data );
  input [2:0] w_addr;
  input [7:0] w_data;
  input [2:0] r_addr;
  output [7:0] r_data;
  input w_clk, w_en, w_rst_n, w_full;
  wire   N10, N11, N12, \Mem[7][7] , \Mem[7][6] , \Mem[7][5] , \Mem[7][4] ,
         \Mem[7][3] , \Mem[7][2] , \Mem[7][1] , \Mem[7][0] , \Mem[6][7] ,
         \Mem[6][6] , \Mem[6][5] , \Mem[6][4] , \Mem[6][3] , \Mem[6][2] ,
         \Mem[6][1] , \Mem[6][0] , \Mem[5][7] , \Mem[5][6] , \Mem[5][5] ,
         \Mem[5][4] , \Mem[5][3] , \Mem[5][2] , \Mem[5][1] , \Mem[5][0] ,
         \Mem[4][7] , \Mem[4][6] , \Mem[4][5] , \Mem[4][4] , \Mem[4][3] ,
         \Mem[4][2] , \Mem[4][1] , \Mem[4][0] , \Mem[3][7] , \Mem[3][6] ,
         \Mem[3][5] , \Mem[3][4] , \Mem[3][3] , \Mem[3][2] , \Mem[3][1] ,
         \Mem[3][0] , \Mem[2][7] , \Mem[2][6] , \Mem[2][5] , \Mem[2][4] ,
         \Mem[2][3] , \Mem[2][2] , \Mem[2][1] , \Mem[2][0] , \Mem[1][7] ,
         \Mem[1][6] , \Mem[1][5] , \Mem[1][4] , \Mem[1][3] , \Mem[1][2] ,
         \Mem[1][1] , \Mem[1][0] , \Mem[0][7] , \Mem[0][6] , \Mem[0][5] ,
         \Mem[0][4] , \Mem[0][3] , \Mem[0][2] , \Mem[0][1] , \Mem[0][0] , n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133;
  assign N10 = r_addr[0];
  assign N11 = r_addr[1];
  assign N12 = r_addr[2];

  DFFRQX2M \Mem_reg[1][7]  ( .D(n37), .CK(w_clk), .RN(n118), .Q(\Mem[1][7] )
         );
  DFFRQX2M \Mem_reg[1][6]  ( .D(n36), .CK(w_clk), .RN(n118), .Q(\Mem[1][6] )
         );
  DFFRQX2M \Mem_reg[1][5]  ( .D(n35), .CK(w_clk), .RN(n118), .Q(\Mem[1][5] )
         );
  DFFRQX2M \Mem_reg[1][4]  ( .D(n34), .CK(w_clk), .RN(n117), .Q(\Mem[1][4] )
         );
  DFFRQX2M \Mem_reg[1][3]  ( .D(n33), .CK(w_clk), .RN(n117), .Q(\Mem[1][3] )
         );
  DFFRQX2M \Mem_reg[1][2]  ( .D(n32), .CK(w_clk), .RN(n117), .Q(\Mem[1][2] )
         );
  DFFRQX2M \Mem_reg[1][1]  ( .D(n31), .CK(w_clk), .RN(n117), .Q(\Mem[1][1] )
         );
  DFFRQX2M \Mem_reg[1][0]  ( .D(n30), .CK(w_clk), .RN(n117), .Q(\Mem[1][0] )
         );
  DFFRQX2M \Mem_reg[0][7]  ( .D(n29), .CK(w_clk), .RN(n117), .Q(\Mem[0][7] )
         );
  DFFRQX2M \Mem_reg[0][6]  ( .D(n28), .CK(w_clk), .RN(n117), .Q(\Mem[0][6] )
         );
  DFFRQX2M \Mem_reg[0][5]  ( .D(n27), .CK(w_clk), .RN(n117), .Q(\Mem[0][5] )
         );
  DFFRQX2M \Mem_reg[0][4]  ( .D(n26), .CK(w_clk), .RN(n117), .Q(\Mem[0][4] )
         );
  DFFRQX2M \Mem_reg[0][3]  ( .D(n25), .CK(w_clk), .RN(n117), .Q(\Mem[0][3] )
         );
  DFFRQX2M \Mem_reg[0][2]  ( .D(n24), .CK(w_clk), .RN(n117), .Q(\Mem[0][2] )
         );
  DFFRQX2M \Mem_reg[0][1]  ( .D(n23), .CK(w_clk), .RN(n117), .Q(\Mem[0][1] )
         );
  DFFRQX2M \Mem_reg[0][0]  ( .D(n22), .CK(w_clk), .RN(n117), .Q(\Mem[0][0] )
         );
  DFFRQX2M \Mem_reg[5][7]  ( .D(n69), .CK(w_clk), .RN(n120), .Q(\Mem[5][7] )
         );
  DFFRQX2M \Mem_reg[5][6]  ( .D(n68), .CK(w_clk), .RN(n120), .Q(\Mem[5][6] )
         );
  DFFRQX2M \Mem_reg[5][5]  ( .D(n67), .CK(w_clk), .RN(n120), .Q(\Mem[5][5] )
         );
  DFFRQX2M \Mem_reg[5][4]  ( .D(n66), .CK(w_clk), .RN(n120), .Q(\Mem[5][4] )
         );
  DFFRQX2M \Mem_reg[5][3]  ( .D(n65), .CK(w_clk), .RN(n120), .Q(\Mem[5][3] )
         );
  DFFRQX2M \Mem_reg[5][2]  ( .D(n64), .CK(w_clk), .RN(n120), .Q(\Mem[5][2] )
         );
  DFFRQX2M \Mem_reg[5][1]  ( .D(n63), .CK(w_clk), .RN(n120), .Q(\Mem[5][1] )
         );
  DFFRQX2M \Mem_reg[5][0]  ( .D(n62), .CK(w_clk), .RN(n120), .Q(\Mem[5][0] )
         );
  DFFRQX2M \Mem_reg[4][7]  ( .D(n61), .CK(w_clk), .RN(n120), .Q(\Mem[4][7] )
         );
  DFFRQX2M \Mem_reg[4][6]  ( .D(n60), .CK(w_clk), .RN(n119), .Q(\Mem[4][6] )
         );
  DFFRQX2M \Mem_reg[4][5]  ( .D(n59), .CK(w_clk), .RN(n119), .Q(\Mem[4][5] )
         );
  DFFRQX2M \Mem_reg[4][4]  ( .D(n58), .CK(w_clk), .RN(n119), .Q(\Mem[4][4] )
         );
  DFFRQX2M \Mem_reg[4][3]  ( .D(n57), .CK(w_clk), .RN(n119), .Q(\Mem[4][3] )
         );
  DFFRQX2M \Mem_reg[4][2]  ( .D(n56), .CK(w_clk), .RN(n119), .Q(\Mem[4][2] )
         );
  DFFRQX2M \Mem_reg[4][1]  ( .D(n55), .CK(w_clk), .RN(n119), .Q(\Mem[4][1] )
         );
  DFFRQX2M \Mem_reg[4][0]  ( .D(n54), .CK(w_clk), .RN(n119), .Q(\Mem[4][0] )
         );
  DFFRQX2M \Mem_reg[7][7]  ( .D(n85), .CK(w_clk), .RN(n121), .Q(\Mem[7][7] )
         );
  DFFRQX2M \Mem_reg[7][6]  ( .D(n84), .CK(w_clk), .RN(n121), .Q(\Mem[7][6] )
         );
  DFFRQX2M \Mem_reg[7][5]  ( .D(n83), .CK(w_clk), .RN(n121), .Q(\Mem[7][5] )
         );
  DFFRQX2M \Mem_reg[7][4]  ( .D(n82), .CK(w_clk), .RN(n121), .Q(\Mem[7][4] )
         );
  DFFRQX2M \Mem_reg[7][3]  ( .D(n81), .CK(w_clk), .RN(n121), .Q(\Mem[7][3] )
         );
  DFFRQX2M \Mem_reg[7][2]  ( .D(n80), .CK(w_clk), .RN(n121), .Q(\Mem[7][2] )
         );
  DFFRQX2M \Mem_reg[7][1]  ( .D(n79), .CK(w_clk), .RN(n121), .Q(\Mem[7][1] )
         );
  DFFRQX2M \Mem_reg[7][0]  ( .D(n78), .CK(w_clk), .RN(n121), .Q(\Mem[7][0] )
         );
  DFFRQX2M \Mem_reg[6][7]  ( .D(n77), .CK(w_clk), .RN(n121), .Q(\Mem[6][7] )
         );
  DFFRQX2M \Mem_reg[6][6]  ( .D(n76), .CK(w_clk), .RN(n121), .Q(\Mem[6][6] )
         );
  DFFRQX2M \Mem_reg[6][5]  ( .D(n75), .CK(w_clk), .RN(n121), .Q(\Mem[6][5] )
         );
  DFFRQX2M \Mem_reg[6][4]  ( .D(n74), .CK(w_clk), .RN(n121), .Q(\Mem[6][4] )
         );
  DFFRQX2M \Mem_reg[6][3]  ( .D(n73), .CK(w_clk), .RN(n120), .Q(\Mem[6][3] )
         );
  DFFRQX2M \Mem_reg[6][2]  ( .D(n72), .CK(w_clk), .RN(n120), .Q(\Mem[6][2] )
         );
  DFFRQX2M \Mem_reg[6][1]  ( .D(n71), .CK(w_clk), .RN(n120), .Q(\Mem[6][1] )
         );
  DFFRQX2M \Mem_reg[6][0]  ( .D(n70), .CK(w_clk), .RN(n120), .Q(\Mem[6][0] )
         );
  DFFRQX2M \Mem_reg[3][7]  ( .D(n53), .CK(w_clk), .RN(n119), .Q(\Mem[3][7] )
         );
  DFFRQX2M \Mem_reg[3][6]  ( .D(n52), .CK(w_clk), .RN(n119), .Q(\Mem[3][6] )
         );
  DFFRQX2M \Mem_reg[3][5]  ( .D(n51), .CK(w_clk), .RN(n119), .Q(\Mem[3][5] )
         );
  DFFRQX2M \Mem_reg[3][4]  ( .D(n50), .CK(w_clk), .RN(n119), .Q(\Mem[3][4] )
         );
  DFFRQX2M \Mem_reg[3][3]  ( .D(n49), .CK(w_clk), .RN(n119), .Q(\Mem[3][3] )
         );
  DFFRQX2M \Mem_reg[3][2]  ( .D(n48), .CK(w_clk), .RN(n119), .Q(\Mem[3][2] )
         );
  DFFRQX2M \Mem_reg[3][1]  ( .D(n47), .CK(w_clk), .RN(n118), .Q(\Mem[3][1] )
         );
  DFFRQX2M \Mem_reg[3][0]  ( .D(n46), .CK(w_clk), .RN(n118), .Q(\Mem[3][0] )
         );
  DFFRQX2M \Mem_reg[2][7]  ( .D(n45), .CK(w_clk), .RN(n118), .Q(\Mem[2][7] )
         );
  DFFRQX2M \Mem_reg[2][6]  ( .D(n44), .CK(w_clk), .RN(n118), .Q(\Mem[2][6] )
         );
  DFFRQX2M \Mem_reg[2][5]  ( .D(n43), .CK(w_clk), .RN(n118), .Q(\Mem[2][5] )
         );
  DFFRQX2M \Mem_reg[2][4]  ( .D(n42), .CK(w_clk), .RN(n118), .Q(\Mem[2][4] )
         );
  DFFRQX2M \Mem_reg[2][3]  ( .D(n41), .CK(w_clk), .RN(n118), .Q(\Mem[2][3] )
         );
  DFFRQX2M \Mem_reg[2][2]  ( .D(n40), .CK(w_clk), .RN(n118), .Q(\Mem[2][2] )
         );
  DFFRQX2M \Mem_reg[2][1]  ( .D(n39), .CK(w_clk), .RN(n118), .Q(\Mem[2][1] )
         );
  DFFRQX2M \Mem_reg[2][0]  ( .D(n38), .CK(w_clk), .RN(n118), .Q(\Mem[2][0] )
         );
  NOR2BX2M U2 ( .AN(n16), .B(w_addr[2]), .Y(n12) );
  BUFX2M U3 ( .A(n19), .Y(n123) );
  BUFX2M U4 ( .A(n20), .Y(n122) );
  BUFX2M U5 ( .A(n115), .Y(n117) );
  BUFX2M U6 ( .A(n115), .Y(n118) );
  BUFX2M U7 ( .A(n115), .Y(n119) );
  BUFX2M U8 ( .A(n116), .Y(n120) );
  BUFX2M U9 ( .A(n116), .Y(n121) );
  NOR2BX2M U10 ( .AN(w_en), .B(w_full), .Y(n16) );
  BUFX2M U11 ( .A(w_rst_n), .Y(n115) );
  BUFX2M U12 ( .A(w_rst_n), .Y(n116) );
  NAND3X2M U13 ( .A(n133), .B(n132), .C(n18), .Y(n17) );
  NAND3X2M U14 ( .A(n133), .B(n132), .C(n12), .Y(n11) );
  NOR2X2M U15 ( .A(n112), .B(n114), .Y(n108) );
  NAND3X2M U16 ( .A(n12), .B(n132), .C(w_addr[0]), .Y(n13) );
  NAND3X2M U17 ( .A(n12), .B(n133), .C(w_addr[1]), .Y(n14) );
  NAND3X2M U18 ( .A(w_addr[0]), .B(n12), .C(w_addr[1]), .Y(n15) );
  NAND3X2M U19 ( .A(w_addr[1]), .B(w_addr[0]), .C(n18), .Y(n21) );
  OAI2BB2X1M U20 ( .B0(n11), .B1(n131), .A0N(\Mem[0][0] ), .A1N(n11), .Y(n22)
         );
  OAI2BB2X1M U21 ( .B0(n11), .B1(n130), .A0N(\Mem[0][1] ), .A1N(n11), .Y(n23)
         );
  OAI2BB2X1M U22 ( .B0(n11), .B1(n129), .A0N(\Mem[0][2] ), .A1N(n11), .Y(n24)
         );
  OAI2BB2X1M U23 ( .B0(n11), .B1(n128), .A0N(\Mem[0][3] ), .A1N(n11), .Y(n25)
         );
  OAI2BB2X1M U24 ( .B0(n11), .B1(n127), .A0N(\Mem[0][4] ), .A1N(n11), .Y(n26)
         );
  OAI2BB2X1M U25 ( .B0(n11), .B1(n126), .A0N(\Mem[0][5] ), .A1N(n11), .Y(n27)
         );
  OAI2BB2X1M U26 ( .B0(n11), .B1(n125), .A0N(\Mem[0][6] ), .A1N(n11), .Y(n28)
         );
  OAI2BB2X1M U27 ( .B0(n11), .B1(n124), .A0N(\Mem[0][7] ), .A1N(n11), .Y(n29)
         );
  OAI2BB2X1M U28 ( .B0(n131), .B1(n15), .A0N(\Mem[3][0] ), .A1N(n15), .Y(n46)
         );
  OAI2BB2X1M U29 ( .B0(n130), .B1(n15), .A0N(\Mem[3][1] ), .A1N(n15), .Y(n47)
         );
  OAI2BB2X1M U30 ( .B0(n129), .B1(n15), .A0N(\Mem[3][2] ), .A1N(n15), .Y(n48)
         );
  OAI2BB2X1M U31 ( .B0(n128), .B1(n15), .A0N(\Mem[3][3] ), .A1N(n15), .Y(n49)
         );
  OAI2BB2X1M U32 ( .B0(n127), .B1(n15), .A0N(\Mem[3][4] ), .A1N(n15), .Y(n50)
         );
  OAI2BB2X1M U33 ( .B0(n126), .B1(n15), .A0N(\Mem[3][5] ), .A1N(n15), .Y(n51)
         );
  OAI2BB2X1M U34 ( .B0(n125), .B1(n15), .A0N(\Mem[3][6] ), .A1N(n15), .Y(n52)
         );
  OAI2BB2X1M U35 ( .B0(n124), .B1(n15), .A0N(\Mem[3][7] ), .A1N(n15), .Y(n53)
         );
  OAI2BB2X1M U36 ( .B0(n131), .B1(n21), .A0N(\Mem[7][0] ), .A1N(n21), .Y(n78)
         );
  OAI2BB2X1M U37 ( .B0(n130), .B1(n21), .A0N(\Mem[7][1] ), .A1N(n21), .Y(n79)
         );
  OAI2BB2X1M U38 ( .B0(n129), .B1(n21), .A0N(\Mem[7][2] ), .A1N(n21), .Y(n80)
         );
  OAI2BB2X1M U39 ( .B0(n128), .B1(n21), .A0N(\Mem[7][3] ), .A1N(n21), .Y(n81)
         );
  OAI2BB2X1M U40 ( .B0(n127), .B1(n21), .A0N(\Mem[7][4] ), .A1N(n21), .Y(n82)
         );
  OAI2BB2X1M U41 ( .B0(n126), .B1(n21), .A0N(\Mem[7][5] ), .A1N(n21), .Y(n83)
         );
  OAI2BB2X1M U42 ( .B0(n125), .B1(n21), .A0N(\Mem[7][6] ), .A1N(n21), .Y(n84)
         );
  OAI2BB2X1M U43 ( .B0(n124), .B1(n21), .A0N(\Mem[7][7] ), .A1N(n21), .Y(n85)
         );
  OAI2BB2X1M U44 ( .B0(n131), .B1(n13), .A0N(\Mem[1][0] ), .A1N(n13), .Y(n30)
         );
  OAI2BB2X1M U45 ( .B0(n130), .B1(n13), .A0N(\Mem[1][1] ), .A1N(n13), .Y(n31)
         );
  OAI2BB2X1M U46 ( .B0(n129), .B1(n13), .A0N(\Mem[1][2] ), .A1N(n13), .Y(n32)
         );
  OAI2BB2X1M U47 ( .B0(n128), .B1(n13), .A0N(\Mem[1][3] ), .A1N(n13), .Y(n33)
         );
  OAI2BB2X1M U48 ( .B0(n127), .B1(n13), .A0N(\Mem[1][4] ), .A1N(n13), .Y(n34)
         );
  OAI2BB2X1M U49 ( .B0(n126), .B1(n13), .A0N(\Mem[1][5] ), .A1N(n13), .Y(n35)
         );
  OAI2BB2X1M U50 ( .B0(n125), .B1(n13), .A0N(\Mem[1][6] ), .A1N(n13), .Y(n36)
         );
  OAI2BB2X1M U51 ( .B0(n124), .B1(n13), .A0N(\Mem[1][7] ), .A1N(n13), .Y(n37)
         );
  OAI2BB2X1M U52 ( .B0(n131), .B1(n14), .A0N(\Mem[2][0] ), .A1N(n14), .Y(n38)
         );
  OAI2BB2X1M U53 ( .B0(n130), .B1(n14), .A0N(\Mem[2][1] ), .A1N(n14), .Y(n39)
         );
  OAI2BB2X1M U54 ( .B0(n129), .B1(n14), .A0N(\Mem[2][2] ), .A1N(n14), .Y(n40)
         );
  OAI2BB2X1M U55 ( .B0(n128), .B1(n14), .A0N(\Mem[2][3] ), .A1N(n14), .Y(n41)
         );
  OAI2BB2X1M U56 ( .B0(n127), .B1(n14), .A0N(\Mem[2][4] ), .A1N(n14), .Y(n42)
         );
  OAI2BB2X1M U57 ( .B0(n126), .B1(n14), .A0N(\Mem[2][5] ), .A1N(n14), .Y(n43)
         );
  OAI2BB2X1M U58 ( .B0(n125), .B1(n14), .A0N(\Mem[2][6] ), .A1N(n14), .Y(n44)
         );
  OAI2BB2X1M U59 ( .B0(n124), .B1(n14), .A0N(\Mem[2][7] ), .A1N(n14), .Y(n45)
         );
  OAI2BB2X1M U60 ( .B0(n131), .B1(n17), .A0N(\Mem[4][0] ), .A1N(n17), .Y(n54)
         );
  OAI2BB2X1M U61 ( .B0(n130), .B1(n17), .A0N(\Mem[4][1] ), .A1N(n17), .Y(n55)
         );
  OAI2BB2X1M U62 ( .B0(n129), .B1(n17), .A0N(\Mem[4][2] ), .A1N(n17), .Y(n56)
         );
  OAI2BB2X1M U63 ( .B0(n128), .B1(n17), .A0N(\Mem[4][3] ), .A1N(n17), .Y(n57)
         );
  OAI2BB2X1M U64 ( .B0(n127), .B1(n17), .A0N(\Mem[4][4] ), .A1N(n17), .Y(n58)
         );
  OAI2BB2X1M U65 ( .B0(n126), .B1(n17), .A0N(\Mem[4][5] ), .A1N(n17), .Y(n59)
         );
  OAI2BB2X1M U66 ( .B0(n125), .B1(n17), .A0N(\Mem[4][6] ), .A1N(n17), .Y(n60)
         );
  OAI2BB2X1M U67 ( .B0(n124), .B1(n17), .A0N(\Mem[4][7] ), .A1N(n17), .Y(n61)
         );
  OAI2BB2X1M U68 ( .B0(n131), .B1(n123), .A0N(\Mem[5][0] ), .A1N(n123), .Y(n62) );
  OAI2BB2X1M U69 ( .B0(n130), .B1(n123), .A0N(\Mem[5][1] ), .A1N(n123), .Y(n63) );
  OAI2BB2X1M U70 ( .B0(n129), .B1(n123), .A0N(\Mem[5][2] ), .A1N(n123), .Y(n64) );
  OAI2BB2X1M U71 ( .B0(n128), .B1(n123), .A0N(\Mem[5][3] ), .A1N(n123), .Y(n65) );
  OAI2BB2X1M U72 ( .B0(n127), .B1(n123), .A0N(\Mem[5][4] ), .A1N(n123), .Y(n66) );
  OAI2BB2X1M U73 ( .B0(n126), .B1(n123), .A0N(\Mem[5][5] ), .A1N(n123), .Y(n67) );
  OAI2BB2X1M U74 ( .B0(n125), .B1(n123), .A0N(\Mem[5][6] ), .A1N(n123), .Y(n68) );
  OAI2BB2X1M U75 ( .B0(n124), .B1(n123), .A0N(\Mem[5][7] ), .A1N(n123), .Y(n69) );
  OAI2BB2X1M U76 ( .B0(n131), .B1(n122), .A0N(\Mem[6][0] ), .A1N(n122), .Y(n70) );
  OAI2BB2X1M U77 ( .B0(n130), .B1(n122), .A0N(\Mem[6][1] ), .A1N(n122), .Y(n71) );
  OAI2BB2X1M U78 ( .B0(n129), .B1(n122), .A0N(\Mem[6][2] ), .A1N(n122), .Y(n72) );
  OAI2BB2X1M U79 ( .B0(n128), .B1(n122), .A0N(\Mem[6][3] ), .A1N(n122), .Y(n73) );
  OAI2BB2X1M U80 ( .B0(n127), .B1(n122), .A0N(\Mem[6][4] ), .A1N(n122), .Y(n74) );
  OAI2BB2X1M U81 ( .B0(n126), .B1(n122), .A0N(\Mem[6][5] ), .A1N(n122), .Y(n75) );
  OAI2BB2X1M U82 ( .B0(n125), .B1(n122), .A0N(\Mem[6][6] ), .A1N(n122), .Y(n76) );
  OAI2BB2X1M U83 ( .B0(n124), .B1(n122), .A0N(\Mem[6][7] ), .A1N(n122), .Y(n77) );
  AND2X2M U84 ( .A(w_addr[2]), .B(n16), .Y(n18) );
  NAND3X2M U85 ( .A(w_addr[0]), .B(n132), .C(n18), .Y(n19) );
  NAND3X2M U86 ( .A(w_addr[1]), .B(n133), .C(n18), .Y(n20) );
  INVX2M U87 ( .A(w_data[0]), .Y(n131) );
  INVX2M U88 ( .A(w_data[1]), .Y(n130) );
  INVX2M U89 ( .A(w_data[2]), .Y(n129) );
  INVX2M U90 ( .A(w_data[3]), .Y(n128) );
  INVX2M U91 ( .A(w_data[4]), .Y(n127) );
  INVX2M U92 ( .A(w_data[5]), .Y(n126) );
  INVX2M U93 ( .A(w_data[6]), .Y(n125) );
  INVX2M U94 ( .A(w_data[7]), .Y(n124) );
  INVX2M U95 ( .A(w_addr[0]), .Y(n133) );
  INVX2M U96 ( .A(w_addr[1]), .Y(n132) );
  NOR2X2M U97 ( .A(N11), .B(N12), .Y(n105) );
  NOR2X2M U98 ( .A(n114), .B(N12), .Y(n106) );
  INVX2M U99 ( .A(N11), .Y(n114) );
  NOR2X2M U100 ( .A(n112), .B(N11), .Y(n109) );
  INVX2M U101 ( .A(N12), .Y(n112) );
  INVX2M U102 ( .A(N10), .Y(n113) );
  AO22X1M U103 ( .A0(\Mem[3][0] ), .A1(n106), .B0(\Mem[1][0] ), .B1(n105), .Y(
        n1) );
  AOI221XLM U104 ( .A0(\Mem[5][0] ), .A1(n109), .B0(\Mem[7][0] ), .B1(n108), 
        .C0(n1), .Y(n4) );
  AO22X1M U105 ( .A0(\Mem[2][0] ), .A1(n106), .B0(\Mem[0][0] ), .B1(n105), .Y(
        n2) );
  AOI221XLM U106 ( .A0(\Mem[4][0] ), .A1(n109), .B0(\Mem[6][0] ), .B1(n108), 
        .C0(n2), .Y(n3) );
  OAI22X1M U107 ( .A0(n113), .A1(n4), .B0(N10), .B1(n3), .Y(r_data[0]) );
  AO22X1M U108 ( .A0(\Mem[3][1] ), .A1(n106), .B0(\Mem[1][1] ), .B1(n105), .Y(
        n5) );
  AOI221XLM U109 ( .A0(\Mem[5][1] ), .A1(n109), .B0(\Mem[7][1] ), .B1(n108), 
        .C0(n5), .Y(n8) );
  AO22X1M U110 ( .A0(\Mem[2][1] ), .A1(n106), .B0(\Mem[0][1] ), .B1(n105), .Y(
        n6) );
  AOI221XLM U111 ( .A0(\Mem[4][1] ), .A1(n109), .B0(\Mem[6][1] ), .B1(n108), 
        .C0(n6), .Y(n7) );
  OAI22X1M U112 ( .A0(n113), .A1(n8), .B0(N10), .B1(n7), .Y(r_data[1]) );
  AO22X1M U113 ( .A0(\Mem[3][2] ), .A1(n106), .B0(\Mem[1][2] ), .B1(n105), .Y(
        n9) );
  AOI221XLM U114 ( .A0(\Mem[5][2] ), .A1(n109), .B0(\Mem[7][2] ), .B1(n108), 
        .C0(n9), .Y(n87) );
  AO22X1M U115 ( .A0(\Mem[2][2] ), .A1(n106), .B0(\Mem[0][2] ), .B1(n105), .Y(
        n10) );
  AOI221XLM U116 ( .A0(\Mem[4][2] ), .A1(n109), .B0(\Mem[6][2] ), .B1(n108), 
        .C0(n10), .Y(n86) );
  OAI22X1M U117 ( .A0(n113), .A1(n87), .B0(N10), .B1(n86), .Y(r_data[2]) );
  AO22X1M U118 ( .A0(\Mem[3][3] ), .A1(n106), .B0(\Mem[1][3] ), .B1(n105), .Y(
        n88) );
  AOI221XLM U119 ( .A0(\Mem[5][3] ), .A1(n109), .B0(\Mem[7][3] ), .B1(n108), 
        .C0(n88), .Y(n91) );
  AO22X1M U120 ( .A0(\Mem[2][3] ), .A1(n106), .B0(\Mem[0][3] ), .B1(n105), .Y(
        n89) );
  AOI221XLM U121 ( .A0(\Mem[4][3] ), .A1(n109), .B0(\Mem[6][3] ), .B1(n108), 
        .C0(n89), .Y(n90) );
  OAI22X1M U122 ( .A0(n113), .A1(n91), .B0(N10), .B1(n90), .Y(r_data[3]) );
  AO22X1M U123 ( .A0(\Mem[3][4] ), .A1(n106), .B0(\Mem[1][4] ), .B1(n105), .Y(
        n92) );
  AOI221XLM U124 ( .A0(\Mem[5][4] ), .A1(n109), .B0(\Mem[7][4] ), .B1(n108), 
        .C0(n92), .Y(n95) );
  AO22X1M U125 ( .A0(\Mem[2][4] ), .A1(n106), .B0(\Mem[0][4] ), .B1(n105), .Y(
        n93) );
  AOI221XLM U126 ( .A0(\Mem[4][4] ), .A1(n109), .B0(\Mem[6][4] ), .B1(n108), 
        .C0(n93), .Y(n94) );
  OAI22X1M U127 ( .A0(n113), .A1(n95), .B0(N10), .B1(n94), .Y(r_data[4]) );
  AO22X1M U128 ( .A0(\Mem[3][5] ), .A1(n106), .B0(\Mem[1][5] ), .B1(n105), .Y(
        n96) );
  AOI221XLM U129 ( .A0(\Mem[5][5] ), .A1(n109), .B0(\Mem[7][5] ), .B1(n108), 
        .C0(n96), .Y(n99) );
  AO22X1M U130 ( .A0(\Mem[2][5] ), .A1(n106), .B0(\Mem[0][5] ), .B1(n105), .Y(
        n97) );
  AOI221XLM U131 ( .A0(\Mem[4][5] ), .A1(n109), .B0(\Mem[6][5] ), .B1(n108), 
        .C0(n97), .Y(n98) );
  OAI22X1M U132 ( .A0(n113), .A1(n99), .B0(N10), .B1(n98), .Y(r_data[5]) );
  AO22X1M U133 ( .A0(\Mem[3][6] ), .A1(n106), .B0(\Mem[1][6] ), .B1(n105), .Y(
        n100) );
  AOI221XLM U134 ( .A0(\Mem[5][6] ), .A1(n109), .B0(\Mem[7][6] ), .B1(n108), 
        .C0(n100), .Y(n103) );
  AO22X1M U135 ( .A0(\Mem[2][6] ), .A1(n106), .B0(\Mem[0][6] ), .B1(n105), .Y(
        n101) );
  AOI221XLM U136 ( .A0(\Mem[4][6] ), .A1(n109), .B0(\Mem[6][6] ), .B1(n108), 
        .C0(n101), .Y(n102) );
  OAI22X1M U137 ( .A0(n113), .A1(n103), .B0(N10), .B1(n102), .Y(r_data[6]) );
  AO22X1M U138 ( .A0(\Mem[3][7] ), .A1(n106), .B0(\Mem[1][7] ), .B1(n105), .Y(
        n104) );
  AOI221XLM U139 ( .A0(\Mem[5][7] ), .A1(n109), .B0(\Mem[7][7] ), .B1(n108), 
        .C0(n104), .Y(n111) );
  AO22X1M U140 ( .A0(\Mem[2][7] ), .A1(n106), .B0(\Mem[0][7] ), .B1(n105), .Y(
        n107) );
  AOI221XLM U141 ( .A0(\Mem[4][7] ), .A1(n109), .B0(\Mem[6][7] ), .B1(n108), 
        .C0(n107), .Y(n110) );
  OAI22X1M U142 ( .A0(n111), .A1(n113), .B0(N10), .B1(n110), .Y(r_data[7]) );
endmodule


module ASYNC_FIFO_TOP_DATA_WIDTH8_ptr_size4_Address_size3_NUM_STAGES2 ( W_CLK, 
        W_RST, W_INC, R_CLK, R_RST, R_INC, WR_DATA, RD_DATA, FULL, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output FULL, EMPTY;
  wire   n1, n2;
  wire   [3:0] r_ptr;
  wire   [3:0] wq2_rptr;
  wire   [3:0] w_ptr;
  wire   [3:0] rq2_wptr;
  wire   [2:0] w_addr;
  wire   [2:0] r_addr;

  DF_SYNC_NUM_STAGES2_ptr_size4_1 sync_r2w ( .CLK(W_CLK), .RST(n1), 
        .Async_ptr(r_ptr), .Sync_ptr(wq2_rptr) );
  DF_SYNC_NUM_STAGES2_ptr_size4_0 sync_w2r ( .CLK(R_CLK), .RST(R_RST), 
        .Async_ptr(w_ptr), .Sync_ptr(rq2_wptr) );
  FIFO_WR_Address_size3_ptr_size4 fifo_wr_inst ( .w_clk(W_CLK), .w_rst_n(n1), 
        .w_en(W_INC), .wq2_rptr(wq2_rptr), .w_full(FULL), .w_addr(w_addr), 
        .w_gray_ptr(w_ptr) );
  FIFO_RD_Address_size3_ptr_size4 fifo_rd_inst ( .r_clk(R_CLK), .r_rst_n(R_RST), .r_en(R_INC), .rq2_wptr(rq2_wptr), .r_empty(EMPTY), .r_addr(r_addr), 
        .r_gray_ptr(r_ptr) );
  FIFO_MEM_CNTRL_DATA_WIDTH8_Address_size3 fifo_mem_inst ( .w_clk(W_CLK), 
        .w_en(W_INC), .w_rst_n(n1), .w_full(FULL), .w_addr(w_addr), .w_data(
        WR_DATA), .r_addr(r_addr), .r_data(RD_DATA) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
endmodule


module PULSE_GEN ( RST, CLK, LVL_SIG, PULSE_SIG );
  input RST, CLK, LVL_SIG;
  output PULSE_SIG;
  wire   ff_1;

  DFFRQX2M ff_1_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(ff_1) );
  NOR2BX2M U3 ( .AN(LVL_SIG), .B(ff_1), .Y(PULSE_SIG) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 ( dest_clk, dest_rst, unsync_bus, 
        bus_enable, sync_bus, enable_pulse );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input dest_clk, dest_rst, bus_enable;
  output enable_pulse;
  wire   pulse_gen_ff, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [1:0] sync_stages;

  DFFRQX2M pulse_gen_ff_reg ( .D(sync_stages[1]), .CK(dest_clk), .RN(dest_rst), 
        .Q(pulse_gen_ff) );
  DFFRQX2M \sync_stages_reg[1]  ( .D(sync_stages[0]), .CK(dest_clk), .RN(
        dest_rst), .Q(sync_stages[1]) );
  DFFRQX2M \sync_bus_reg[7]  ( .D(n9), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[7]) );
  DFFRQX2M \sync_bus_reg[5]  ( .D(n7), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[5]) );
  DFFRQX2M \sync_bus_reg[4]  ( .D(n6), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[4]) );
  DFFRQX2M \sync_bus_reg[6]  ( .D(n8), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[6]) );
  DFFRQX2M \sync_bus_reg[1]  ( .D(n3), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[1]) );
  DFFRQX2M \sync_bus_reg[3]  ( .D(n5), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[3]) );
  DFFRQX2M \sync_bus_reg[2]  ( .D(n4), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[2]) );
  DFFRQX2M \sync_bus_reg[0]  ( .D(n2), .CK(dest_clk), .RN(dest_rst), .Q(
        sync_bus[0]) );
  DFFRQX2M enable_pulse_reg ( .D(n10), .CK(dest_clk), .RN(dest_rst), .Q(
        enable_pulse) );
  DFFRQX2M \sync_stages_reg[0]  ( .D(bus_enable), .CK(dest_clk), .RN(dest_rst), 
        .Q(sync_stages[0]) );
  INVX2M U3 ( .A(n1), .Y(n10) );
  NAND2BX2M U4 ( .AN(pulse_gen_ff), .B(sync_stages[1]), .Y(n1) );
  AO22X1M U5 ( .A0(unsync_bus[0]), .A1(n10), .B0(sync_bus[0]), .B1(n1), .Y(n2)
         );
  AO22X1M U6 ( .A0(unsync_bus[1]), .A1(n10), .B0(sync_bus[1]), .B1(n1), .Y(n3)
         );
  AO22X1M U7 ( .A0(unsync_bus[2]), .A1(n10), .B0(sync_bus[2]), .B1(n1), .Y(n4)
         );
  AO22X1M U8 ( .A0(unsync_bus[3]), .A1(n10), .B0(sync_bus[3]), .B1(n1), .Y(n5)
         );
  AO22X1M U9 ( .A0(unsync_bus[4]), .A1(n10), .B0(sync_bus[4]), .B1(n1), .Y(n6)
         );
  AO22X1M U10 ( .A0(unsync_bus[5]), .A1(n10), .B0(sync_bus[5]), .B1(n1), .Y(n7) );
  AO22X1M U11 ( .A0(unsync_bus[6]), .A1(n10), .B0(sync_bus[6]), .B1(n1), .Y(n8) );
  AO22X1M U12 ( .A0(unsync_bus[7]), .A1(n10), .B0(sync_bus[7]), .B1(n1), .Y(n9) );
endmodule


module FSM_TX ( Data_Valid_FSM, ser_done_FSM, PAR_EN_FSM, CLK_FSM, RST_FSM, 
        mux_sel_FSM, ser_en_FSM, busy_FSM );
  output [1:0] mux_sel_FSM;
  input Data_Valid_FSM, ser_done_FSM, PAR_EN_FSM, CLK_FSM, RST_FSM;
  output ser_en_FSM, busy_FSM;
  wire   n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n1, n2, n3,
         n4, n5, n6;
  wire   [2:0] Current_State;

  DFFRQX2M \Current_State_reg[0]  ( .D(n18), .CK(CLK_FSM), .RN(RST_FSM), .Q(
        Current_State[0]) );
  DFFRQX2M \Current_State_reg[1]  ( .D(n2), .CK(CLK_FSM), .RN(RST_FSM), .Q(
        Current_State[1]) );
  DFFRQX2M \Current_State_reg[2]  ( .D(n17), .CK(CLK_FSM), .RN(RST_FSM), .Q(
        Current_State[2]) );
  NOR2X2M U3 ( .A(n4), .B(ser_done_FSM), .Y(n8) );
  INVX2M U4 ( .A(n11), .Y(n4) );
  INVX2M U5 ( .A(n7), .Y(ser_en_FSM) );
  OAI31X1M U6 ( .A0(n1), .A1(n6), .A2(n7), .B0(n13), .Y(n18) );
  INVX2M U7 ( .A(ser_done_FSM), .Y(n1) );
  NAND3X2M U8 ( .A(n14), .B(n5), .C(Data_Valid_FSM), .Y(n13) );
  OAI21X2M U9 ( .A0(n3), .A1(n5), .B0(n15), .Y(mux_sel_FSM[1]) );
  NAND2X2M U10 ( .A(n15), .B(n4), .Y(mux_sel_FSM[0]) );
  NOR3X2M U11 ( .A(Current_State[0]), .B(Current_State[2]), .C(n5), .Y(n11) );
  AOI21X2M U12 ( .A0(n5), .A1(n3), .B0(Current_State[2]), .Y(n15) );
  INVX2M U13 ( .A(Current_State[1]), .Y(n5) );
  INVX2M U14 ( .A(Current_State[0]), .Y(n3) );
  NAND3BX2M U15 ( .AN(n10), .B(n4), .C(n16), .Y(busy_FSM) );
  NAND3X2M U16 ( .A(n3), .B(n5), .C(Current_State[2]), .Y(n16) );
  NOR2X2M U17 ( .A(n10), .B(Current_State[2]), .Y(n14) );
  NOR2X2M U18 ( .A(n3), .B(Current_State[2]), .Y(n10) );
  NAND2X2M U19 ( .A(Current_State[1]), .B(n14), .Y(n7) );
  INVX2M U20 ( .A(n12), .Y(n2) );
  AOI221XLM U21 ( .A0(n5), .A1(n10), .B0(n11), .B1(PAR_EN_FSM), .C0(n8), .Y(
        n12) );
  NOR2X2M U22 ( .A(n8), .B(n9), .Y(n17) );
  AOI22X1M U23 ( .A0(n10), .A1(Current_State[1]), .B0(n11), .B1(n6), .Y(n9) );
  INVX2M U24 ( .A(PAR_EN_FSM), .Y(n6) );
endmodule


module serializer_Data_Width8 ( P_DATA_SER, ser_en_SER, CLK_SER, RST_SER, 
        Data_Valid_ser, Busy_ser, ser_done_SER, ser_data_SER );
  input [7:0] P_DATA_SER;
  input ser_en_SER, CLK_SER, RST_SER, Data_Valid_ser, Busy_ser;
  output ser_done_SER, ser_data_SER;
  wire   n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n1, n2;
  wire   [2:0] counter;
  wire   [7:1] shift_reg;

  DFFRQX2M \shift_reg_reg[6]  ( .D(n20), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[6]) );
  DFFRQX2M \shift_reg_reg[5]  ( .D(n21), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[5]) );
  DFFRQX2M \shift_reg_reg[4]  ( .D(n22), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[4]) );
  DFFRQX2M \shift_reg_reg[3]  ( .D(n23), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[3]) );
  DFFRQX2M \shift_reg_reg[2]  ( .D(n24), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[2]) );
  DFFRQX2M \shift_reg_reg[1]  ( .D(n25), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[1]) );
  DFFRQX2M \shift_reg_reg[7]  ( .D(n19), .CK(CLK_SER), .RN(RST_SER), .Q(
        shift_reg[7]) );
  DFFRQX2M \counter_reg[2]  ( .D(n27), .CK(CLK_SER), .RN(RST_SER), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(n26), .CK(CLK_SER), .RN(RST_SER), .Q(
        counter[1]) );
  DFFRQX2M \counter_reg[0]  ( .D(n28), .CK(CLK_SER), .RN(RST_SER), .Q(
        counter[0]) );
  DFFRQX2M \shift_reg_reg[0]  ( .D(n18), .CK(CLK_SER), .RN(RST_SER), .Q(
        ser_data_SER) );
  NOR2X2M U3 ( .A(n6), .B(n2), .Y(n3) );
  NOR2BX2M U4 ( .AN(Data_Valid_ser), .B(Busy_ser), .Y(n6) );
  BUFX2M U5 ( .A(n5), .Y(n2) );
  NOR3BX2M U6 ( .AN(ser_en_SER), .B(n6), .C(ser_done_SER), .Y(n5) );
  INVX2M U7 ( .A(n17), .Y(ser_done_SER) );
  OAI21BX1M U8 ( .A0(n6), .A1(n17), .B0N(n2), .Y(n16) );
  OAI2BB2X1M U9 ( .B0(counter[1]), .B1(n13), .A0N(n14), .A1N(counter[1]), .Y(
        n26) );
  NAND2X2M U10 ( .A(counter[0]), .B(n16), .Y(n14) );
  AO2B2X2M U11 ( .B0(counter[2]), .B1(n1), .A0(counter[1]), .A1N(n13), .Y(n27)
         );
  OR2X2M U12 ( .A(n2), .B(n14), .Y(n1) );
  NAND2X2M U13 ( .A(n2), .B(counter[0]), .Y(n13) );
  OAI2BB1X2M U14 ( .A0N(ser_data_SER), .A1N(n3), .B0(n4), .Y(n18) );
  AOI22X1M U15 ( .A0(shift_reg[1]), .A1(n2), .B0(P_DATA_SER[0]), .B1(n6), .Y(
        n4) );
  OAI2BB1X2M U16 ( .A0N(shift_reg[1]), .A1N(n3), .B0(n12), .Y(n25) );
  AOI22X1M U17 ( .A0(shift_reg[2]), .A1(n2), .B0(P_DATA_SER[1]), .B1(n6), .Y(
        n12) );
  OAI2BB1X2M U18 ( .A0N(n3), .A1N(shift_reg[2]), .B0(n11), .Y(n24) );
  AOI22X1M U19 ( .A0(shift_reg[3]), .A1(n2), .B0(P_DATA_SER[2]), .B1(n6), .Y(
        n11) );
  OAI2BB1X2M U20 ( .A0N(n3), .A1N(shift_reg[3]), .B0(n10), .Y(n23) );
  AOI22X1M U21 ( .A0(shift_reg[4]), .A1(n2), .B0(P_DATA_SER[3]), .B1(n6), .Y(
        n10) );
  OAI2BB1X2M U22 ( .A0N(n3), .A1N(shift_reg[4]), .B0(n9), .Y(n22) );
  AOI22X1M U23 ( .A0(shift_reg[5]), .A1(n2), .B0(P_DATA_SER[4]), .B1(n6), .Y(
        n9) );
  OAI2BB1X2M U24 ( .A0N(n3), .A1N(shift_reg[5]), .B0(n8), .Y(n21) );
  AOI22X1M U25 ( .A0(shift_reg[6]), .A1(n2), .B0(P_DATA_SER[5]), .B1(n6), .Y(
        n8) );
  OAI2BB1X2M U26 ( .A0N(n3), .A1N(shift_reg[6]), .B0(n7), .Y(n20) );
  AOI22X1M U27 ( .A0(shift_reg[7]), .A1(n2), .B0(P_DATA_SER[6]), .B1(n6), .Y(
        n7) );
  AO22X1M U28 ( .A0(n3), .A1(shift_reg[7]), .B0(P_DATA_SER[7]), .B1(n6), .Y(
        n19) );
  CLKXOR2X2M U29 ( .A(n16), .B(counter[0]), .Y(n28) );
  NAND3X2M U30 ( .A(counter[1]), .B(counter[0]), .C(counter[2]), .Y(n17) );
endmodule


module Parity_Calc_Data_Width8 ( P_DATA_PAR, PAR_TYP_PAR, Data_Valid_PAR, 
        Busy_PAR, parity_enable_PAR, CLK_PAR, RST_PAR, par_bit_PAR );
  input [7:0] P_DATA_PAR;
  input PAR_TYP_PAR, Data_Valid_PAR, Busy_PAR, parity_enable_PAR, CLK_PAR,
         RST_PAR;
  output par_bit_PAR;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16
;
  wire   [7:0] data_reg;

  DFFRQX2M \data_reg_reg[5]  ( .D(n14), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[5]) );
  DFFRQX2M \data_reg_reg[1]  ( .D(n10), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[1]) );
  DFFRQX2M \data_reg_reg[4]  ( .D(n13), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[4]) );
  DFFRQX2M \data_reg_reg[0]  ( .D(n9), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[0]) );
  DFFRQX2M \data_reg_reg[2]  ( .D(n11), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[2]) );
  DFFRQX2M \data_reg_reg[3]  ( .D(n12), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[3]) );
  DFFRQX2M \data_reg_reg[6]  ( .D(n15), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[6]) );
  DFFRQX2M \data_reg_reg[7]  ( .D(n16), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        data_reg[7]) );
  DFFRQX2M par_bit_PAR_reg ( .D(n8), .CK(CLK_PAR), .RN(RST_PAR), .Q(
        par_bit_PAR) );
  NOR2BX2M U3 ( .AN(Data_Valid_PAR), .B(Busy_PAR), .Y(n3) );
  AO2B2X2M U4 ( .B0(P_DATA_PAR[0]), .B1(n3), .A0(data_reg[0]), .A1N(n3), .Y(n9) );
  AO2B2X2M U5 ( .B0(P_DATA_PAR[1]), .B1(n3), .A0(data_reg[1]), .A1N(n3), .Y(
        n10) );
  AO2B2X2M U6 ( .B0(P_DATA_PAR[2]), .B1(n3), .A0(data_reg[2]), .A1N(n3), .Y(
        n11) );
  AO2B2X2M U7 ( .B0(P_DATA_PAR[3]), .B1(n3), .A0(data_reg[3]), .A1N(n3), .Y(
        n12) );
  AO2B2X2M U8 ( .B0(P_DATA_PAR[4]), .B1(n3), .A0(data_reg[4]), .A1N(n3), .Y(
        n13) );
  AO2B2X2M U9 ( .B0(P_DATA_PAR[5]), .B1(n3), .A0(data_reg[5]), .A1N(n3), .Y(
        n14) );
  AO2B2X2M U10 ( .B0(P_DATA_PAR[6]), .B1(n3), .A0(data_reg[6]), .A1N(n3), .Y(
        n15) );
  AO2B2X2M U11 ( .B0(P_DATA_PAR[7]), .B1(n3), .A0(data_reg[7]), .A1N(n3), .Y(
        n16) );
  XNOR2X2M U12 ( .A(data_reg[2]), .B(data_reg[3]), .Y(n6) );
  XOR3XLM U13 ( .A(data_reg[5]), .B(data_reg[4]), .C(n7), .Y(n4) );
  CLKXOR2X2M U14 ( .A(data_reg[7]), .B(data_reg[6]), .Y(n7) );
  OAI2BB2X1M U15 ( .B0(n1), .B1(n2), .A0N(par_bit_PAR), .A1N(n2), .Y(n8) );
  XOR3XLM U16 ( .A(n4), .B(PAR_TYP_PAR), .C(n5), .Y(n1) );
  NAND2BX2M U17 ( .AN(n3), .B(parity_enable_PAR), .Y(n2) );
  XOR3XLM U18 ( .A(data_reg[1]), .B(data_reg[0]), .C(n6), .Y(n5) );
endmodule


module MUX ( mux_sel_MUX, par_bit_MUX, ser_data_MUX, TX_OUT_MUX );
  input [1:0] mux_sel_MUX;
  input par_bit_MUX, ser_data_MUX;
  output TX_OUT_MUX;
  wire   n1;

  OAI2BB1X2M U3 ( .A0N(ser_data_MUX), .A1N(mux_sel_MUX[0]), .B0(n1), .Y(
        TX_OUT_MUX) );
  OAI21X2M U4 ( .A0(mux_sel_MUX[0]), .A1(par_bit_MUX), .B0(mux_sel_MUX[1]), 
        .Y(n1) );
endmodule


module UART_TX_TOP_Data_Width8 ( CLK, RST, P_DATA, DATA_VALID, PAR_EN, PAR_TYP, 
        TX_OUT, Busy );
  input [7:0] P_DATA;
  input CLK, RST, DATA_VALID, PAR_EN, PAR_TYP;
  output TX_OUT, Busy;
  wire   ser_done, ser_en, ser_data, par_bit, n1, n2;
  wire   [1:0] mux_sel;

  FSM_TX FSM_TX_TOP ( .Data_Valid_FSM(DATA_VALID), .ser_done_FSM(ser_done), 
        .PAR_EN_FSM(PAR_EN), .CLK_FSM(CLK), .RST_FSM(n1), .mux_sel_FSM(mux_sel), .ser_en_FSM(ser_en), .busy_FSM(Busy) );
  serializer_Data_Width8 serializer_TX ( .P_DATA_SER(P_DATA), .ser_en_SER(
        ser_en), .CLK_SER(CLK), .RST_SER(n1), .Data_Valid_ser(DATA_VALID), 
        .Busy_ser(Busy), .ser_done_SER(ser_done), .ser_data_SER(ser_data) );
  Parity_Calc_Data_Width8 parity_Calc_TX ( .P_DATA_PAR(P_DATA), .PAR_TYP_PAR(
        PAR_TYP), .Data_Valid_PAR(DATA_VALID), .Busy_PAR(Busy), 
        .parity_enable_PAR(PAR_EN), .CLK_PAR(CLK), .RST_PAR(n1), .par_bit_PAR(
        par_bit) );
  MUX MUX_TX ( .mux_sel_MUX(mux_sel), .par_bit_MUX(par_bit), .ser_data_MUX(
        ser_data), .TX_OUT_MUX(TX_OUT) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module data_sampling_Prescale_width6 ( RX_IN_DS, dat_samp_en_DS, edge_cnt_DS, 
        Prescale_DS, RST_DS, CLK_DS, sampled_bit_DS );
  input [5:0] edge_cnt_DS;
  input [5:0] Prescale_DS;
  input RX_IN_DS, dat_samp_en_DS, RST_DS, CLK_DS;
  output sampled_bit_DS;
  wire   sample_1, sample_2, sample_3, N6, N7, N8, N9, N10, N11, N15, N16, N17,
         N18, N19, n17, n18, n19, \add_45/carry[4] , \add_45/carry[3] ,
         \add_45/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38;

  DFFRQX2M sample_2_reg ( .D(n18), .CK(CLK_DS), .RN(RST_DS), .Q(sample_2) );
  DFFRQX2M sample_1_reg ( .D(n19), .CK(CLK_DS), .RN(RST_DS), .Q(sample_1) );
  DFFRQX2M sample_3_reg ( .D(n17), .CK(CLK_DS), .RN(RST_DS), .Q(sample_3) );
  OR4X1M U3 ( .A(n12), .B(n11), .C(n10), .D(n9), .Y(n1) );
  OR2X2M U4 ( .A(Prescale_DS[2]), .B(Prescale_DS[1]), .Y(n2) );
  ADDHX1M U5 ( .A(Prescale_DS[4]), .B(\add_45/carry[3] ), .CO(
        \add_45/carry[4] ), .S(N17) );
  ADDHX1M U6 ( .A(Prescale_DS[3]), .B(\add_45/carry[2] ), .CO(
        \add_45/carry[3] ), .S(N16) );
  ADDHX1M U7 ( .A(Prescale_DS[2]), .B(Prescale_DS[1]), .CO(\add_45/carry[2] ), 
        .S(N15) );
  ADDHX1M U8 ( .A(Prescale_DS[5]), .B(\add_45/carry[4] ), .CO(N19), .S(N18) );
  CLKINVX1M U9 ( .A(Prescale_DS[1]), .Y(N6) );
  OAI2BB1X1M U10 ( .A0N(Prescale_DS[1]), .A1N(Prescale_DS[2]), .B0(n2), .Y(N7)
         );
  OR2X1M U11 ( .A(n2), .B(Prescale_DS[3]), .Y(n3) );
  OAI2BB1X1M U12 ( .A0N(n2), .A1N(Prescale_DS[3]), .B0(n3), .Y(N8) );
  XNOR2X1M U13 ( .A(Prescale_DS[4]), .B(n3), .Y(N9) );
  NOR3X1M U14 ( .A(Prescale_DS[4]), .B(Prescale_DS[5]), .C(n3), .Y(N11) );
  OAI21X1M U15 ( .A0(Prescale_DS[4]), .A1(n3), .B0(Prescale_DS[5]), .Y(n4) );
  NAND2BX1M U16 ( .AN(N11), .B(n4), .Y(N10) );
  NOR2BX1M U17 ( .AN(edge_cnt_DS[0]), .B(N6), .Y(n5) );
  OAI2B2X1M U18 ( .A1N(N7), .A0(n5), .B0(edge_cnt_DS[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U19 ( .AN(N6), .B(edge_cnt_DS[0]), .Y(n6) );
  OAI2B2X1M U20 ( .A1N(edge_cnt_DS[1]), .A0(n6), .B0(N7), .B1(n6), .Y(n7) );
  NAND4BBX1M U21 ( .AN(N11), .BN(edge_cnt_DS[5]), .C(n8), .D(n7), .Y(n12) );
  CLKXOR2X2M U22 ( .A(N10), .B(edge_cnt_DS[4]), .Y(n11) );
  CLKXOR2X2M U23 ( .A(N8), .B(edge_cnt_DS[2]), .Y(n10) );
  CLKXOR2X2M U24 ( .A(N9), .B(edge_cnt_DS[3]), .Y(n9) );
  OAI21X1M U25 ( .A0(n13), .A1(n14), .B0(n15), .Y(sampled_bit_DS) );
  OAI21X1M U26 ( .A0(sample_1), .A1(sample_2), .B0(sample_3), .Y(n15) );
  MXI2X1M U27 ( .A(n13), .B(n16), .S0(n20), .Y(n19) );
  NOR2BX1M U28 ( .AN(dat_samp_en_DS), .B(n1), .Y(n20) );
  CLKINVX1M U29 ( .A(sample_1), .Y(n13) );
  MXI2X1M U30 ( .A(n14), .B(n16), .S0(n21), .Y(n18) );
  NOR4X1M U31 ( .A(n22), .B(n23), .C(n24), .D(n25), .Y(n21) );
  NAND3X1M U32 ( .A(dat_samp_en_DS), .B(n1), .C(n26), .Y(n22) );
  CLKINVX1M U33 ( .A(RX_IN_DS), .Y(n16) );
  CLKINVX1M U34 ( .A(sample_2), .Y(n14) );
  CLKMX2X2M U35 ( .A(sample_3), .B(RX_IN_DS), .S0(n27), .Y(n17) );
  NOR4X1M U36 ( .A(n28), .B(n29), .C(n30), .D(n31), .Y(n27) );
  CLKXOR2X2M U37 ( .A(edge_cnt_DS[1]), .B(N15), .Y(n31) );
  CLKXOR2X2M U38 ( .A(edge_cnt_DS[0]), .B(N6), .Y(n30) );
  NAND3BX1M U39 ( .AN(n32), .B(n1), .C(dat_samp_en_DS), .Y(n29) );
  NOR4BX1M U40 ( .AN(n26), .B(n25), .C(n23), .D(n24), .Y(n32) );
  CLKXOR2X2M U41 ( .A(edge_cnt_DS[4]), .B(Prescale_DS[5]), .Y(n24) );
  NAND3BX1M U42 ( .AN(edge_cnt_DS[5]), .B(n33), .C(n34), .Y(n23) );
  XNOR2X1M U43 ( .A(edge_cnt_DS[0]), .B(Prescale_DS[1]), .Y(n34) );
  XNOR2X1M U44 ( .A(edge_cnt_DS[1]), .B(Prescale_DS[2]), .Y(n33) );
  CLKXOR2X2M U45 ( .A(edge_cnt_DS[2]), .B(Prescale_DS[3]), .Y(n25) );
  XNOR2X1M U46 ( .A(edge_cnt_DS[3]), .B(Prescale_DS[4]), .Y(n26) );
  NAND4X1M U47 ( .A(n35), .B(n36), .C(n37), .D(n38), .Y(n28) );
  XNOR2X1M U48 ( .A(edge_cnt_DS[2]), .B(N16), .Y(n38) );
  XNOR2X1M U49 ( .A(edge_cnt_DS[3]), .B(N17), .Y(n37) );
  XNOR2X1M U50 ( .A(edge_cnt_DS[4]), .B(N18), .Y(n36) );
  XNOR2X1M U51 ( .A(edge_cnt_DS[5]), .B(N19), .Y(n35) );
endmodule


module deserializer_Data_Width8_Prescale_width6 ( sampled_bit_deser, 
        deser_en_deser, RST__deser, CLK__deser, bit_cnt_deser, edge_cnt_deser, 
        Prescale_deser, P_DATA_deser );
  input [3:0] bit_cnt_deser;
  input [5:0] edge_cnt_deser;
  input [5:0] Prescale_deser;
  output [7:0] P_DATA_deser;
  input sampled_bit_deser, deser_en_deser, RST__deser, CLK__deser;
  wire   N11, N12, N13, N14, N15, N16, N17, N18, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n42, n43, n44, n45;
  wire   [6:0] store_data;

  DFFRQX2M \store_data_reg[6]  ( .D(n40), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[6]) );
  DFFRQX2M \store_data_reg[5]  ( .D(n38), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[5]) );
  DFFRQX2M \store_data_reg[4]  ( .D(n36), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[4]) );
  DFFRQX2M \store_data_reg[3]  ( .D(n34), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[3]) );
  DFFRQX2M \store_data_reg[2]  ( .D(n32), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[2]) );
  DFFRQX2M \store_data_reg[1]  ( .D(n30), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[1]) );
  DFFRQX2M \store_data_reg[0]  ( .D(n28), .CK(CLK__deser), .RN(RST__deser), 
        .Q(store_data[0]) );
  DFFRQX2M \P_DATA_deser_reg[5]  ( .D(n37), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[5]) );
  DFFRQX2M \P_DATA_deser_reg[4]  ( .D(n35), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[4]) );
  DFFRQX2M \P_DATA_deser_reg[0]  ( .D(n27), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[0]) );
  DFFRQX2M \P_DATA_deser_reg[3]  ( .D(n33), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[3]) );
  DFFRQX2M \P_DATA_deser_reg[7]  ( .D(n41), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[7]) );
  DFFRQX2M \P_DATA_deser_reg[6]  ( .D(n39), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[6]) );
  DFFRQX2M \P_DATA_deser_reg[2]  ( .D(n31), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[2]) );
  DFFRQX2M \P_DATA_deser_reg[1]  ( .D(n29), .CK(CLK__deser), .RN(RST__deser), 
        .Q(P_DATA_deser[1]) );
  INVX2M U3 ( .A(sampled_bit_deser), .Y(n45) );
  NOR3BX2M U4 ( .AN(n16), .B(bit_cnt_deser[2]), .C(n44), .Y(n19) );
  AOI211X2M U5 ( .A0(n43), .A1(n17), .B0(bit_cnt_deser[3]), .C0(n26), .Y(n16)
         );
  NAND2X2M U6 ( .A(deser_en_deser), .B(N18), .Y(n26) );
  OAI2BB2X1M U7 ( .B0(n45), .B1(n18), .A0N(n18), .A1N(store_data[1]), .Y(n30)
         );
  NAND2X2M U8 ( .A(n19), .B(n43), .Y(n18) );
  OAI2BB2X1M U9 ( .B0(n45), .B1(n20), .A0N(n20), .A1N(store_data[2]), .Y(n32)
         );
  NAND2X2M U10 ( .A(bit_cnt_deser[0]), .B(n19), .Y(n20) );
  OAI2BB2X1M U11 ( .B0(n45), .B1(n21), .A0N(n21), .A1N(store_data[3]), .Y(n34)
         );
  NAND3X2M U12 ( .A(n43), .B(n44), .C(n22), .Y(n21) );
  OAI2BB2X1M U13 ( .B0(n45), .B1(n23), .A0N(n23), .A1N(store_data[4]), .Y(n36)
         );
  NAND3X2M U14 ( .A(bit_cnt_deser[0]), .B(n44), .C(n22), .Y(n23) );
  OAI2BB2X1M U15 ( .B0(n45), .B1(n24), .A0N(n24), .A1N(store_data[5]), .Y(n38)
         );
  NAND3X2M U16 ( .A(bit_cnt_deser[1]), .B(n43), .C(n22), .Y(n24) );
  OAI2BB2X1M U17 ( .B0(n45), .B1(n25), .A0N(n25), .A1N(store_data[6]), .Y(n40)
         );
  NAND3X2M U18 ( .A(bit_cnt_deser[0]), .B(bit_cnt_deser[1]), .C(n22), .Y(n25)
         );
  AND2X2M U19 ( .A(bit_cnt_deser[2]), .B(n16), .Y(n22) );
  NOR2X2M U20 ( .A(bit_cnt_deser[1]), .B(bit_cnt_deser[2]), .Y(n17) );
  INVX2M U21 ( .A(bit_cnt_deser[0]), .Y(n43) );
  OAI2BB2X1M U22 ( .B0(n15), .B1(n45), .A0N(n15), .A1N(store_data[0]), .Y(n28)
         );
  NAND2X2M U23 ( .A(n16), .B(n17), .Y(n15) );
  INVX2M U24 ( .A(bit_cnt_deser[1]), .Y(n44) );
  OAI2BB2X1M U25 ( .B0(n1), .B1(n45), .A0N(P_DATA_deser[7]), .A1N(n1), .Y(n41)
         );
  AO2B2X2M U26 ( .B0(P_DATA_deser[0]), .B1(n1), .A0(store_data[0]), .A1N(n1), 
        .Y(n27) );
  AO2B2X2M U27 ( .B0(P_DATA_deser[1]), .B1(n1), .A0(store_data[1]), .A1N(n1), 
        .Y(n29) );
  AO2B2X2M U28 ( .B0(P_DATA_deser[2]), .B1(n1), .A0(store_data[2]), .A1N(n1), 
        .Y(n31) );
  AO2B2X2M U29 ( .B0(P_DATA_deser[3]), .B1(n1), .A0(store_data[3]), .A1N(n1), 
        .Y(n33) );
  AO2B2X2M U30 ( .B0(P_DATA_deser[4]), .B1(n1), .A0(store_data[4]), .A1N(n1), 
        .Y(n35) );
  AO2B2X2M U31 ( .B0(P_DATA_deser[5]), .B1(n1), .A0(store_data[5]), .A1N(n1), 
        .Y(n37) );
  AO2B2X2M U32 ( .B0(P_DATA_deser[6]), .B1(n1), .A0(store_data[6]), .A1N(n1), 
        .Y(n39) );
  BUFX2M U33 ( .A(n14), .Y(n1) );
  NAND4BX1M U34 ( .AN(n26), .B(bit_cnt_deser[3]), .C(n17), .D(n43), .Y(n14) );
  OR2X2M U35 ( .A(Prescale_deser[1]), .B(Prescale_deser[0]), .Y(n2) );
  CLKINVX1M U36 ( .A(Prescale_deser[0]), .Y(N11) );
  OAI2BB1X1M U37 ( .A0N(Prescale_deser[0]), .A1N(Prescale_deser[1]), .B0(n2), 
        .Y(N12) );
  OR2X1M U38 ( .A(n2), .B(Prescale_deser[2]), .Y(n3) );
  OAI2BB1X1M U39 ( .A0N(n2), .A1N(Prescale_deser[2]), .B0(n3), .Y(N13) );
  OR2X1M U40 ( .A(n3), .B(Prescale_deser[3]), .Y(n4) );
  OAI2BB1X1M U41 ( .A0N(n3), .A1N(Prescale_deser[3]), .B0(n4), .Y(N14) );
  OR2X1M U42 ( .A(n4), .B(Prescale_deser[4]), .Y(n5) );
  OAI2BB1X1M U43 ( .A0N(n4), .A1N(Prescale_deser[4]), .B0(n5), .Y(N15) );
  NOR2X1M U44 ( .A(n5), .B(Prescale_deser[5]), .Y(N17) );
  AO21XLM U45 ( .A0(n5), .A1(Prescale_deser[5]), .B0(N17), .Y(N16) );
  NOR2BX1M U46 ( .AN(N11), .B(edge_cnt_deser[0]), .Y(n6) );
  OAI2B2X1M U47 ( .A1N(edge_cnt_deser[1]), .A0(n6), .B0(N12), .B1(n6), .Y(n10)
         );
  XNOR2X1M U48 ( .A(N16), .B(edge_cnt_deser[5]), .Y(n9) );
  NOR2BX1M U49 ( .AN(edge_cnt_deser[0]), .B(N11), .Y(n7) );
  OAI2B2X1M U50 ( .A1N(N12), .A0(n7), .B0(edge_cnt_deser[1]), .B1(n7), .Y(n8)
         );
  NAND4BX1M U51 ( .AN(N17), .B(n10), .C(n9), .D(n8), .Y(n42) );
  CLKXOR2X2M U52 ( .A(N15), .B(edge_cnt_deser[4]), .Y(n13) );
  CLKXOR2X2M U53 ( .A(N13), .B(edge_cnt_deser[2]), .Y(n12) );
  CLKXOR2X2M U54 ( .A(N14), .B(edge_cnt_deser[3]), .Y(n11) );
  NOR4X1M U55 ( .A(n42), .B(n13), .C(n12), .D(n11), .Y(N18) );
endmodule


module edge_bit_counter_Data_Width8_Prescale_width6 ( enable_EBC, RST__EBC, 
        CLK__EBC, Prescale_EBC, parity_en_EBC, bit_cnt_EBC, edge_cnt_EBC );
  input [5:0] Prescale_EBC;
  output [3:0] bit_cnt_EBC;
  output [5:0] edge_cnt_EBC;
  input enable_EBC, RST__EBC, CLK__EBC, parity_en_EBC;
  wire   N11, N12, N13, N14, N15, N16, N17, N18, N21, N22, N23, N24, N32, N33,
         N34, N35, N36, N37, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, \add_34/carry[5] , \add_34/carry[4] ,
         \add_34/carry[3] , \add_34/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n12, n29, n30, n31, n32, n33, n34, n35, n36;

  DFFRQX2M \bit_cnt_EBC_reg[3]  ( .D(n25), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        bit_cnt_EBC[3]) );
  DFFRQX2M \edge_cnt_EBC_reg[5]  ( .D(N37), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[5]) );
  DFFRQX2M \edge_cnt_EBC_reg[0]  ( .D(N32), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[0]) );
  DFFRQX2M \edge_cnt_EBC_reg[3]  ( .D(N35), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[3]) );
  DFFRQX2M \edge_cnt_EBC_reg[4]  ( .D(N36), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[4]) );
  DFFRQX2M \edge_cnt_EBC_reg[2]  ( .D(N34), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[2]) );
  DFFRQX2M \edge_cnt_EBC_reg[1]  ( .D(N33), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        edge_cnt_EBC[1]) );
  DFFRQX2M \bit_cnt_EBC_reg[2]  ( .D(n26), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        bit_cnt_EBC[2]) );
  DFFRQX2M \bit_cnt_EBC_reg[0]  ( .D(n28), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        bit_cnt_EBC[0]) );
  DFFRQX2M \bit_cnt_EBC_reg[1]  ( .D(n27), .CK(CLK__EBC), .RN(RST__EBC), .Q(
        bit_cnt_EBC[1]) );
  INVX2M U3 ( .A(n16), .Y(n31) );
  NOR2X2M U4 ( .A(n32), .B(n20), .Y(n16) );
  NOR2X2M U5 ( .A(n32), .B(n33), .Y(n20) );
  NAND2X2M U6 ( .A(enable_EBC), .B(n33), .Y(n24) );
  INVX2M U7 ( .A(enable_EBC), .Y(n32) );
  INVX2M U8 ( .A(N18), .Y(n33) );
  NOR2BX2M U9 ( .AN(N21), .B(n24), .Y(N33) );
  NOR2BX2M U10 ( .AN(N22), .B(n24), .Y(N34) );
  NOR2BX2M U11 ( .AN(N23), .B(n24), .Y(N35) );
  NOR2BX2M U12 ( .AN(N24), .B(n24), .Y(N36) );
  OAI32X1M U13 ( .A0(n13), .A1(bit_cnt_EBC[3]), .A2(n14), .B0(n15), .B1(n36), 
        .Y(n25) );
  AOI2B1X1M U14 ( .A1N(n13), .A0(n14), .B0(n16), .Y(n15) );
  NAND3X2M U15 ( .A(bit_cnt_EBC[1]), .B(bit_cnt_EBC[0]), .C(bit_cnt_EBC[2]), 
        .Y(n14) );
  OAI22X1M U16 ( .A0(n34), .A1(n31), .B0(bit_cnt_EBC[0]), .B1(n13), .Y(n28) );
  OAI22X1M U17 ( .A0(n35), .A1(n31), .B0(n19), .B1(n13), .Y(n27) );
  XNOR2X2M U18 ( .A(bit_cnt_EBC[0]), .B(bit_cnt_EBC[1]), .Y(n19) );
  NAND2X2M U19 ( .A(n20), .B(n21), .Y(n13) );
  OAI2B2X1M U20 ( .A1N(parity_en_EBC), .A0(n22), .B0(parity_en_EBC), .B1(n23), 
        .Y(n21) );
  NOR4X1M U21 ( .A(bit_cnt_EBC[2]), .B(bit_cnt_EBC[0]), .C(n36), .D(n35), .Y(
        n22) );
  NOR4X1M U22 ( .A(bit_cnt_EBC[2]), .B(bit_cnt_EBC[1]), .C(n34), .D(n36), .Y(
        n23) );
  NOR2X2M U23 ( .A(n1), .B(n24), .Y(N37) );
  XNOR2X2M U24 ( .A(\add_34/carry[5] ), .B(edge_cnt_EBC[5]), .Y(n1) );
  NOR2X2M U25 ( .A(edge_cnt_EBC[0]), .B(n24), .Y(N32) );
  NOR2X2M U26 ( .A(n17), .B(n32), .Y(n26) );
  CLKXOR2X2M U27 ( .A(n18), .B(bit_cnt_EBC[2]), .Y(n17) );
  NAND3X2M U28 ( .A(bit_cnt_EBC[0]), .B(N18), .C(bit_cnt_EBC[1]), .Y(n18) );
  INVX2M U29 ( .A(bit_cnt_EBC[0]), .Y(n34) );
  INVX2M U30 ( .A(bit_cnt_EBC[1]), .Y(n35) );
  INVX2M U31 ( .A(bit_cnt_EBC[3]), .Y(n36) );
  ADDHX1M U32 ( .A(edge_cnt_EBC[1]), .B(edge_cnt_EBC[0]), .CO(
        \add_34/carry[2] ), .S(N21) );
  ADDHX1M U33 ( .A(edge_cnt_EBC[2]), .B(\add_34/carry[2] ), .CO(
        \add_34/carry[3] ), .S(N22) );
  ADDHX1M U34 ( .A(edge_cnt_EBC[3]), .B(\add_34/carry[3] ), .CO(
        \add_34/carry[4] ), .S(N23) );
  ADDHX1M U35 ( .A(edge_cnt_EBC[4]), .B(\add_34/carry[4] ), .CO(
        \add_34/carry[5] ), .S(N24) );
  OR2X2M U36 ( .A(Prescale_EBC[1]), .B(Prescale_EBC[0]), .Y(n2) );
  CLKINVX1M U37 ( .A(Prescale_EBC[0]), .Y(N11) );
  OAI2BB1X1M U38 ( .A0N(Prescale_EBC[0]), .A1N(Prescale_EBC[1]), .B0(n2), .Y(
        N12) );
  OR2X1M U39 ( .A(n2), .B(Prescale_EBC[2]), .Y(n3) );
  OAI2BB1X1M U40 ( .A0N(n2), .A1N(Prescale_EBC[2]), .B0(n3), .Y(N13) );
  OR2X1M U41 ( .A(n3), .B(Prescale_EBC[3]), .Y(n4) );
  OAI2BB1X1M U42 ( .A0N(n3), .A1N(Prescale_EBC[3]), .B0(n4), .Y(N14) );
  OR2X1M U43 ( .A(n4), .B(Prescale_EBC[4]), .Y(n5) );
  OAI2BB1X1M U44 ( .A0N(n4), .A1N(Prescale_EBC[4]), .B0(n5), .Y(N15) );
  NOR2X1M U45 ( .A(n5), .B(Prescale_EBC[5]), .Y(N17) );
  AO21XLM U46 ( .A0(n5), .A1(Prescale_EBC[5]), .B0(N17), .Y(N16) );
  NOR2BX1M U47 ( .AN(N11), .B(edge_cnt_EBC[0]), .Y(n6) );
  OAI2B2X1M U48 ( .A1N(edge_cnt_EBC[1]), .A0(n6), .B0(N12), .B1(n6), .Y(n10)
         );
  XNOR2X1M U49 ( .A(N16), .B(edge_cnt_EBC[5]), .Y(n9) );
  NOR2BX1M U50 ( .AN(edge_cnt_EBC[0]), .B(N11), .Y(n7) );
  OAI2B2X1M U51 ( .A1N(N12), .A0(n7), .B0(edge_cnt_EBC[1]), .B1(n7), .Y(n8) );
  NAND4BX1M U52 ( .AN(N17), .B(n10), .C(n9), .D(n8), .Y(n30) );
  CLKXOR2X2M U53 ( .A(N15), .B(edge_cnt_EBC[4]), .Y(n29) );
  CLKXOR2X2M U54 ( .A(N13), .B(edge_cnt_EBC[2]), .Y(n12) );
  CLKXOR2X2M U55 ( .A(N14), .B(edge_cnt_EBC[3]), .Y(n11) );
  NOR4X1M U56 ( .A(n30), .B(n29), .C(n12), .D(n11), .Y(N18) );
endmodule


module FSM_RX_Prescale_width6_Data_Width8 ( RX_IN_FSM, PAR_EN_FSM, par_err_FSM, 
        strt_glitch_FSM, stp_err_FSM, bit_cnt_FSM, edge_cnt_FSM, RST_FSM, 
        CLK_FSM, Prescale_FSM, par_chk_en_FSM, strt_chk_en_FSM, stp_chk_en_FSM, 
        data_valid_FSM, deser_en_FSM, enable_FSM, dat_samp_en_FSM, 
        Parity_Error_FSM, Stop_Error_FSM );
  input [3:0] bit_cnt_FSM;
  input [5:0] edge_cnt_FSM;
  input [5:0] Prescale_FSM;
  input RX_IN_FSM, PAR_EN_FSM, par_err_FSM, strt_glitch_FSM, stp_err_FSM,
         RST_FSM, CLK_FSM;
  output par_chk_en_FSM, strt_chk_en_FSM, stp_chk_en_FSM, data_valid_FSM,
         deser_en_FSM, enable_FSM, dat_samp_en_FSM, Parity_Error_FSM,
         Stop_Error_FSM;
  wire   N13, N14, N15, N16, N17, N18, N19, N20, data_valid_reg, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62, n63, n1, n2, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n64, n65, n66;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK_FSM), .RN(
        RST_FSM), .Q(current_state[2]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK_FSM), .RN(
        RST_FSM), .Q(current_state[1]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK_FSM), .RN(
        RST_FSM), .Q(current_state[0]) );
  DFFRQX2M Parity_Error_FSM_reg ( .D(n33), .CK(CLK_FSM), .RN(RST_FSM), .Q(
        Parity_Error_FSM) );
  DFFRQX2M Stop_Error_FSM_reg ( .D(n63), .CK(CLK_FSM), .RN(RST_FSM), .Q(
        Stop_Error_FSM) );
  DFFRQX2M data_valid_FSM_reg ( .D(data_valid_reg), .CK(CLK_FSM), .RN(RST_FSM), 
        .Q(data_valid_FSM) );
  NOR3X2M U3 ( .A(current_state[0]), .B(current_state[1]), .C(n35), .Y(n42) );
  NOR3X2M U4 ( .A(current_state[0]), .B(current_state[2]), .C(n36), .Y(
        deser_en_FSM) );
  INVX2M U5 ( .A(n44), .Y(n30) );
  INVX2M U6 ( .A(n46), .Y(n37) );
  INVX2M U7 ( .A(n45), .Y(n64) );
  NOR2X2M U8 ( .A(n54), .B(enable_FSM), .Y(n44) );
  INVX2M U9 ( .A(n42), .Y(n31) );
  NOR2X2M U10 ( .A(n1), .B(n39), .Y(par_chk_en_FSM) );
  NOR2X2M U11 ( .A(n1), .B(n31), .Y(stp_chk_en_FSM) );
  INVX2M U12 ( .A(deser_en_FSM), .Y(n32) );
  NAND2X2M U13 ( .A(n38), .B(n31), .Y(n61) );
  OAI221X1M U14 ( .A0(n29), .A1(n30), .B0(n46), .B1(n39), .C0(n50), .Y(
        next_state[0]) );
  AOI2B1X1M U15 ( .A1N(n38), .A0(n48), .B0(n51), .Y(n50) );
  OAI32X1M U16 ( .A0(n64), .A1(n66), .A2(n32), .B0(RX_IN_FSM), .B1(n52), .Y(
        n51) );
  AOI22X1M U17 ( .A0(n42), .A1(n53), .B0(n54), .B1(n29), .Y(n52) );
  NAND3BX2M U18 ( .AN(bit_cnt_FSM[2]), .B(N20), .C(bit_cnt_FSM[3]), .Y(n55) );
  NOR3X2M U19 ( .A(n55), .B(bit_cnt_FSM[1]), .C(n65), .Y(n46) );
  NOR3X2M U20 ( .A(bit_cnt_FSM[0]), .B(bit_cnt_FSM[1]), .C(n55), .Y(n45) );
  NAND3BX2M U21 ( .AN(n55), .B(n65), .C(bit_cnt_FSM[1]), .Y(n43) );
  OAI22X1M U22 ( .A0(n66), .A1(n43), .B0(PAR_EN_FSM), .B1(n37), .Y(n53) );
  NAND4BX1M U23 ( .AN(bit_cnt_FSM[1]), .B(N20), .C(n65), .D(n56), .Y(n48) );
  NOR2X2M U24 ( .A(bit_cnt_FSM[3]), .B(bit_cnt_FSM[2]), .Y(n56) );
  NAND3X2M U25 ( .A(current_state[0]), .B(n35), .C(N20), .Y(n58) );
  OAI221X1M U26 ( .A0(n30), .A1(n36), .B0(n39), .B1(n46), .C0(n27), .Y(
        next_state[1]) );
  INVX2M U27 ( .A(n47), .Y(n27) );
  OAI32X1M U28 ( .A0(n48), .A1(strt_glitch_FSM), .A2(n38), .B0(n49), .B1(n32), 
        .Y(n47) );
  NOR2X2M U29 ( .A(PAR_EN_FSM), .B(n64), .Y(n49) );
  OAI221X1M U30 ( .A0(PAR_EN_FSM), .A1(n40), .B0(n39), .B1(n37), .C0(n41), .Y(
        next_state[2]) );
  AOI31X2M U31 ( .A0(n42), .A1(n43), .A2(PAR_EN_FSM), .B0(n44), .Y(n41) );
  AOI22X1M U32 ( .A0(n45), .A1(deser_en_FSM), .B0(n42), .B1(n37), .Y(n40) );
  OAI31X1M U33 ( .A0(n28), .A1(n31), .A2(n59), .B0(n60), .Y(n63) );
  NAND2X2M U34 ( .A(Stop_Error_FSM), .B(n59), .Y(n60) );
  NAND2XLM U35 ( .A(N20), .B(n61), .Y(n59) );
  INVX2M U36 ( .A(n57), .Y(n33) );
  AOI32X1M U37 ( .A0(par_err_FSM), .A1(current_state[1]), .A2(n34), .B0(n58), 
        .B1(Parity_Error_FSM), .Y(n57) );
  INVX2M U38 ( .A(n58), .Y(n34) );
  AND3X2M U39 ( .A(n62), .B(n42), .C(n28), .Y(data_valid_reg) );
  OAI32X1M U40 ( .A0(n66), .A1(Parity_Error_FSM), .A2(n43), .B0(n37), .B1(
        PAR_EN_FSM), .Y(n62) );
  INVX2M U41 ( .A(Prescale_FSM[3]), .Y(n21) );
  INVX2M U42 ( .A(Prescale_FSM[4]), .Y(n22) );
  NOR2X2M U43 ( .A(current_state[2]), .B(current_state[1]), .Y(n54) );
  AOI2BB1X2M U44 ( .A0N(Prescale_FSM[5]), .A1N(n26), .B0(n2), .Y(n1) );
  OR2X2M U45 ( .A(edge_cnt_FSM[5]), .B(n20), .Y(n2) );
  NAND2X2M U46 ( .A(current_state[0]), .B(n54), .Y(n38) );
  NAND3X2M U47 ( .A(current_state[0]), .B(n35), .C(current_state[1]), .Y(n39)
         );
  INVX2M U48 ( .A(bit_cnt_FSM[0]), .Y(n65) );
  INVX2M U49 ( .A(current_state[2]), .Y(n35) );
  INVX2M U50 ( .A(current_state[1]), .Y(n36) );
  NOR2X2M U51 ( .A(n38), .B(n1), .Y(strt_chk_en_FSM) );
  INVX2M U52 ( .A(edge_cnt_FSM[1]), .Y(n23) );
  INVX2M U53 ( .A(edge_cnt_FSM[4]), .Y(n26) );
  INVX2M U54 ( .A(edge_cnt_FSM[2]), .Y(n24) );
  INVX2M U55 ( .A(edge_cnt_FSM[3]), .Y(n25) );
  INVX2M U56 ( .A(current_state[0]), .Y(n29) );
  INVX2M U57 ( .A(stp_err_FSM), .Y(n28) );
  OR2X2M U58 ( .A(Prescale_FSM[1]), .B(Prescale_FSM[0]), .Y(n4) );
  INVX2M U59 ( .A(PAR_EN_FSM), .Y(n66) );
  BUFX2M U60 ( .A(enable_FSM), .Y(dat_samp_en_FSM) );
  NAND3BX2M U61 ( .AN(n61), .B(n32), .C(n39), .Y(enable_FSM) );
  CLKINVX1M U62 ( .A(Prescale_FSM[0]), .Y(N13) );
  OAI2BB1X1M U63 ( .A0N(Prescale_FSM[0]), .A1N(Prescale_FSM[1]), .B0(n4), .Y(
        N14) );
  OR2X1M U64 ( .A(n4), .B(Prescale_FSM[2]), .Y(n5) );
  OAI2BB1X1M U65 ( .A0N(n4), .A1N(Prescale_FSM[2]), .B0(n5), .Y(N15) );
  OR2X1M U66 ( .A(n5), .B(Prescale_FSM[3]), .Y(n6) );
  OAI2BB1X1M U67 ( .A0N(n5), .A1N(Prescale_FSM[3]), .B0(n6), .Y(N16) );
  OR2X1M U68 ( .A(n6), .B(Prescale_FSM[4]), .Y(n7) );
  OAI2BB1X1M U69 ( .A0N(n6), .A1N(Prescale_FSM[4]), .B0(n7), .Y(N17) );
  NOR2X1M U70 ( .A(n7), .B(Prescale_FSM[5]), .Y(N19) );
  AO21XLM U71 ( .A0(n7), .A1(Prescale_FSM[5]), .B0(N19), .Y(N18) );
  NOR2BX1M U72 ( .AN(N13), .B(edge_cnt_FSM[0]), .Y(n8) );
  OAI2B2X1M U73 ( .A1N(edge_cnt_FSM[1]), .A0(n8), .B0(N14), .B1(n8), .Y(n12)
         );
  XNOR2X1M U74 ( .A(N18), .B(edge_cnt_FSM[5]), .Y(n11) );
  NOR2BX1M U75 ( .AN(edge_cnt_FSM[0]), .B(N13), .Y(n9) );
  OAI2B2X1M U76 ( .A1N(N14), .A0(n9), .B0(edge_cnt_FSM[1]), .B1(n9), .Y(n10)
         );
  NAND4BX1M U77 ( .AN(N19), .B(n12), .C(n11), .D(n10), .Y(n16) );
  CLKXOR2X2M U78 ( .A(N17), .B(edge_cnt_FSM[4]), .Y(n15) );
  CLKXOR2X2M U79 ( .A(N15), .B(edge_cnt_FSM[2]), .Y(n14) );
  CLKXOR2X2M U80 ( .A(N16), .B(edge_cnt_FSM[3]), .Y(n13) );
  NOR4X1M U81 ( .A(n16), .B(n15), .C(n14), .D(n13), .Y(N20) );
  AOI2BB1X1M U82 ( .A0N(Prescale_FSM[2]), .A1N(n23), .B0(edge_cnt_FSM[0]), .Y(
        n17) );
  AOI222X1M U83 ( .A0(Prescale_FSM[3]), .A1(n24), .B0(n17), .B1(
        Prescale_FSM[1]), .C0(Prescale_FSM[2]), .C1(n23), .Y(n18) );
  AOI221XLM U84 ( .A0(edge_cnt_FSM[3]), .A1(n22), .B0(edge_cnt_FSM[2]), .B1(
        n21), .C0(n18), .Y(n19) );
  AOI221XLM U85 ( .A0(Prescale_FSM[5]), .A1(n26), .B0(Prescale_FSM[4]), .B1(
        n25), .C0(n19), .Y(n20) );
endmodule


module parity_Check_Data_Width8 ( PAR_TYP_PAR, par_chk_en_PAR, sampled_bit_PAR, 
        P_DATA_PAR, par_err_PAR );
  input [7:0] P_DATA_PAR;
  input PAR_TYP_PAR, par_chk_en_PAR, sampled_bit_PAR;
  output par_err_PAR;
  wire   n1, n2, n3, n4, n5, n6;

  NOR2BX2M U2 ( .AN(par_chk_en_PAR), .B(n1), .Y(par_err_PAR) );
  XOR3XLM U3 ( .A(n2), .B(n3), .C(n4), .Y(n1) );
  XOR3XLM U4 ( .A(P_DATA_PAR[5]), .B(P_DATA_PAR[4]), .C(n5), .Y(n3) );
  XOR3XLM U5 ( .A(P_DATA_PAR[1]), .B(P_DATA_PAR[0]), .C(n6), .Y(n2) );
  XNOR2X2M U6 ( .A(sampled_bit_PAR), .B(PAR_TYP_PAR), .Y(n4) );
  XNOR2X2M U7 ( .A(P_DATA_PAR[3]), .B(P_DATA_PAR[2]), .Y(n6) );
  XNOR2X2M U8 ( .A(P_DATA_PAR[7]), .B(P_DATA_PAR[6]), .Y(n5) );
endmodule


module stop_Check ( stp_chk_en_STOPC, sampled_bit_STOPC, CLK_STOPC, RST_STOPC, 
        stp_err_STOPC );
  input stp_chk_en_STOPC, sampled_bit_STOPC, CLK_STOPC, RST_STOPC;
  output stp_err_STOPC;
  wire   N4;

  DFFRQX2M stp_err_STOPC_reg ( .D(N4), .CK(CLK_STOPC), .RN(RST_STOPC), .Q(
        stp_err_STOPC) );
  NOR2BX2M U3 ( .AN(stp_chk_en_STOPC), .B(sampled_bit_STOPC), .Y(N4) );
endmodule


module strt_Check ( strt_chk_en_STARTC, sampled_bit_STARTC, CLK_STARTC, 
        RST_STARTC, strt_glitch_STARTC );
  input strt_chk_en_STARTC, sampled_bit_STARTC, CLK_STARTC, RST_STARTC;
  output strt_glitch_STARTC;
  wire   n1;

  DFFRQX2M strt_glitch_STARTC_reg ( .D(n1), .CK(CLK_STARTC), .RN(RST_STARTC), 
        .Q(strt_glitch_STARTC) );
  AO2B2XLM U2 ( .B0(strt_chk_en_STARTC), .B1(sampled_bit_STARTC), .A0(
        strt_glitch_STARTC), .A1N(strt_chk_en_STARTC), .Y(n1) );
endmodule


module UART_RX_TOP_Data_Width8_Prescale_width6 ( RX_IN, Prescale, PAR_EN, 
        PAR_TYP, CLK, RST, P_DATA, Parity_Error, Stop_Error, data_valid );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input RX_IN, PAR_EN, PAR_TYP, CLK, RST;
  output Parity_Error, Stop_Error, data_valid;
  wire   dat_samp_en, sampled_bit, deser_en, enable, stp_err, stp_chk_en,
         strt_glitch, strt_chk_en, par_err, par_chk_en, n1, n2;
  wire   [5:0] edge_cnt;
  wire   [3:0] bit_cnt;

  data_sampling_Prescale_width6 data_sampling_top ( .RX_IN_DS(RX_IN), 
        .dat_samp_en_DS(dat_samp_en), .edge_cnt_DS(edge_cnt), .Prescale_DS(
        Prescale), .RST_DS(n1), .CLK_DS(CLK), .sampled_bit_DS(sampled_bit) );
  deserializer_Data_Width8_Prescale_width6 deserializer_top ( 
        .sampled_bit_deser(sampled_bit), .deser_en_deser(deser_en), 
        .RST__deser(n1), .CLK__deser(CLK), .bit_cnt_deser(bit_cnt), 
        .edge_cnt_deser(edge_cnt), .Prescale_deser(Prescale), .P_DATA_deser(
        P_DATA) );
  edge_bit_counter_Data_Width8_Prescale_width6 edge_bit_counter_top ( 
        .enable_EBC(enable), .RST__EBC(n1), .CLK__EBC(CLK), .Prescale_EBC(
        Prescale), .parity_en_EBC(PAR_EN), .bit_cnt_EBC(bit_cnt), 
        .edge_cnt_EBC(edge_cnt) );
  FSM_RX_Prescale_width6_Data_Width8 FSM_RX_top ( .RX_IN_FSM(RX_IN), 
        .PAR_EN_FSM(PAR_EN), .par_err_FSM(par_err), .strt_glitch_FSM(
        strt_glitch), .stp_err_FSM(stp_err), .bit_cnt_FSM(bit_cnt), 
        .edge_cnt_FSM(edge_cnt), .RST_FSM(n1), .CLK_FSM(CLK), .Prescale_FSM(
        Prescale), .par_chk_en_FSM(par_chk_en), .strt_chk_en_FSM(strt_chk_en), 
        .stp_chk_en_FSM(stp_chk_en), .data_valid_FSM(data_valid), 
        .deser_en_FSM(deser_en), .enable_FSM(enable), .dat_samp_en_FSM(
        dat_samp_en), .Parity_Error_FSM(Parity_Error), .Stop_Error_FSM(
        Stop_Error) );
  parity_Check_Data_Width8 parity_Check_top ( .PAR_TYP_PAR(PAR_TYP), 
        .par_chk_en_PAR(par_chk_en), .sampled_bit_PAR(sampled_bit), 
        .P_DATA_PAR(P_DATA), .par_err_PAR(par_err) );
  stop_Check stop_Check_top ( .stp_chk_en_STOPC(stp_chk_en), 
        .sampled_bit_STOPC(sampled_bit), .CLK_STOPC(CLK), .RST_STOPC(n1), 
        .stp_err_STOPC(stp_err) );
  strt_Check strt_Check_top ( .strt_chk_en_STARTC(strt_chk_en), 
        .sampled_bit_STARTC(sampled_bit), .CLK_STARTC(CLK), .RST_STARTC(n1), 
        .strt_glitch_STARTC(strt_glitch) );
  INVX4M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART_TOP_Data_Width8_Prescale_width6 ( CLK_TX, TX_IN_P, TX_IN_V, CLK_RX, 
        RX_IN_S, Prescale, RST, TX_parity_enable, TX_parity_type, TX_OUT_S, 
        TX_Busy, RX_OUT_P, RX_parity_error, RX_OUT_V, RX_Stop_Error );
  input [7:0] TX_IN_P;
  input [5:0] Prescale;
  output [7:0] RX_OUT_P;
  input CLK_TX, TX_IN_V, CLK_RX, RX_IN_S, RST, TX_parity_enable,
         TX_parity_type;
  output TX_OUT_S, TX_Busy, RX_parity_error, RX_OUT_V, RX_Stop_Error;
  wire   n1, n2;

  UART_TX_TOP_Data_Width8 UART_TX ( .CLK(CLK_TX), .RST(n1), .P_DATA(TX_IN_P), 
        .DATA_VALID(TX_IN_V), .PAR_EN(TX_parity_enable), .PAR_TYP(
        TX_parity_type), .TX_OUT(TX_OUT_S), .Busy(TX_Busy) );
  UART_RX_TOP_Data_Width8_Prescale_width6 UART_RX ( .RX_IN(RX_IN_S), 
        .Prescale(Prescale), .PAR_EN(TX_parity_enable), .PAR_TYP(
        TX_parity_type), .CLK(CLK_RX), .RST(n1), .P_DATA(RX_OUT_P), 
        .Parity_Error(RX_parity_error), .Stop_Error(RX_Stop_Error), 
        .data_valid(RX_OUT_V) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module SYS_CTRL_Data_Width8_Add_Width4 ( CLK, RST, ALU_OUT, OUT_Valid, ALU_FUN, 
        EN, RdData, RdData_Valid, WrEn, RdEn, Address, WrData, clk_div_en, 
        CLK_EN, RX_P_DATA, RX_D_VLD, FIFO_FULL, TX_P_DATA, TX_D_VLD );
  input [15:0] ALU_OUT;
  output [3:0] ALU_FUN;
  input [7:0] RdData;
  output [3:0] Address;
  output [7:0] WrData;
  input [7:0] RX_P_DATA;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_Valid, RdData_Valid, RX_D_VLD, FIFO_FULL;
  output EN, WrEn, RdEn, clk_div_en, CLK_EN, TX_D_VLD;
  wire   counter, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n17,
         n19, n20, n21, n22, n23, n24, n26, n28, n29, n36, n37, n39, n40, n45,
         n46, n47, n48, n49, n52, n53, n54, n55, n56, n57, n58, n59, n61, n63,
         n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91,
         n92, n93, n16, n18, n25, n27, n30, n31, n32, n33, n34, n35, n38, n41,
         n42, n43, n44, n50, n51, n60, n62, n94, n95, n96, n97, n98, n99;
  wire   [15:0] Storage_1;
  wire   [3:0] current_state;
  wire   [3:0] next_state;

  DFFRQX2M \Storage_1_reg[8]  ( .D(n80), .CK(CLK), .RN(RST), .Q(Storage_1[8])
         );
  DFFRQX2M \Storage_1_reg[9]  ( .D(n81), .CK(CLK), .RN(RST), .Q(Storage_1[9])
         );
  DFFRQX2M \Storage_1_reg[10]  ( .D(n82), .CK(CLK), .RN(RST), .Q(Storage_1[10]) );
  DFFRQX2M \Storage_1_reg[11]  ( .D(n83), .CK(CLK), .RN(RST), .Q(Storage_1[11]) );
  DFFRQX2M \Storage_1_reg[12]  ( .D(n84), .CK(CLK), .RN(RST), .Q(Storage_1[12]) );
  DFFRQX2M \Storage_1_reg[13]  ( .D(n85), .CK(CLK), .RN(RST), .Q(Storage_1[13]) );
  DFFRQX2M \Storage_1_reg[14]  ( .D(n86), .CK(CLK), .RN(RST), .Q(Storage_1[14]) );
  DFFRQX2M \Storage_1_reg[15]  ( .D(n87), .CK(CLK), .RN(RST), .Q(Storage_1[15]) );
  DFFRQX2M \Storage_1_reg[1]  ( .D(n73), .CK(CLK), .RN(RST), .Q(Storage_1[1])
         );
  DFFRQX2M \Storage_1_reg[2]  ( .D(n74), .CK(CLK), .RN(RST), .Q(Storage_1[2])
         );
  DFFRQX2M \Storage_1_reg[3]  ( .D(n75), .CK(CLK), .RN(RST), .Q(Storage_1[3])
         );
  DFFRQX2M \Storage_1_reg[4]  ( .D(n76), .CK(CLK), .RN(RST), .Q(Storage_1[4])
         );
  DFFRQX2M \Storage_1_reg[5]  ( .D(n77), .CK(CLK), .RN(RST), .Q(Storage_1[5])
         );
  DFFRQX2M \Storage_1_reg[6]  ( .D(n78), .CK(CLK), .RN(RST), .Q(Storage_1[6])
         );
  DFFRQX2M \Storage_1_reg[7]  ( .D(n79), .CK(CLK), .RN(RST), .Q(Storage_1[7])
         );
  DFFRQX2M \Storage_1_reg[0]  ( .D(n88), .CK(CLK), .RN(RST), .Q(Storage_1[0])
         );
  DFFRX1M \Storage_2_reg[2]  ( .D(n90), .CK(CLK), .RN(RST), .QN(n70) );
  DFFRX1M \Storage_2_reg[3]  ( .D(n91), .CK(CLK), .RN(RST), .QN(n69) );
  DFFRQX2M counter_reg ( .D(n93), .CK(CLK), .RN(RST), .Q(counter) );
  DFFRQX2M \ALU_FUN_REG_reg[1]  ( .D(n65), .CK(CLK), .RN(RST), .Q(ALU_FUN[1])
         );
  DFFRQX2M \ALU_FUN_REG_reg[0]  ( .D(n68), .CK(CLK), .RN(RST), .Q(ALU_FUN[0])
         );
  DFFRQX2M \ALU_FUN_REG_reg[3]  ( .D(n67), .CK(CLK), .RN(RST), .Q(ALU_FUN[3])
         );
  DFFRQX2M \ALU_FUN_REG_reg[2]  ( .D(n66), .CK(CLK), .RN(RST), .Q(ALU_FUN[2])
         );
  DFFRX1M \Storage_2_reg[0]  ( .D(n92), .CK(CLK), .RN(RST), .QN(n72) );
  DFFRX1M \Storage_2_reg[1]  ( .D(n89), .CK(CLK), .RN(RST), .QN(n71) );
  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]) );
  DFFRQX2M \current_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(RST), .Q(
        current_state[3]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
  OAI222X1M U5 ( .A0(n98), .A1(n63), .B0(n72), .B1(n64), .C0(n99), .C1(n48), 
        .Y(Address[0]) );
  OAI22X1M U6 ( .A0(n95), .A1(n63), .B0(n69), .B1(n64), .Y(Address[3]) );
  OAI22X1M U7 ( .A0(n97), .A1(n63), .B0(n71), .B1(n64), .Y(Address[1]) );
  OAI22X1M U8 ( .A0(n96), .A1(n63), .B0(n70), .B1(n64), .Y(Address[2]) );
  BUFX2M U9 ( .A(n46), .Y(n27) );
  INVX2M U10 ( .A(FIFO_FULL), .Y(n33) );
  INVX2M U11 ( .A(n5), .Y(CLK_EN) );
  AOI31X2M U12 ( .A0(n31), .A1(n61), .A2(n59), .B0(n25), .Y(TX_D_VLD) );
  INVX2M U13 ( .A(n16), .Y(n31) );
  INVX2M U14 ( .A(n39), .Y(n42) );
  INVX2M U15 ( .A(n61), .Y(n32) );
  INVX2M U16 ( .A(n27), .Y(WrEn) );
  INVX2M U17 ( .A(n48), .Y(n41) );
  NOR2X2M U18 ( .A(n98), .B(n27), .Y(WrData[0]) );
  NOR2X2M U19 ( .A(n97), .B(n27), .Y(WrData[1]) );
  NOR2X2M U20 ( .A(n96), .B(n27), .Y(WrData[2]) );
  NOR2X2M U21 ( .A(n95), .B(n27), .Y(WrData[3]) );
  NOR2X2M U22 ( .A(n94), .B(n27), .Y(WrData[4]) );
  NOR2X2M U23 ( .A(n62), .B(n27), .Y(WrData[5]) );
  NOR2X2M U24 ( .A(n60), .B(n27), .Y(WrData[6]) );
  NOR2X2M U25 ( .A(n51), .B(n27), .Y(WrData[7]) );
  AOI2BB1X2M U26 ( .A0N(n6), .A1N(n25), .B0(RdEn), .Y(n1) );
  NOR2X2M U27 ( .A(n16), .B(FIFO_FULL), .Y(n6) );
  NAND4X2M U28 ( .A(n3), .B(n4), .C(n1), .D(n5), .Y(next_state[2]) );
  NAND2X2M U29 ( .A(n1), .B(n2), .Y(next_state[3]) );
  BUFX2M U30 ( .A(n7), .Y(n25) );
  INVX2M U31 ( .A(n59), .Y(n30) );
  INVX2M U32 ( .A(n63), .Y(RdEn) );
  AOI31X2M U33 ( .A0(n17), .A1(n94), .A2(n98), .B0(n19), .Y(n4) );
  NOR2X2M U34 ( .A(n99), .B(n43), .Y(n24) );
  NAND2X2M U35 ( .A(n47), .B(n44), .Y(n5) );
  AND2X2M U36 ( .A(n47), .B(n28), .Y(EN) );
  INVX2M U37 ( .A(n2), .Y(n38) );
  NAND3X2M U38 ( .A(n94), .B(n60), .C(n96), .Y(n26) );
  INVX2M U39 ( .A(n11), .Y(n35) );
  BUFX2M U40 ( .A(n7), .Y(n18) );
  AND4X2M U41 ( .A(n97), .B(n62), .C(n36), .D(n37), .Y(n17) );
  NOR4X1M U42 ( .A(n96), .B(n95), .C(n60), .D(n51), .Y(n37) );
  NOR2BX2M U43 ( .AN(n28), .B(n39), .Y(n36) );
  NOR4X1M U44 ( .A(n34), .B(n44), .C(current_state[2]), .D(current_state[3]), 
        .Y(n20) );
  NOR2X2M U45 ( .A(n43), .B(current_state[3]), .Y(n47) );
  NAND3X2M U46 ( .A(n42), .B(n34), .C(current_state[1]), .Y(n63) );
  INVX2M U47 ( .A(current_state[1]), .Y(n44) );
  INVX2M U48 ( .A(current_state[0]), .Y(n34) );
  NAND2X2M U49 ( .A(n20), .B(RX_D_VLD), .Y(n64) );
  NAND3X2M U50 ( .A(current_state[1]), .B(n47), .C(current_state[0]), .Y(n48)
         );
  NAND3X2M U51 ( .A(n43), .B(n50), .C(RX_D_VLD), .Y(n39) );
  NAND2X2M U52 ( .A(RdData_Valid), .B(n33), .Y(n61) );
  OAI31X1M U53 ( .A0(n20), .A1(n41), .A2(n19), .B0(RX_D_VLD), .Y(n46) );
  INVX2M U54 ( .A(current_state[3]), .Y(n50) );
  INVX2M U55 ( .A(RX_P_DATA[0]), .Y(n98) );
  INVX2M U56 ( .A(current_state[2]), .Y(n43) );
  INVX2M U57 ( .A(RX_D_VLD), .Y(n99) );
  AND3X2M U58 ( .A(n47), .B(n34), .C(current_state[1]), .Y(n19) );
  BUFX2M U59 ( .A(n8), .Y(n16) );
  NOR3X2M U60 ( .A(FIFO_FULL), .B(counter), .C(n32), .Y(n8) );
  NOR2X2M U61 ( .A(current_state[1]), .B(current_state[0]), .Y(n28) );
  INVX2M U62 ( .A(RX_P_DATA[2]), .Y(n96) );
  NOR2X2M U63 ( .A(n58), .B(n25), .Y(TX_P_DATA[0]) );
  AOI222X1M U64 ( .A0(RdData[0]), .A1(n32), .B0(n30), .B1(Storage_1[8]), .C0(
        n16), .C1(Storage_1[0]), .Y(n58) );
  NOR2X2M U65 ( .A(n57), .B(n25), .Y(TX_P_DATA[1]) );
  AOI222X1M U66 ( .A0(RdData[1]), .A1(n32), .B0(n30), .B1(Storage_1[9]), .C0(
        n16), .C1(Storage_1[1]), .Y(n57) );
  NOR2X2M U67 ( .A(n56), .B(n25), .Y(TX_P_DATA[2]) );
  AOI222X1M U68 ( .A0(RdData[2]), .A1(n32), .B0(n30), .B1(Storage_1[10]), .C0(
        n16), .C1(Storage_1[2]), .Y(n56) );
  NOR2X2M U69 ( .A(n55), .B(n18), .Y(TX_P_DATA[3]) );
  AOI222X1M U70 ( .A0(RdData[3]), .A1(n32), .B0(n30), .B1(Storage_1[11]), .C0(
        n16), .C1(Storage_1[3]), .Y(n55) );
  NOR2X2M U71 ( .A(n54), .B(n18), .Y(TX_P_DATA[4]) );
  AOI222X1M U72 ( .A0(RdData[4]), .A1(n32), .B0(n30), .B1(Storage_1[12]), .C0(
        n16), .C1(Storage_1[4]), .Y(n54) );
  NOR2X2M U73 ( .A(n53), .B(n18), .Y(TX_P_DATA[5]) );
  AOI222X1M U74 ( .A0(RdData[5]), .A1(n32), .B0(n30), .B1(Storage_1[13]), .C0(
        n16), .C1(Storage_1[5]), .Y(n53) );
  NOR2X2M U75 ( .A(n52), .B(n18), .Y(TX_P_DATA[6]) );
  AOI222X1M U76 ( .A0(RdData[6]), .A1(n32), .B0(n30), .B1(Storage_1[14]), .C0(
        n16), .C1(Storage_1[6]), .Y(n52) );
  NOR2X2M U77 ( .A(n49), .B(n18), .Y(TX_P_DATA[7]) );
  AOI222X1M U78 ( .A0(RdData[7]), .A1(n32), .B0(n30), .B1(Storage_1[15]), .C0(
        n16), .C1(Storage_1[7]), .Y(n49) );
  INVX2M U79 ( .A(RX_P_DATA[3]), .Y(n95) );
  NAND3X2M U80 ( .A(n28), .B(current_state[2]), .C(current_state[3]), .Y(n7)
         );
  INVX2M U81 ( .A(RX_P_DATA[1]), .Y(n97) );
  NAND3X2M U82 ( .A(n61), .B(n33), .C(counter), .Y(n59) );
  AOI31X2M U83 ( .A0(RX_P_DATA[4]), .A1(n17), .A2(RX_P_DATA[0]), .B0(n41), .Y(
        n3) );
  NAND2X2M U84 ( .A(OUT_Valid), .B(EN), .Y(n2) );
  NAND4X2M U85 ( .A(n24), .B(current_state[0]), .C(n44), .D(n50), .Y(n40) );
  NAND3X2M U86 ( .A(n42), .B(n44), .C(current_state[0]), .Y(n11) );
  OAI22X1M U87 ( .A0(n72), .A1(n35), .B0(n98), .B1(n11), .Y(n92) );
  OAI22X1M U88 ( .A0(n69), .A1(n35), .B0(n95), .B1(n11), .Y(n91) );
  OAI22X1M U89 ( .A0(n70), .A1(n35), .B0(n96), .B1(n11), .Y(n90) );
  OAI22X1M U90 ( .A0(n71), .A1(n35), .B0(n97), .B1(n11), .Y(n89) );
  OAI2B11X2M U91 ( .A1N(n20), .A0(RX_D_VLD), .B0(n3), .C0(n21), .Y(
        next_state[0]) );
  AOI211X2M U92 ( .A0(n19), .A1(RX_D_VLD), .B0(n22), .C0(n23), .Y(n21) );
  NOR4X1M U93 ( .A(current_state[3]), .B(current_state[1]), .C(n24), .D(n34), 
        .Y(n23) );
  NOR3X2M U94 ( .A(n26), .B(RX_P_DATA[0]), .C(n12), .Y(n22) );
  NAND4X2M U95 ( .A(n4), .B(n9), .C(n10), .D(n11), .Y(next_state[1]) );
  NAND3X2M U96 ( .A(n99), .B(n50), .C(current_state[1]), .Y(n9) );
  NAND3BX2M U97 ( .AN(n12), .B(RX_P_DATA[4]), .C(n13), .Y(n10) );
  NOR3X2M U98 ( .A(n98), .B(RX_P_DATA[6]), .C(RX_P_DATA[2]), .Y(n13) );
  OAI2BB2X1M U99 ( .B0(n97), .B1(n40), .A0N(ALU_FUN[1]), .A1N(n40), .Y(n65) );
  OAI2BB2X1M U100 ( .B0(n96), .B1(n40), .A0N(ALU_FUN[2]), .A1N(n40), .Y(n66)
         );
  OAI2BB2X1M U101 ( .B0(n95), .B1(n40), .A0N(ALU_FUN[3]), .A1N(n40), .Y(n67)
         );
  OAI2BB2X1M U102 ( .B0(n98), .B1(n40), .A0N(ALU_FUN[0]), .A1N(n40), .Y(n68)
         );
  NAND4X2M U103 ( .A(n42), .B(n28), .C(RX_P_DATA[3]), .D(n29), .Y(n12) );
  NOR3X2M U104 ( .A(n62), .B(n51), .C(n97), .Y(n29) );
  INVX2M U105 ( .A(RX_P_DATA[6]), .Y(n60) );
  INVX2M U106 ( .A(RX_P_DATA[7]), .Y(n51) );
  INVX2M U107 ( .A(RX_P_DATA[4]), .Y(n94) );
  INVX2M U108 ( .A(RX_P_DATA[5]), .Y(n62) );
  AO22X1M U109 ( .A0(n2), .A1(Storage_1[0]), .B0(ALU_OUT[0]), .B1(n38), .Y(n88) );
  AO22X1M U110 ( .A0(n2), .A1(Storage_1[15]), .B0(ALU_OUT[15]), .B1(n38), .Y(
        n87) );
  AO22X1M U111 ( .A0(n2), .A1(Storage_1[14]), .B0(ALU_OUT[14]), .B1(n38), .Y(
        n86) );
  AO22X1M U112 ( .A0(n2), .A1(Storage_1[13]), .B0(ALU_OUT[13]), .B1(n38), .Y(
        n85) );
  AO22X1M U113 ( .A0(n2), .A1(Storage_1[12]), .B0(ALU_OUT[12]), .B1(n38), .Y(
        n84) );
  AO22X1M U114 ( .A0(n2), .A1(Storage_1[11]), .B0(ALU_OUT[11]), .B1(n38), .Y(
        n83) );
  AO22X1M U115 ( .A0(n2), .A1(Storage_1[10]), .B0(ALU_OUT[10]), .B1(n38), .Y(
        n82) );
  AO22X1M U116 ( .A0(n2), .A1(Storage_1[9]), .B0(ALU_OUT[9]), .B1(n38), .Y(n81) );
  AO22X1M U117 ( .A0(n2), .A1(Storage_1[8]), .B0(ALU_OUT[8]), .B1(n38), .Y(n80) );
  AO22X1M U118 ( .A0(n2), .A1(Storage_1[7]), .B0(ALU_OUT[7]), .B1(n38), .Y(n79) );
  AO22X1M U119 ( .A0(n2), .A1(Storage_1[6]), .B0(ALU_OUT[6]), .B1(n38), .Y(n78) );
  AO22X1M U120 ( .A0(n2), .A1(Storage_1[5]), .B0(ALU_OUT[5]), .B1(n38), .Y(n77) );
  AO22X1M U121 ( .A0(n2), .A1(Storage_1[4]), .B0(ALU_OUT[4]), .B1(n38), .Y(n76) );
  AO22X1M U122 ( .A0(n2), .A1(Storage_1[3]), .B0(ALU_OUT[3]), .B1(n38), .Y(n75) );
  AO22X1M U123 ( .A0(n2), .A1(Storage_1[2]), .B0(ALU_OUT[2]), .B1(n38), .Y(n74) );
  AO22X1M U124 ( .A0(n2), .A1(Storage_1[1]), .B0(ALU_OUT[1]), .B1(n38), .Y(n73) );
  CLKXOR2X2M U125 ( .A(counter), .B(n45), .Y(n93) );
  NOR3X2M U126 ( .A(n25), .B(RdData_Valid), .C(FIFO_FULL), .Y(n45) );
endmodule


module SYS_TOP ( REF_CLK, RST, UART_CLK, RX_IN, TX_OUT, RX_parity_error, 
        RX_Stop_Error );
  input REF_CLK, RST, UART_CLK, RX_IN;
  output TX_OUT, RX_parity_error, RX_Stop_Error;
  wire   Gate_EN, ALU_CLK, SYNC_RST_2, TX_CLK, RX_CLK, SYNC_RST_1, WrEn, RdEn,
         Rd_D_VLd, EN, OUT_Valid, WR_INC, RD_INC, FIFO_FULL, F_EMPTY, Busy,
         RX_OUT_V_sig, RX_D_VLD_synced, n1, n2, n3, n4, n5;
  wire   [7:0] UART_confg;
  wire   [7:0] RX_div_Ratio;
  wire   [7:0] Div_Ratio_sig;
  wire   [3:0] Addr;
  wire   [7:0] Wr_D;
  wire   [7:0] Rd_D;
  wire   [7:0] Oper_A;
  wire   [7:0] Oper_B;
  wire   [3:0] FUN;
  wire   [15:0] ALU_OUT;
  wire   [7:0] WR_DATA;
  wire   [7:0] RD_DATA;
  wire   [7:0] RX_OUT_P_sig;
  wire   [7:0] RX_P_DATA_syncd;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3;

  CLK_DIV_MUX_Data_Width8_Prescale_width6 CLK_DIV_MUX_TOP ( .IN(
        UART_confg[7:2]), .OUT({SYNOPSYS_UNCONNECTED__0, 
        SYNOPSYS_UNCONNECTED__1, SYNOPSYS_UNCONNECTED__2, 
        SYNOPSYS_UNCONNECTED__3, RX_div_Ratio[3:0]}) );
  CLK_GATE CLK_GATE_TOP ( .CLK_EN(Gate_EN), .CLK(REF_CLK), .GATED_CLK(ALU_CLK)
         );
  Clk_Div_Div_Ratio8_0 Clk_Div_TOP_TX ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(1'b1), .i_div_ratio(Div_Ratio_sig), .o_div_clk(TX_CLK) );
  Clk_Div_Div_Ratio8_1 Clk_Div_TOP_RX ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(1'b1), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 
        RX_div_Ratio[3:0]}), .o_div_clk(RX_CLK) );
  RST_SYNC_NUM_STAGES2_0 RST_SYNC_TOP_1 ( .CLK(REF_CLK), .RST(RST), .SYNC_RST(
        SYNC_RST_1) );
  RST_SYNC_NUM_STAGES2_1 RST_SYNC_TOP_2 ( .CLK(UART_CLK), .RST(RST), 
        .SYNC_RST(SYNC_RST_2) );
  Register_File_Add_Width4_Data_Width8_Reg_Depth16 Register_File_TOP ( .CLK(
        REF_CLK), .RST(n2), .WrEn(WrEn), .RdEn(RdEn), .Address(Addr), .WrData(
        Wr_D), .RdData(Rd_D), .RdData_Valid(Rd_D_VLd), .REG0(Oper_A), .REG1(
        Oper_B), .REG2(UART_confg), .REG3(Div_Ratio_sig) );
  ALU_op_width8 ALU_TOP ( .CLK(ALU_CLK), .RST(n2), .A(Oper_A), .B(Oper_B), 
        .ALU_FUN(FUN), .Enable(EN), .ALU_OUT(ALU_OUT), .OUT_VALID(OUT_Valid)
         );
  ASYNC_FIFO_TOP_DATA_WIDTH8_ptr_size4_Address_size3_NUM_STAGES2 ASYNC_FIFO_TOP_inst ( 
        .W_CLK(REF_CLK), .W_RST(n2), .W_INC(WR_INC), .R_CLK(TX_CLK), .R_RST(n4), .R_INC(RD_INC), .WR_DATA(WR_DATA), .RD_DATA(RD_DATA), .FULL(FIFO_FULL), 
        .EMPTY(F_EMPTY) );
  PULSE_GEN PULSE_GEN_TOP ( .RST(n4), .CLK(TX_CLK), .LVL_SIG(Busy), 
        .PULSE_SIG(RD_INC) );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 DATA_SYNC_TOP ( .dest_clk(REF_CLK), 
        .dest_rst(n2), .unsync_bus(RX_OUT_P_sig), .bus_enable(RX_OUT_V_sig), 
        .sync_bus(RX_P_DATA_syncd), .enable_pulse(RX_D_VLD_synced) );
  UART_TOP_Data_Width8_Prescale_width6 UART_TOP_inst ( .CLK_TX(TX_CLK), 
        .TX_IN_P(RD_DATA), .TX_IN_V(n1), .CLK_RX(RX_CLK), .RX_IN_S(RX_IN), 
        .Prescale(UART_confg[7:2]), .RST(n4), .TX_parity_enable(UART_confg[0]), 
        .TX_parity_type(UART_confg[1]), .TX_OUT_S(TX_OUT), .TX_Busy(Busy), 
        .RX_OUT_P(RX_OUT_P_sig), .RX_parity_error(RX_parity_error), .RX_OUT_V(
        RX_OUT_V_sig), .RX_Stop_Error(RX_Stop_Error) );
  SYS_CTRL_Data_Width8_Add_Width4 SYS_CTRL_TOP ( .CLK(REF_CLK), .RST(n2), 
        .ALU_OUT(ALU_OUT), .OUT_Valid(OUT_Valid), .ALU_FUN(FUN), .EN(EN), 
        .RdData(Rd_D), .RdData_Valid(Rd_D_VLd), .WrEn(WrEn), .RdEn(RdEn), 
        .Address(Addr), .WrData(Wr_D), .CLK_EN(Gate_EN), .RX_P_DATA(
        RX_P_DATA_syncd), .RX_D_VLD(RX_D_VLD_synced), .FIFO_FULL(FIFO_FULL), 
        .TX_P_DATA(WR_DATA), .TX_D_VLD(WR_INC) );
  INVX2M U2 ( .A(F_EMPTY), .Y(n1) );
  INVX4M U3 ( .A(n3), .Y(n2) );
  INVX2M U4 ( .A(SYNC_RST_1), .Y(n3) );
  INVX4M U5 ( .A(n5), .Y(n4) );
  INVX2M U6 ( .A(SYNC_RST_2), .Y(n5) );
endmodule

