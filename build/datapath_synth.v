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
  wire [31:0] n142;
  wire n144;
  wire n146;
  wire n147;
  wire [31:0] n148;
  wire [31:0] n149;
  wire [31:0] n152;
  wire n154;
  wire n156;
  wire n157;
  wire [31:0] n158;
  wire [31:0] n159;
  wire n160;
  wire n161;
  wire n162;
  wire n163;
  wire n164;
  wire n165;
  wire n166;
  wire n167;
  wire n168;
  wire [31:0] n169;
  wire n171;
  wire [31:0] n172;
  wire [31:0] n173;
  wire n175;
  wire [31:0] n176;
  wire n178;
  wire n180;
  wire n181;
  wire [31:0] n182;
  wire [31:0] n183;
  wire n185;
  wire [31:0] n186;
  wire [31:0] n188;
  wire n190;
  wire [31:0] n191;
  wire n195;
  wire n196;
  assign zflag = n196; //(module output)
  assign ltflag = slt_bit; //(module output)
  assign dataout = n172; //(module output)
  /*# alu32.vhd:14:12 */
  assign s = n158; // (signal)
  /*# alu32.vhd:14:15 */
  assign bb = n148; // (signal)
  /*# alu32.vhd:15:12 */
  assign slt_ovf = n166; // (signal)
  /*# alu32.vhd:15:21 */
  assign slt_bit = n168; // (signal)
  /*# alu32.vhd:17:12 */
  assign n142 = ~data2;
  /*# alu32.vhd:17:35 */
  assign n144 = aluop == 4'b0110;
  /*# alu32.vhd:17:53 */
  assign n146 = aluop == 4'b0111;
  /*# alu32.vhd:17:44 */
  assign n147 = n144 | n146;
  /*# alu32.vhd:17:23 */
  assign n148 = n147 ? n142 : data2;
  /*# alu32.vhd:18:16 */
  assign n149 = data1 + bb;
  /*# alu32.vhd:18:21 */
  assign n152 = n149 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:18:39 */
  assign n154 = aluop == 4'b0110;
  /*# alu32.vhd:18:57 */
  assign n156 = aluop == 4'b0111;
  /*# alu32.vhd:18:48 */
  assign n157 = n154 | n156;
  /*# alu32.vhd:18:27 */
  assign n158 = n157 ? n152 : n159;
  /*# alu32.vhd:19:21 */
  assign n159 = data1 + data2;
  /*# alu32.vhd:21:22 */
  assign n160 = data1[31]; // extract
  /*# alu32.vhd:21:36 */
  assign n161 = data2[31]; // extract
  /*# alu32.vhd:21:27 */
  assign n162 = n160 ^ n161;
  /*# alu32.vhd:21:48 */
  assign n163 = s[31]; // extract
  /*# alu32.vhd:21:62 */
  assign n164 = data1[31]; // extract
  /*# alu32.vhd:21:53 */
  assign n165 = n163 ^ n164;
  /*# alu32.vhd:21:42 */
  assign n166 = n162 & n165;
  /*# alu32.vhd:22:17 */
  assign n167 = s[31]; // extract
  /*# alu32.vhd:22:22 */
  assign n168 = n167 ^ slt_ovf;
  /*# alu32.vhd:24:22 */
  assign n169 = data1 & data2;
  /*# alu32.vhd:24:43 */
  assign n171 = aluop == 4'b0000;
  /*# alu32.vhd:24:32 */
  assign n172 = n171 ? n169 : n176;
  /*# alu32.vhd:25:22 */
  assign n173 = data1 | data2;
  /*# alu32.vhd:25:42 */
  assign n175 = aluop == 4'b0001;
  /*# alu32.vhd:24:52 */
  assign n176 = n175 ? n173 : n182;
  /*# alu32.vhd:26:29 */
  assign n178 = aluop == 4'b0010;
  /*# alu32.vhd:26:47 */
  assign n180 = aluop == 4'b0110;
  /*# alu32.vhd:26:38 */
  assign n181 = n178 | n180;
  /*# alu32.vhd:25:51 */
  assign n182 = n181 ? s : n186;
  /*# alu32.vhd:27:22 */
  assign n183 = ~(data1 | data2);
  /*# alu32.vhd:27:43 */
  assign n185 = aluop == 4'b1100;
  /*# alu32.vhd:26:56 */
  assign n186 = n185 ? n183 : n191;
  /*# alu32.vhd:28:51 */
  assign n188 = {31'b0000000000000000000000000000000, slt_bit};
  /*# alu32.vhd:28:73 */
  assign n190 = aluop == 4'b0111;
  /*# alu32.vhd:27:52 */
  assign n191 = n190 ? n188 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:31 */
  assign n195 = n172 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:18 */
  assign n196 = n195 ? 1'b1 : 1'b0;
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
  wire n113;
  wire n120;
  wire [31:0] n136; // mem_rd
  wire [31:0] n137; // mem_rd
  assign data1 = n137; //(module output)
  assign data2 = n136; //(module output)
  /*# regfile.vhd:26:30 */
  assign n113 = write_sel != 5'b00000;
  /*# regfile.vhd:25:13 */
  assign n120 = n113 & write_ena;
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
  assign n136 = regs[read_sel2];
  assign n137 = regs[read_sel1];
  always @(posedge clk)
    if (n120)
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
  wire [4:0] n105;
  assign y = n105; //(module output)
  /*# mux2.vhd:17:13 */
  assign n105 = s ? d1 : d0;
endmodule

module signext_Bbehavioral
  (input  [15:0] a,
   output [31:0] y);
  wire n86;
  wire n87;
  wire n88;
  wire n89;
  wire n90;
  wire n91;
  wire n92;
  wire n93;
  wire n94;
  wire n95;
  wire n96;
  wire n97;
  wire n98;
  wire n99;
  wire n100;
  wire n101;
  wire [15:0] n102;
  wire [31:0] n103;
  assign y = n103; //(module output)
  /*# signext.vhd:13:28 */
  assign n86 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n87 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n88 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n89 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n90 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n91 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n92 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n93 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n94 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n95 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n96 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n97 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n98 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n99 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n100 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n101 = a[15]; // extract
  /*# signext.vhd:13:10 */
  assign n102 = {n101, n100, n99, n98, n97, n96, n95, n94, n93, n92, n91, n90, n89, n88, n87, n86};
  /*# signext.vhd:13:34 */
  assign n103 = {n102, a};
endmodule

module mux2_Bbehavioral_32
  (input  [31:0] d0,
   input  [31:0] d1,
   input  s,
   output [31:0] y);
  wire [31:0] n84;
  assign y = n84; //(module output)
  /*# mux2.vhd:17:13 */
  assign n84 = s ? d1 : d0;
endmodule

module sl2_Bbehavioral
  (input  [31:0] a,
   output [31:0] y);
  wire [29:0] n80;
  wire [31:0] n82;
  assign y = n82; //(module output)
  /*# sl2.vhd:13:11 */
  assign n80 = a[29:0]; // extract
  /*# sl2.vhd:13:25 */
  assign n82 = {n80, 2'b00};
endmodule

module adder_Bbehavioral
  (input  [31:0] a,
   input  [31:0] b,
   output [31:0] y);
  wire [31:0] n78;
  assign y = n78; //(module output)
  /*# adder.vhd:14:39 */
  assign n78 = a + b;
endmodule

module pc_reg_Bbehavioral_32
  (input  clk,
   input  reset,
   input  [31:0] d,
   output [31:0] q);
  reg [31:0] n76;
  assign q = n76; //(module output)
  /*# pc_reg.vhd:22:9 */
  always @(posedge clk or posedge reset)
    if (reset)
      n76 <= 32'b00000000000000000000000000000000;
    else
      n76 <= d;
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
   input  lwr_en,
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
  wire [31:0] lwr_data;
  wire [31:0] mem_wb_data;
  wire write_en_gated;
  wire [3:0] n5;
  wire [25:0] n6;
  wire [29:0] n7;
  wire [31:0] n9;
  wire [31:0] pc_reg_inst_n10;
  localparam [31:0] n13 = 32'b00000000000000000000000000000100;
  wire [31:0] pc_add4_n14;
  wire [31:0] imm_sh_n17;
  wire [31:0] pc_add_br_n20;
  wire [31:0] pc_br_mux_n23;
  wire [31:0] pc_jmp_mux_n26;
  wire n29;
  wire n30;
  wire [15:0] n31;
  wire [31:0] sign_ext_n32;
  wire [4:0] n35;
  wire [4:0] n36;
  wire [4:0] wr_reg_mux_n37;
  wire [4:0] n40;
  wire [4:0] n41;
  wire [31:0] rf_inst_n42;
  wire [31:0] rf_inst_n43;
  wire [31:0] alusrc_mux_n48;
  wire alu_inst_n51;
  wire alu_inst_n52;
  wire [31:0] alu_inst_n53;
  wire [1:0] n60;
  wire [31:0] lwr_mux_n62;
  wire [31:0] res_mux_n65;
  assign zero = alu_inst_n51; //(module output)
  assign ltflag = alu_inst_n52; //(module output)
  assign pc = pc_i; //(module output)
  assign aluout = aluout_i; //(module output)
  assign writedata = writedata_i; //(module output)
  /*# datapath.vhd:99:12 */
  assign writereg = wr_reg_mux_n37; // (signal)
  /*# datapath.vhd:100:12 */
  assign pc_i = pc_reg_inst_n10; // (signal)
  /*# datapath.vhd:101:12 */
  assign pcnext = pc_jmp_mux_n26; // (signal)
  /*# datapath.vhd:102:12 */
  assign pcnextbr = pc_br_mux_n23; // (signal)
  /*# datapath.vhd:103:12 */
  assign pcplus4 = pc_add4_n14; // (signal)
  /*# datapath.vhd:104:12 */
  assign pcbranch = pc_add_br_n20; // (signal)
  /*# datapath.vhd:105:12 */
  assign pcjump = n9; // (signal)
  /*# datapath.vhd:106:12 */
  assign signimm = sign_ext_n32; // (signal)
  /*# datapath.vhd:107:12 */
  assign signimmsh = imm_sh_n17; // (signal)
  /*# datapath.vhd:108:12 */
  assign srca = rf_inst_n42; // (signal)
  /*# datapath.vhd:108:18 */
  assign srcb = alusrc_mux_n48; // (signal)
  /*# datapath.vhd:109:12 */
  assign result = res_mux_n65; // (signal)
  /*# datapath.vhd:110:12 */
  assign aluout_i = alu_inst_n53; // (signal)
  /*# datapath.vhd:111:12 */
  assign writedata_i = rf_inst_n43; // (signal)
  /*# datapath.vhd:113:12 */
  assign mem_wb_data = lwr_mux_n62; // (signal)
  /*# datapath.vhd:114:12 */
  assign write_en_gated = n30; // (signal)
  /*# datapath.vhd:116:22 */
  assign n5 = pcplus4[31:28]; // extract
  /*# datapath.vhd:116:44 */
  assign n6 = instr[25:0]; // extract
  /*# datapath.vhd:116:37 */
  assign n7 = {n5, n6};
  /*# datapath.vhd:116:58 */
  assign n9 = {n7, 2'b00};
  /*# datapath.vhd:118:5 */
  pc_reg_Bbehavioral_32 pc_reg_inst (
    .clk(clk),
    .reset(reset),
    .d(pcnext),
    .q(pc_reg_inst_n10));
  /*# datapath.vhd:126:5 */
  adder_Bbehavioral pc_add4 (
    .a(pc_i),
    .b(32'b00000000000000000000000000000100),
    .y(pc_add4_n14));
  /*# datapath.vhd:133:5 */
  sl2_Bbehavioral imm_sh (
    .a(signimm),
    .y(imm_sh_n17));
  /*# datapath.vhd:139:5 */
  adder_Bbehavioral pc_add_br (
    .a(pcplus4),
    .b(signimmsh),
    .y(pc_add_br_n20));
  /*# datapath.vhd:146:5 */
  mux2_Bbehavioral_32 pc_br_mux (
    .d0(pcplus4),
    .d1(pcbranch),
    .s(pcsrc),
    .y(pc_br_mux_n23));
  /*# datapath.vhd:155:5 */
  mux2_Bbehavioral_32 pc_jmp_mux (
    .d0(pcnextbr),
    .d1(pcjump),
    .s(jump),
    .y(pc_jmp_mux_n26));
  /*# datapath.vhd:164:37 */
  assign n29 = ~reset;
  /*# datapath.vhd:164:32 */
  assign n30 = regwrite & n29;
  /*# datapath.vhd:168:23 */
  assign n31 = instr[15:0]; // extract
  /*# datapath.vhd:166:5 */
  signext_Bbehavioral sign_ext (
    .a(n31),
    .y(sign_ext_n32));
  /*# datapath.vhd:175:24 */
  assign n35 = instr[20:16]; // extract
  /*# datapath.vhd:176:24 */
  assign n36 = instr[15:11]; // extract
  /*# datapath.vhd:172:5 */
  mux2_Bbehavioral_5 wr_reg_mux (
    .d0(n35),
    .d1(n36),
    .s(regdst),
    .y(wr_reg_mux_n37));
  /*# datapath.vhd:183:32 */
  assign n40 = instr[25:21]; // extract
  /*# datapath.vhd:184:32 */
  assign n41 = instr[20:16]; // extract
  /*# datapath.vhd:181:5 */
  regfile_Bbehavioral rf_inst (
    .read_sel1(n40),
    .read_sel2(n41),
    .write_sel(writereg),
    .write_data(result),
    .write_ena(write_en_gated),
    .clk(clk),
    .data1(rf_inst_n42),
    .data2(rf_inst_n43));
  /*# datapath.vhd:193:5 */
  mux2_Bbehavioral_32 alusrc_mux (
    .d0(writedata_i),
    .d1(signimm),
    .s(alusrc),
    .y(alusrc_mux_n48));
  /*# datapath.vhd:202:5 */
  alu32_Bsynth alu_inst (
    .data1(srca),
    .data2(srcb),
    .aluop(alucontrol),
    .zflag(alu_inst_n51),
    .ltflag(alu_inst_n52),
    .dataout(alu_inst_n53));
  /*# datapath.vhd:212:5 */
  lwr_merge lwr_unit (
    .mem_word(readdata),
    .rt_word(writedata_i),
    .byte_off(n60),
    .y(lwr_data));
  /*# datapath.vhd:216:33 */
  assign n60 = aluout_i[1:0]; // extract
  /*# datapath.vhd:220:5 */
  mux2_Bbehavioral_32 lwr_mux (
    .d0(readdata),
    .d1(lwr_data),
    .s(lwr_en),
    .y(lwr_mux_n62));
  /*# datapath.vhd:229:5 */
  mux2_Bbehavioral_32 res_mux (
    .d0(aluout_i),
    .d1(mem_wb_data),
    .s(memtoreg),
    .y(res_mux_n65));
endmodule

