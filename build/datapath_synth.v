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
  wire [31:0] n107;
  wire n109;
  wire n111;
  wire n112;
  wire [31:0] n113;
  wire [31:0] n114;
  wire [31:0] n117;
  wire n119;
  wire n121;
  wire n122;
  wire [31:0] n123;
  wire [31:0] n124;
  wire n125;
  wire n126;
  wire n127;
  wire n128;
  wire n129;
  wire n130;
  wire n131;
  wire n132;
  wire n133;
  wire [31:0] n134;
  wire n136;
  wire [31:0] n137;
  wire [31:0] n138;
  wire n140;
  wire [31:0] n141;
  wire n143;
  wire n145;
  wire n146;
  wire [31:0] n147;
  wire [31:0] n148;
  wire n150;
  wire [31:0] n151;
  wire [31:0] n153;
  wire n155;
  wire [31:0] n156;
  wire n160;
  wire n161;
  assign zflag = n161; //(module output)
  assign ltflag = slt_bit; //(module output)
  assign dataout = n137; //(module output)
  /*# alu32.vhd:14:12 */
  assign s = n123; // (signal)
  /*# alu32.vhd:14:15 */
  assign bb = n113; // (signal)
  /*# alu32.vhd:15:12 */
  assign slt_ovf = n131; // (signal)
  /*# alu32.vhd:15:21 */
  assign slt_bit = n133; // (signal)
  /*# alu32.vhd:17:12 */
  assign n107 = ~data2;
  /*# alu32.vhd:17:35 */
  assign n109 = aluop == 4'b0110;
  /*# alu32.vhd:17:53 */
  assign n111 = aluop == 4'b0111;
  /*# alu32.vhd:17:44 */
  assign n112 = n109 | n111;
  /*# alu32.vhd:17:23 */
  assign n113 = n112 ? n107 : data2;
  /*# alu32.vhd:18:16 */
  assign n114 = data1 + bb;
  /*# alu32.vhd:18:21 */
  assign n117 = n114 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:18:39 */
  assign n119 = aluop == 4'b0110;
  /*# alu32.vhd:18:57 */
  assign n121 = aluop == 4'b0111;
  /*# alu32.vhd:18:48 */
  assign n122 = n119 | n121;
  /*# alu32.vhd:18:27 */
  assign n123 = n122 ? n117 : n124;
  /*# alu32.vhd:19:21 */
  assign n124 = data1 + data2;
  /*# alu32.vhd:21:22 */
  assign n125 = data1[31]; // extract
  /*# alu32.vhd:21:36 */
  assign n126 = data2[31]; // extract
  /*# alu32.vhd:21:27 */
  assign n127 = n125 ^ n126;
  /*# alu32.vhd:21:48 */
  assign n128 = s[31]; // extract
  /*# alu32.vhd:21:62 */
  assign n129 = data1[31]; // extract
  /*# alu32.vhd:21:53 */
  assign n130 = n128 ^ n129;
  /*# alu32.vhd:21:42 */
  assign n131 = n127 & n130;
  /*# alu32.vhd:22:17 */
  assign n132 = s[31]; // extract
  /*# alu32.vhd:22:22 */
  assign n133 = n132 ^ slt_ovf;
  /*# alu32.vhd:24:22 */
  assign n134 = data1 & data2;
  /*# alu32.vhd:24:43 */
  assign n136 = aluop == 4'b0000;
  /*# alu32.vhd:24:32 */
  assign n137 = n136 ? n134 : n141;
  /*# alu32.vhd:25:22 */
  assign n138 = data1 | data2;
  /*# alu32.vhd:25:42 */
  assign n140 = aluop == 4'b0001;
  /*# alu32.vhd:24:52 */
  assign n141 = n140 ? n138 : n147;
  /*# alu32.vhd:26:29 */
  assign n143 = aluop == 4'b0010;
  /*# alu32.vhd:26:47 */
  assign n145 = aluop == 4'b0110;
  /*# alu32.vhd:26:38 */
  assign n146 = n143 | n145;
  /*# alu32.vhd:25:51 */
  assign n147 = n146 ? s : n151;
  /*# alu32.vhd:27:22 */
  assign n148 = ~(data1 | data2);
  /*# alu32.vhd:27:43 */
  assign n150 = aluop == 4'b1100;
  /*# alu32.vhd:26:56 */
  assign n151 = n150 ? n148 : n156;
  /*# alu32.vhd:28:51 */
  assign n153 = {31'b0000000000000000000000000000000, slt_bit};
  /*# alu32.vhd:28:73 */
  assign n155 = aluop == 4'b0111;
  /*# alu32.vhd:27:52 */
  assign n156 = n155 ? n153 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:31 */
  assign n160 = n137 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:18 */
  assign n161 = n160 ? 1'b1 : 1'b0;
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
  wire n78;
  wire n85;
  wire [31:0] n101; // mem_rd
  wire [31:0] n102; // mem_rd
  assign data1 = n102; //(module output)
  assign data2 = n101; //(module output)
  /*# regfile.vhd:26:30 */
  assign n78 = write_sel != 5'b00000;
  /*# regfile.vhd:25:13 */
  assign n85 = n78 & write_ena;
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
  assign n101 = regs[read_sel2];
  assign n102 = regs[read_sel1];
  always @(posedge clk)
    if (n85)
      regs[write_sel] <= write_data;
  /*# regfile.vhd:34:19 */
  /*# regfile.vhd:33:19 */
  /*# regfile.vhd:27:26 */
endmodule

module mux2_Bbehavioral_5
  (input  [4:0] d0,
   input  [4:0] d1,
   input  s,
   output [4:0] y);
  wire [4:0] n70;
  assign y = n70; //(module output)
  /*# mux2.vhd:17:13 */
  assign n70 = s ? d1 : d0;
endmodule

module signext_Bbehavioral
  (input  [15:0] a,
   output [31:0] y);
  wire n51;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  wire n56;
  wire n57;
  wire n58;
  wire n59;
  wire n60;
  wire n61;
  wire n62;
  wire n63;
  wire n64;
  wire n65;
  wire n66;
  wire [15:0] n67;
  wire [31:0] n68;
  assign y = n68; //(module output)
  /*# signext.vhd:13:28 */
  assign n51 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n52 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n53 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n54 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n55 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n56 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n57 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n58 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n59 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n60 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n61 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n62 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n63 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n64 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n65 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n66 = a[15]; // extract
  /*# signext.vhd:13:10 */
  assign n67 = {n66, n65, n64, n63, n62, n61, n60, n59, n58, n57, n56, n55, n54, n53, n52, n51};
  /*# signext.vhd:13:34 */
  assign n68 = {n67, a};
endmodule

module mux2_Bbehavioral_32
  (input  [31:0] d0,
   input  [31:0] d1,
   input  s,
   output [31:0] y);
  wire [31:0] n49;
  assign y = n49; //(module output)
  /*# mux2.vhd:17:13 */
  assign n49 = s ? d1 : d0;
endmodule

module sl2_Bbehavioral
  (input  [31:0] a,
   output [31:0] y);
  wire [29:0] n45;
  wire [31:0] n47;
  assign y = n47; //(module output)
  /*# sl2.vhd:13:11 */
  assign n45 = a[29:0]; // extract
  /*# sl2.vhd:13:25 */
  assign n47 = {n45, 2'b00};
endmodule

module adder_Bbehavioral
  (input  [31:0] a,
   input  [31:0] b,
   output [31:0] y);
  wire [31:0] n43;
  assign y = n43; //(module output)
  /*# adder.vhd:14:39 */
  assign n43 = a + b;
endmodule

module pc_reg_Bbehavioral_32
  (input  clk,
   input  reset,
   input  [31:0] d,
   output [31:0] q);
  reg [31:0] n41;
  assign q = n41; //(module output)
  /*# pc_reg.vhd:22:9 */
  always @(posedge clk or posedge reset)
    if (reset)
      n41 <= 32'b00000000000000000000000000000000;
    else
      n41 <= d;
endmodule

module datapath
  (input  clk,
   input  reset,
   input  memtoreg,
   input  pcsrc,
   input  alusrc,
   input  regdst,
   input  regwrite,
   input  jump,
   input  [3:0] alucontrol,
   input  [31:0] instr,
   input  [31:0] readdata,
   output zero,
   output ltflag,
   output [31:0] pc,
   output [31:0] aluout,
   output [31:0] writedata);
  wire [4:0] writereg;
  wire [31:0] pc_i;
  wire [31:0] pcnext;
  wire [31:0] pcnextbr;
  wire [31:0] pcplus4;
  wire [31:0] pcbranch;
  wire [31:0] pcjump;
  wire [31:0] signimm;
  wire [31:0] signimmsh;
  wire [31:0] srca;
  wire [31:0] srcb;
  wire [31:0] result;
  wire [31:0] aluout_i;
  wire [31:0] writedata_i;
  wire write_en_gated;
  wire [3:0] n5;
  wire [25:0] n6;
  wire [29:0] n7;
  wire [31:0] n9;
  localparam [31:0] n11 = 32'b00000000000000000000000000000100;
  wire n17;
  wire n18;
  wire [15:0] n19;
  wire [4:0] n21;
  wire [4:0] n22;
  wire [4:0] n24;
  wire [4:0] n25;
  wire \alu_inst.zflag ;
  wire \alu_inst.ltflag ;
  assign zero = \alu_inst.zflag ; //(module output)
  assign ltflag = \alu_inst.ltflag ; //(module output)
  assign pc = pc_i; //(module output)
  assign aluout = aluout_i; //(module output)
  assign writedata = writedata_i; //(module output)
  /*# datapath.vhd:31:12 */
  assign pcjump = n9; // (signal)
  /*# datapath.vhd:38:12 */
  assign write_en_gated = n18; // (signal)
  /*# datapath.vhd:40:23 */
  assign n5 = pcplus4[31:28]; // extract
  /*# datapath.vhd:40:45 */
  assign n6 = instr[25:0]; // extract
  /*# datapath.vhd:40:38 */
  assign n7 = {n5, n6};
  /*# datapath.vhd:40:59 */
  assign n9 = {n7, 2'b00};
  /*# datapath.vhd:42:6 */
  pc_reg_Bbehavioral_32 pc_reg_inst (
    .clk(clk),
    .reset(reset),
    .d(pcnext),
    .q(pc_i));
  /*# datapath.vhd:50:7 */
  adder_Bbehavioral pc_add4 (
    .a(pc_i),
    .b(32'b00000000000000000000000000000100),
    .y(pcplus4));
  /*# datapath.vhd:56:6 */
  sl2_Bbehavioral imm_sh (
    .a(signimm),
    .y(signimmsh));
  /*# datapath.vhd:62:5 */
  adder_Bbehavioral pc_add_br (
    .a(pcplus4),
    .b(signimmsh),
    .y(pcbranch));
  /*# datapath.vhd:69:5 */
  mux2_Bbehavioral_32 pc_br_mux (
    .d0(pcplus4),
    .d1(pcbranch),
    .s(pcsrc),
    .y(pcnextbr));
  /*# datapath.vhd:78:5 */
  mux2_Bbehavioral_32 pc_jmp_mux (
    .d0(pcnextbr),
    .d1(pcjump),
    .s(jump),
    .y(pcnext));
  /*# datapath.vhd:87:45 */
  assign n17 = ~reset;
  /*# datapath.vhd:87:40 */
  assign n18 = regwrite & n17;
  /*# datapath.vhd:89:5 */
  signext_Bbehavioral sign_ext (
    .a(n19),
    .y(signimm));
  /*# datapath.vhd:91:23 */
  assign n19 = instr[15:0]; // extract
  /*# datapath.vhd:95:5 */
  mux2_Bbehavioral_5 wr_reg_mux (
    .d0(n21),
    .d1(n22),
    .s(regdst),
    .y(writereg));
  /*# datapath.vhd:98:24 */
  assign n21 = instr[20:16]; // extract
  /*# datapath.vhd:99:24 */
  assign n22 = instr[15:11]; // extract
  /*# datapath.vhd:104:5 */
  regfile_Bbehavioral rf_inst (
    .read_sel1(n24),
    .read_sel2(n25),
    .write_sel(writereg),
    .write_data(result),
    .write_ena(write_en_gated),
    .clk(clk),
    .data1(srca),
    .data2(writedata_i));
  /*# datapath.vhd:106:32 */
  assign n24 = instr[25:21]; // extract
  /*# datapath.vhd:107:32 */
  assign n25 = instr[20:16]; // extract
  /*# datapath.vhd:116:5 */
  mux2_Bbehavioral_32 alusrc_mux (
    .d0(writedata_i),
    .d1(signimm),
    .s(alusrc),
    .y(srcb));
  /*# datapath.vhd:125:5 */
  alu32_Bsynth alu_inst (
    .data1(srca),
    .data2(srcb),
    .aluop(alucontrol),
    .zflag(\alu_inst.zflag ),
    .ltflag(\alu_inst.ltflag ),
    .dataout(aluout_i));
  /*# datapath.vhd:135:5 */
  mux2_Bbehavioral_32 res_mux (
    .d0(aluout_i),
    .d1(readdata),
    .s(memtoreg),
    .y(result));
endmodule

