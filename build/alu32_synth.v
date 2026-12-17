module alu32
  (input  [31:0] data1,
   input  [31:0] data2,
   input  [3:0] aluop,
   output zflag,
   output ltflag,
   output [31:0] dataout);
  wire [31:0] s;
  wire [31:0] bb;
  wire slt_ovf;
  wire slt_bit;
  wire [31:0] n3;
  wire n5;
  wire n7;
  wire n8;
  wire [31:0] n9;
  wire [31:0] n10;
  wire [31:0] n13;
  wire n15;
  wire n17;
  wire n18;
  wire [31:0] n19;
  wire [31:0] n20;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire n25;
  wire n26;
  wire n27;
  wire n28;
  wire n29;
  wire [31:0] n30;
  wire n32;
  wire [31:0] n33;
  wire [31:0] n34;
  wire n36;
  wire [31:0] n37;
  wire n39;
  wire n41;
  wire n42;
  wire [31:0] n43;
  wire [31:0] n44;
  wire n46;
  wire [31:0] n47;
  wire [31:0] n49;
  wire n51;
  wire [31:0] n52;
  wire n56;
  wire n57;
  assign zflag = n57; //(module output)
  assign ltflag = slt_bit; //(module output)
  assign dataout = n33; //(module output)
  /*# alu32.vhd:14:12 */
  assign s = n19; // (signal)
  /*# alu32.vhd:14:15 */
  assign bb = n9; // (signal)
  /*# alu32.vhd:15:12 */
  assign slt_ovf = n27; // (signal)
  /*# alu32.vhd:15:21 */
  assign slt_bit = n29; // (signal)
  /*# alu32.vhd:17:12 */
  assign n3 = ~data2;
  /*# alu32.vhd:17:35 */
  assign n5 = aluop == 4'b0110;
  /*# alu32.vhd:17:53 */
  assign n7 = aluop == 4'b0111;
  /*# alu32.vhd:17:44 */
  assign n8 = n5 | n7;
  /*# alu32.vhd:17:23 */
  assign n9 = n8 ? n3 : data2;
  /*# alu32.vhd:18:16 */
  assign n10 = data1 + bb;
  /*# alu32.vhd:18:21 */
  assign n13 = n10 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:18:39 */
  assign n15 = aluop == 4'b0110;
  /*# alu32.vhd:18:57 */
  assign n17 = aluop == 4'b0111;
  /*# alu32.vhd:18:48 */
  assign n18 = n15 | n17;
  /*# alu32.vhd:18:27 */
  assign n19 = n18 ? n13 : n20;
  /*# alu32.vhd:19:21 */
  assign n20 = data1 + data2;
  /*# alu32.vhd:21:22 */
  assign n21 = data1[31]; // extract
  /*# alu32.vhd:21:36 */
  assign n22 = data2[31]; // extract
  /*# alu32.vhd:21:27 */
  assign n23 = n21 ^ n22;
  /*# alu32.vhd:21:48 */
  assign n24 = s[31]; // extract
  /*# alu32.vhd:21:62 */
  assign n25 = data1[31]; // extract
  /*# alu32.vhd:21:53 */
  assign n26 = n24 ^ n25;
  /*# alu32.vhd:21:42 */
  assign n27 = n23 & n26;
  /*# alu32.vhd:22:17 */
  assign n28 = s[31]; // extract
  /*# alu32.vhd:22:22 */
  assign n29 = n28 ^ slt_ovf;
  /*# alu32.vhd:24:22 */
  assign n30 = data1 & data2;
  /*# alu32.vhd:24:43 */
  assign n32 = aluop == 4'b0000;
  /*# alu32.vhd:24:32 */
  assign n33 = n32 ? n30 : n37;
  /*# alu32.vhd:25:22 */
  assign n34 = data1 | data2;
  /*# alu32.vhd:25:42 */
  assign n36 = aluop == 4'b0001;
  /*# alu32.vhd:24:52 */
  assign n37 = n36 ? n34 : n43;
  /*# alu32.vhd:26:29 */
  assign n39 = aluop == 4'b0010;
  /*# alu32.vhd:26:47 */
  assign n41 = aluop == 4'b0110;
  /*# alu32.vhd:26:38 */
  assign n42 = n39 | n41;
  /*# alu32.vhd:25:51 */
  assign n43 = n42 ? s : n47;
  /*# alu32.vhd:27:22 */
  assign n44 = ~(data1 | data2);
  /*# alu32.vhd:27:43 */
  assign n46 = aluop == 4'b1100;
  /*# alu32.vhd:26:56 */
  assign n47 = n46 ? n44 : n52;
  /*# alu32.vhd:28:51 */
  assign n49 = {31'b0000000000000000000000000000000, slt_bit};
  /*# alu32.vhd:28:73 */
  assign n51 = aluop == 4'b0111;
  /*# alu32.vhd:27:52 */
  assign n52 = n51 ? n49 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:31 */
  assign n56 = n33 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:18 */
  assign n57 = n56 ? 1'b1 : 1'b0;
endmodule

