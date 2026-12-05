module alu32_Bsynth
  (input  [31:0] data1,
   input  [31:0] data2,
   input  [3:0] aluop,
   output zflag,
   output [31:0] dataout);
  wire [31:0] s;
  wire [31:0] bb;
  wire [1:0] n46;
  wire n48;
  wire n50;
  wire n51;
  wire [31:0] n52;
  wire [31:0] n54;
  wire [31:0] n57;
  wire n59;
  wire n61;
  wire n62;
  wire [31:0] n63;
  wire [31:0] n64;
  wire [31:0] n65;
  wire n67;
  wire [31:0] n68;
  wire [31:0] n69;
  wire n71;
  wire [31:0] n72;
  wire n74;
  wire n76;
  wire n77;
  wire [31:0] n78;
  wire [31:0] n79;
  wire n81;
  wire [31:0] n82;
  wire n83;
  wire [31:0] n85;
  wire n87;
  wire [31:0] n88;
  wire n92;
  wire n93;
  reg [31:0] n95;
  assign zflag = n93; //(module output)
  assign dataout = n68; //(module output)
  /*# alu32.vhd:13:12 */
  assign s = n63; // (signal)
  /*# alu32.vhd:13:15 */
  assign bb = n95; // (signal)
  /*# alu32.vhd:15:34 */
  assign n46 = aluop[3:2]; // extract
  /*# alu32.vhd:15:47 */
  assign n48 = n46 == 2'b11;
  /*# alu32.vhd:15:63 */
  assign n50 = aluop == 4'b0110;
  /*# alu32.vhd:15:54 */
  assign n51 = n48 | n50;
  /*# alu32.vhd:15:12 */
  assign n52 = ~data2;
  /*# alu32.vhd:16:16 */
  assign n54 = data1 + bb;
  /*# alu32.vhd:16:21 */
  assign n57 = n54 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:16:39 */
  assign n59 = aluop == 4'b0110;
  /*# alu32.vhd:16:57 */
  assign n61 = aluop == 4'b0111;
  /*# alu32.vhd:16:48 */
  assign n62 = n59 | n61;
  /*# alu32.vhd:16:27 */
  assign n63 = n62 ? n57 : n64;
  /*# alu32.vhd:17:21 */
  assign n64 = data1 + data2;
  /*# alu32.vhd:19:22 */
  assign n65 = data1 & data2;
  /*# alu32.vhd:19:43 */
  assign n67 = aluop == 4'b0000;
  /*# alu32.vhd:19:32 */
  assign n68 = n67 ? n65 : n72;
  /*# alu32.vhd:20:22 */
  assign n69 = data1 | data2;
  /*# alu32.vhd:20:42 */
  assign n71 = aluop == 4'b0001;
  /*# alu32.vhd:19:52 */
  assign n72 = n71 ? n69 : n78;
  /*# alu32.vhd:21:29 */
  assign n74 = aluop == 4'b0010;
  /*# alu32.vhd:21:47 */
  assign n76 = aluop == 4'b0110;
  /*# alu32.vhd:21:38 */
  assign n77 = n74 | n76;
  /*# alu32.vhd:20:51 */
  assign n78 = n77 ? s : n82;
  /*# alu32.vhd:22:22 */
  assign n79 = ~(data1 | data2);
  /*# alu32.vhd:22:43 */
  assign n81 = aluop == 4'b1100;
  /*# alu32.vhd:21:56 */
  assign n82 = n81 ? n79 : n88;
  /*# alu32.vhd:23:54 */
  assign n83 = s[31]; // extract
  /*# alu32.vhd:23:51 */
  assign n85 = {31'b0000000000000000000000000000000, n83};
  /*# alu32.vhd:23:71 */
  assign n87 = aluop == 4'b0111;
  /*# alu32.vhd:22:52 */
  assign n88 = n87 ? n85 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:26:31 */
  assign n92 = n68 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:26:18 */
  assign n93 = n92 ? 1'b1 : 1'b0;
  /*# alu32.vhd:13:15 */
  always @(n51)
    n95 <= n52;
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
    .dataout(alu_result));
endmodule

