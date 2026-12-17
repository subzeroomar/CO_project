module alu32_Bsynth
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
  wire [31:0] n47;
  wire n49;
  wire n51;
  wire n52;
  wire [31:0] n53;
  wire [31:0] n54;
  wire [31:0] n57;
  wire n59;
  wire n61;
  wire n62;
  wire [31:0] n63;
  wire [31:0] n64;
  wire n65;
  wire n66;
  wire n67;
  wire n68;
  wire n69;
  wire n70;
  wire n71;
  wire n72;
  wire n73;
  wire [31:0] n74;
  wire n76;
  wire [31:0] n77;
  wire [31:0] n78;
  wire n80;
  wire [31:0] n81;
  wire n83;
  wire n85;
  wire n86;
  wire [31:0] n87;
  wire [31:0] n88;
  wire n90;
  wire [31:0] n91;
  wire [31:0] n93;
  wire n95;
  wire [31:0] n96;
  wire n100;
  wire n101;
  assign zflag = n101; //(module output)
  assign ltflag = slt_bit; //(module output)
  assign dataout = n77; //(module output)
  /*# alu32.vhd:14:12 */
  assign s = n63; // (signal)
  /*# alu32.vhd:14:15 */
  assign bb = n53; // (signal)
  /*# alu32.vhd:15:12 */
  assign slt_ovf = n71; // (signal)
  /*# alu32.vhd:15:21 */
  assign slt_bit = n73; // (signal)
  /*# alu32.vhd:17:12 */
  assign n47 = ~data2;
  /*# alu32.vhd:17:35 */
  assign n49 = aluop == 4'b0110;
  /*# alu32.vhd:17:53 */
  assign n51 = aluop == 4'b0111;
  /*# alu32.vhd:17:44 */
  assign n52 = n49 | n51;
  /*# alu32.vhd:17:23 */
  assign n53 = n52 ? n47 : data2;
  /*# alu32.vhd:18:16 */
  assign n54 = data1 + bb;
  /*# alu32.vhd:18:21 */
  assign n57 = n54 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:18:39 */
  assign n59 = aluop == 4'b0110;
  /*# alu32.vhd:18:57 */
  assign n61 = aluop == 4'b0111;
  /*# alu32.vhd:18:48 */
  assign n62 = n59 | n61;
  /*# alu32.vhd:18:27 */
  assign n63 = n62 ? n57 : n64;
  /*# alu32.vhd:19:21 */
  assign n64 = data1 + data2;
  /*# alu32.vhd:21:22 */
  assign n65 = data1[31]; // extract
  /*# alu32.vhd:21:36 */
  assign n66 = data2[31]; // extract
  /*# alu32.vhd:21:27 */
  assign n67 = n65 ^ n66;
  /*# alu32.vhd:21:48 */
  assign n68 = s[31]; // extract
  /*# alu32.vhd:21:62 */
  assign n69 = data1[31]; // extract
  /*# alu32.vhd:21:53 */
  assign n70 = n68 ^ n69;
  /*# alu32.vhd:21:42 */
  assign n71 = n67 & n70;
  /*# alu32.vhd:22:17 */
  assign n72 = s[31]; // extract
  /*# alu32.vhd:22:22 */
  assign n73 = n72 ^ slt_ovf;
  /*# alu32.vhd:24:22 */
  assign n74 = data1 & data2;
  /*# alu32.vhd:24:43 */
  assign n76 = aluop == 4'b0000;
  /*# alu32.vhd:24:32 */
  assign n77 = n76 ? n74 : n81;
  /*# alu32.vhd:25:22 */
  assign n78 = data1 | data2;
  /*# alu32.vhd:25:42 */
  assign n80 = aluop == 4'b0001;
  /*# alu32.vhd:24:52 */
  assign n81 = n80 ? n78 : n87;
  /*# alu32.vhd:26:29 */
  assign n83 = aluop == 4'b0010;
  /*# alu32.vhd:26:47 */
  assign n85 = aluop == 4'b0110;
  /*# alu32.vhd:26:38 */
  assign n86 = n83 | n85;
  /*# alu32.vhd:25:51 */
  assign n87 = n86 ? s : n91;
  /*# alu32.vhd:27:22 */
  assign n88 = ~(data1 | data2);
  /*# alu32.vhd:27:43 */
  assign n90 = aluop == 4'b1100;
  /*# alu32.vhd:26:56 */
  assign n91 = n90 ? n88 : n96;
  /*# alu32.vhd:28:51 */
  assign n93 = {31'b0000000000000000000000000000000, slt_bit};
  /*# alu32.vhd:28:73 */
  assign n95 = aluop == 4'b0111;
  /*# alu32.vhd:27:52 */
  assign n96 = n95 ? n93 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:31 */
  assign n100 = n77 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:18 */
  assign n101 = n100 ? 1'b1 : 1'b0;
endmodule

module regfile_Bbehavioral
  (input  [4:0] read_sel1,
   input  [4:0] read_sel2,
   input  [4:0] write_sel,
   input  [31:0] write_data,
   input  write_ena,
   input  clk,
   output [31:0] data1,
   output [31:0] data2);
  wire n18;
  wire n25;
  wire [31:0] n41; // mem_rd
  wire [31:0] n42; // mem_rd
  assign data1 = n42; //(module output)
  assign data2 = n41; //(module output)
  /*# regfile.vhd:26:30 */
  assign n18 = write_sel != 5'b00000;
  /*# regfile.vhd:25:13 */
  assign n25 = n18 & write_ena;
  /*# regfile.vhd:33:19 */
  reg [31:0] regs[31:0] ; // memory
  initial begin
    regs[31] = 32'b00000000000000000000000000000000;
    regs[30] = 32'b00000000000000000000000000000000;
    regs[29] = 32'b00000000000000000000000000000000;
    regs[28] = 32'b00000000000000000000000000000000;
    regs[27] = 32'b00000000000000000000000000000000;
    regs[26] = 32'b00000000000000000000000000000000;
    regs[25] = 32'b00000000000000000000000000000000;
    regs[24] = 32'b00000000000000000000000000000000;
    regs[23] = 32'b00000000000000000000000000000000;
    regs[22] = 32'b00000000000000000000000000000000;
    regs[21] = 32'b00000000000000000000000000000000;
    regs[20] = 32'b00000000000000000000000000000000;
    regs[19] = 32'b00000000000000000000000000000000;
    regs[18] = 32'b00000000000000000000000000000000;
    regs[17] = 32'b00000000000000000000000000000000;
    regs[16] = 32'b00000000000000000000000000000000;
    regs[15] = 32'b00000000000000000000000000000000;
    regs[14] = 32'b00000000000000000000000000000000;
    regs[13] = 32'b00000000000000000000000000000000;
    regs[12] = 32'b00000000000000000000000000000000;
    regs[11] = 32'b00000000000000000000000000000000;
    regs[10] = 32'b00000000000000000000000000000000;
    regs[9] = 32'b00000000000000000000000000000000;
    regs[8] = 32'b00000000000000000000000000000000;
    regs[7] = 32'b00000000000000000000000000000000;
    regs[6] = 32'b00000000000000000000000000000000;
    regs[5] = 32'b00000000000000000000000000000000;
    regs[4] = 32'b00000000000000000000000000000000;
    regs[3] = 32'b00000000000000000000000000000000;
    regs[2] = 32'b00000000000000000000000000000000;
    regs[1] = 32'b00000000000000000000000000000000;
    regs[0] = 32'b00000000000000000000000000000000;
    end
  assign n41 = regs[read_sel2];
  assign n42 = regs[read_sel1];
  always @(posedge clk)
    if (n25)
      regs[write_sel] <= write_data;
  /*# regfile.vhd:34:19 */
  /*# regfile.vhd:33:19 */
  /*# regfile.vhd:27:26 */
endmodule

module datapath_r_type
  (input  clk,
   input  reset,
   input  [31:0] instr,
   output zero,
   input  [3:0] aluoperation,
   input  regwrite,
   output [31:0] aluout);
  wire [31:0] reg_read1;
  wire [31:0] reg_read2;
  wire write_en_gated;
  wire [31:0] alu_result;
  wire alu_zero;
  wire n2;
  wire n3;
  wire [4:0] n4;
  wire [4:0] n5;
  wire [4:0] n6;
  wire \alu_inst.ltflag ;
  assign zero = alu_zero; //(module output)
  assign aluout = alu_result; //(module output)
  /*# datapath_r_type.vhd:18:12 */
  assign write_en_gated = n3; // (signal)
  /*# datapath_r_type.vhd:22:37 */
  assign n2 = ~reset;
  /*# datapath_r_type.vhd:22:32 */
  assign n3 = regwrite & n2;
  /*# datapath_r_type.vhd:23:5 */
  regfile_Bbehavioral rf_inst (
    .read_sel1(n4),
    .read_sel2(n5),
    .write_sel(n6),
    .write_data(alu_result),
    .write_ena(write_en_gated),
    .clk(clk),
    .data1(reg_read1),
    .data2(reg_read2));
  /*# datapath_r_type.vhd:25:31 */
  assign n4 = instr[25:21]; // extract
  /*# datapath_r_type.vhd:26:31 */
  assign n5 = instr[20:16]; // extract
  /*# datapath_r_type.vhd:27:31 */
  assign n6 = instr[15:11]; // extract
  /*# datapath_r_type.vhd:35:5 */
  alu32_Bsynth alu_inst (
    .data1(reg_read1),
    .data2(reg_read2),
    .aluop(aluoperation),
    .zflag(alu_zero),
    .ltflag(),
    .dataout(alu_result));
endmodule

