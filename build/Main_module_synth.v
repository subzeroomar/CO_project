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
  wire [31:0] n379;
  wire n381;
  wire n383;
  wire n384;
  wire [31:0] n385;
  wire [31:0] n386;
  wire [31:0] n389;
  wire n391;
  wire n393;
  wire n394;
  wire [31:0] n395;
  wire [31:0] n396;
  wire n397;
  wire n398;
  wire n399;
  wire n400;
  wire n401;
  wire n402;
  wire n403;
  wire n404;
  wire n405;
  wire [31:0] n406;
  wire n408;
  wire [31:0] n409;
  wire [31:0] n410;
  wire n412;
  wire [31:0] n413;
  wire n415;
  wire n417;
  wire n418;
  wire [31:0] n419;
  wire [31:0] n420;
  wire n422;
  wire [31:0] n423;
  wire [31:0] n425;
  wire n427;
  wire [31:0] n428;
  wire n432;
  wire n433;
  assign zflag = n433; //(module output)
  assign ltflag = slt_bit; //(module output)
  assign dataout = n409; //(module output)
  /*# alu32.vhd:14:12 */
  assign s = n395; // (signal)
  /*# alu32.vhd:14:15 */
  assign bb = n385; // (signal)
  /*# alu32.vhd:15:12 */
  assign slt_ovf = n403; // (signal)
  /*# alu32.vhd:15:21 */
  assign slt_bit = n405; // (signal)
  /*# alu32.vhd:17:12 */
  assign n379 = ~data2;
  /*# alu32.vhd:17:35 */
  assign n381 = aluop == 4'b0110;
  /*# alu32.vhd:17:53 */
  assign n383 = aluop == 4'b0111;
  /*# alu32.vhd:17:44 */
  assign n384 = n381 | n383;
  /*# alu32.vhd:17:23 */
  assign n385 = n384 ? n379 : data2;
  /*# alu32.vhd:18:16 */
  assign n386 = data1 + bb;
  /*# alu32.vhd:18:21 */
  assign n389 = n386 + 32'b00000000000000000000000000000001;
  /*# alu32.vhd:18:39 */
  assign n391 = aluop == 4'b0110;
  /*# alu32.vhd:18:57 */
  assign n393 = aluop == 4'b0111;
  /*# alu32.vhd:18:48 */
  assign n394 = n391 | n393;
  /*# alu32.vhd:18:27 */
  assign n395 = n394 ? n389 : n396;
  /*# alu32.vhd:19:21 */
  assign n396 = data1 + data2;
  /*# alu32.vhd:21:22 */
  assign n397 = data1[31]; // extract
  /*# alu32.vhd:21:36 */
  assign n398 = data2[31]; // extract
  /*# alu32.vhd:21:27 */
  assign n399 = n397 ^ n398;
  /*# alu32.vhd:21:48 */
  assign n400 = s[31]; // extract
  /*# alu32.vhd:21:62 */
  assign n401 = data1[31]; // extract
  /*# alu32.vhd:21:53 */
  assign n402 = n400 ^ n401;
  /*# alu32.vhd:21:42 */
  assign n403 = n399 & n402;
  /*# alu32.vhd:22:17 */
  assign n404 = s[31]; // extract
  /*# alu32.vhd:22:22 */
  assign n405 = n404 ^ slt_ovf;
  /*# alu32.vhd:24:22 */
  assign n406 = data1 & data2;
  /*# alu32.vhd:24:43 */
  assign n408 = aluop == 4'b0000;
  /*# alu32.vhd:24:32 */
  assign n409 = n408 ? n406 : n413;
  /*# alu32.vhd:25:22 */
  assign n410 = data1 | data2;
  /*# alu32.vhd:25:42 */
  assign n412 = aluop == 4'b0001;
  /*# alu32.vhd:24:52 */
  assign n413 = n412 ? n410 : n419;
  /*# alu32.vhd:26:29 */
  assign n415 = aluop == 4'b0010;
  /*# alu32.vhd:26:47 */
  assign n417 = aluop == 4'b0110;
  /*# alu32.vhd:26:38 */
  assign n418 = n415 | n417;
  /*# alu32.vhd:25:51 */
  assign n419 = n418 ? s : n423;
  /*# alu32.vhd:27:22 */
  assign n420 = ~(data1 | data2);
  /*# alu32.vhd:27:43 */
  assign n422 = aluop == 4'b1100;
  /*# alu32.vhd:26:56 */
  assign n423 = n422 ? n420 : n428;
  /*# alu32.vhd:28:51 */
  assign n425 = {31'b0000000000000000000000000000000, slt_bit};
  /*# alu32.vhd:28:73 */
  assign n427 = aluop == 4'b0111;
  /*# alu32.vhd:27:52 */
  assign n428 = n427 ? n425 : 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:31 */
  assign n432 = n409 == 32'b00000000000000000000000000000000;
  /*# alu32.vhd:31:18 */
  assign n433 = n432 ? 1'b1 : 1'b0;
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
  wire n350;
  wire n357;
  wire [31:0] n373; // mem_rd
  wire [31:0] n374; // mem_rd
  assign data1 = n374; //(module output)
  assign data2 = n373; //(module output)
  /*# regfile.vhd:26:30 */
  assign n350 = write_sel != 5'b00000;
  /*# regfile.vhd:25:13 */
  assign n357 = n350 & write_ena;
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
  assign n373 = regs[read_sel2];
  assign n374 = regs[read_sel1];
  always @(posedge clk)
    if (n357)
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
  wire [4:0] n342;
  assign y = n342; //(module output)
  /*# mux2.vhd:17:13 */
  assign n342 = s ? d1 : d0;
endmodule

module signext_Bbehavioral
  (input  [15:0] a,
   output [31:0] y);
  wire n323;
  wire n324;
  wire n325;
  wire n326;
  wire n327;
  wire n328;
  wire n329;
  wire n330;
  wire n331;
  wire n332;
  wire n333;
  wire n334;
  wire n335;
  wire n336;
  wire n337;
  wire n338;
  wire [15:0] n339;
  wire [31:0] n340;
  assign y = n340; //(module output)
  /*# signext.vhd:13:28 */
  assign n323 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n324 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n325 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n326 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n327 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n328 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n329 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n330 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n331 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n332 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n333 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n334 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n335 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n336 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n337 = a[15]; // extract
  /*# signext.vhd:13:28 */
  assign n338 = a[15]; // extract
  /*# signext.vhd:13:10 */
  assign n339 = {n338, n337, n336, n335, n334, n333, n332, n331, n330, n329, n328, n327, n326, n325, n324, n323};
  /*# signext.vhd:13:34 */
  assign n340 = {n339, a};
endmodule

module mux2_Bbehavioral_32
  (input  [31:0] d0,
   input  [31:0] d1,
   input  s,
   output [31:0] y);
  wire [31:0] n321;
  assign y = n321; //(module output)
  /*# mux2.vhd:17:13 */
  assign n321 = s ? d1 : d0;
endmodule

module sl2_Bbehavioral
  (input  [31:0] a,
   output [31:0] y);
  wire [29:0] n317;
  wire [31:0] n319;
  assign y = n319; //(module output)
  /*# sl2.vhd:13:11 */
  assign n317 = a[29:0]; // extract
  /*# sl2.vhd:13:25 */
  assign n319 = {n317, 2'b00};
endmodule

module adder_Bbehavioral
  (input  [31:0] a,
   input  [31:0] b,
   output [31:0] y);
  wire [31:0] n315;
  assign y = n315; //(module output)
  /*# adder.vhd:14:39 */
  assign n315 = a + b;
endmodule

module pc_reg_Bbehavioral_32
  (input  clk,
   input  reset,
   input  [31:0] d,
   output [31:0] q);
  reg [31:0] n313;
  assign q = n313; //(module output)
  /*# pc_reg.vhd:22:9 */
  always @(posedge clk or posedge reset)
    if (reset)
      n313 <= 32'b00000000000000000000000000000000;
    else
      n313 <= d;
endmodule

module aludec_Bbehavioral
  (input  [5:0] funct,
   input  [1:0] aluop,
   output [3:0] alucontrol);
  wire n276;
  wire n278;
  wire n280;
  wire n282;
  wire n284;
  wire n286;
  wire n288;
  wire n290;
  wire [5:0] n291;
  reg [3:0] n299;
  wire [1:0] n300;
  reg [3:0] n303;
  assign alucontrol = n303; //(module output)
  /*# aludec.vhd:17:13 */
  assign n276 = aluop == 2'b00;
  /*# aludec.vhd:18:13 */
  assign n278 = aluop == 2'b01;
  /*# aludec.vhd:21:21 */
  assign n280 = funct == 6'b100000;
  /*# aludec.vhd:22:21 */
  assign n282 = funct == 6'b100010;
  /*# aludec.vhd:23:21 */
  assign n284 = funct == 6'b100100;
  /*# aludec.vhd:24:21 */
  assign n286 = funct == 6'b100101;
  /*# aludec.vhd:25:21 */
  assign n288 = funct == 6'b101010;
  /*# aludec.vhd:26:21 */
  assign n290 = funct == 6'b100111;
  /*# aludec.vhd:20:17 */
  assign n291 = {n290, n288, n286, n284, n282, n280};
  /*# aludec.vhd:20:17 */
  always @*
    case (n291)
      6'b100000: n299 = 4'b1100;
      6'b010000: n299 = 4'b0111;
      6'b001000: n299 = 4'b0001;
      6'b000100: n299 = 4'b0000;
      6'b000010: n299 = 4'b0110;
      6'b000001: n299 = 4'b0010;
      default: n299 = 4'b0000;
    endcase
  /*# aludec.vhd:16:9 */
  assign n300 = {n278, n276};
  /*# aludec.vhd:16:9 */
  always @*
    case (n300)
      2'b10: n303 = 4'b0110;
      2'b01: n303 = 4'b0010;
      default: n303 = n299;
    endcase
endmodule

module maindec_Bbehavioral
  (input  [5:0] op,
   output memtoreg,
   output memwrite,
   output [2:0] branch,
   output alusrc,
   output regdst,
   output regwrite,
   output jump,
   output [1:0] aluop);
  wire [10:0] controls;
  wire n231;
  wire n233;
  wire n235;
  wire n237;
  wire n239;
  wire n241;
  wire n243;
  wire n245;
  wire n247;
  wire n249;
  wire [9:0] n250;
  reg [10:0] n262;
  wire n264;
  wire n265;
  wire n266;
  wire [2:0] n267;
  wire n268;
  wire n269;
  wire n270;
  wire [1:0] n271;
  assign memtoreg = n269; //(module output)
  assign memwrite = n268; //(module output)
  assign branch = n267; //(module output)
  assign alusrc = n266; //(module output)
  assign regdst = n265; //(module output)
  assign regwrite = n264; //(module output)
  assign jump = n270; //(module output)
  assign aluop = n271; //(module output)
  /*# maindec.vhd:19:12 */
  assign controls = n262; // (signal)
  /*# maindec.vhd:24:13 */
  assign n231 = op == 6'b000000;
  /*# maindec.vhd:25:13 */
  assign n233 = op == 6'b100011;
  /*# maindec.vhd:26:13 */
  assign n235 = op == 6'b101011;
  /*# maindec.vhd:27:13 */
  assign n237 = op == 6'b001000;
  /*# maindec.vhd:28:13 */
  assign n239 = op == 6'b000010;
  /*# maindec.vhd:29:13 */
  assign n241 = op == 6'b000100;
  /*# maindec.vhd:30:13 */
  assign n243 = op == 6'b000101;
  /*# maindec.vhd:31:13 */
  assign n245 = op == 6'b000110;
  /*# maindec.vhd:32:13 */
  assign n247 = op == 6'b000111;
  /*# maindec.vhd:33:13 */
  assign n249 = op == 6'b000001;
  /*# maindec.vhd:23:9 */
  assign n250 = {n249, n247, n245, n243, n241, n239, n237, n235, n233, n231};
  /*# maindec.vhd:23:9 */
  always @*
    case (n250)
      10'b1000000000: n262 = 11'b00010100001;
      10'b0100000000: n262 = 11'b00010000001;
      10'b0010000000: n262 = 11'b00001100001;
      10'b0001000000: n262 = 11'b00001000001;
      10'b0000100000: n262 = 11'b00000100001;
      10'b0000010000: n262 = 11'b00000000100;
      10'b0000001000: n262 = 11'b10100000000;
      10'b0000000100: n262 = 11'b00100010000;
      10'b0000000010: n262 = 11'b10100001000;
      10'b0000000001: n262 = 11'b11000000010;
      default: n262 = 11'b00000000000;
    endcase
  /*# maindec.vhd:38:25 */
  assign n264 = controls[10]; // extract
  /*# maindec.vhd:39:25 */
  assign n265 = controls[9]; // extract
  /*# maindec.vhd:40:25 */
  assign n266 = controls[8]; // extract
  /*# maindec.vhd:41:25 */
  assign n267 = controls[7:5]; // extract
  /*# maindec.vhd:42:25 */
  assign n268 = controls[4]; // extract
  /*# maindec.vhd:43:25 */
  assign n269 = controls[3]; // extract
  /*# maindec.vhd:44:25 */
  assign n270 = controls[2]; // extract
  /*# maindec.vhd:45:25 */
  assign n271 = controls[1:0]; // extract
endmodule

module datapath_Bstructural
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
  wire [3:0] n162;
  wire [25:0] n163;
  wire [29:0] n164;
  wire [31:0] n166;
  wire [31:0] pc_reg_inst_n167;
  localparam [31:0] n170 = 32'b00000000000000000000000000000100;
  wire [31:0] pc_add4_n171;
  wire [31:0] imm_sh_n174;
  wire [31:0] pc_add_br_n177;
  wire [31:0] pc_br_mux_n180;
  wire [31:0] pc_jmp_mux_n183;
  wire n186;
  wire n187;
  wire [15:0] n188;
  wire [31:0] sign_ext_n189;
  wire [4:0] n192;
  wire [4:0] n193;
  wire [4:0] wr_reg_mux_n194;
  wire [4:0] n197;
  wire [4:0] n198;
  wire [31:0] rf_inst_n199;
  wire [31:0] rf_inst_n200;
  wire [31:0] alusrc_mux_n205;
  wire alu_inst_n208;
  wire alu_inst_n209;
  wire [31:0] alu_inst_n210;
  wire [31:0] res_mux_n217;
  assign zero = alu_inst_n208; //(module output)
  assign ltflag = alu_inst_n209; //(module output)
  assign pc = pc_i; //(module output)
  assign aluout = aluout_i; //(module output)
  assign writedata = writedata_i; //(module output)
  /*# datapath.vhd:89:12 */
  assign writereg = wr_reg_mux_n194; // (signal)
  /*# datapath.vhd:90:12 */
  assign pc_i = pc_reg_inst_n167; // (signal)
  /*# datapath.vhd:91:12 */
  assign pcnext = pc_jmp_mux_n183; // (signal)
  /*# datapath.vhd:92:12 */
  assign pcnextbr = pc_br_mux_n180; // (signal)
  /*# datapath.vhd:93:12 */
  assign pcplus4 = pc_add4_n171; // (signal)
  /*# datapath.vhd:94:12 */
  assign pcbranch = pc_add_br_n177; // (signal)
  /*# datapath.vhd:95:12 */
  assign pcjump = n166; // (signal)
  /*# datapath.vhd:96:12 */
  assign signimm = sign_ext_n189; // (signal)
  /*# datapath.vhd:97:12 */
  assign signimmsh = imm_sh_n174; // (signal)
  /*# datapath.vhd:98:12 */
  assign srca = rf_inst_n199; // (signal)
  /*# datapath.vhd:98:18 */
  assign srcb = alusrc_mux_n205; // (signal)
  /*# datapath.vhd:99:12 */
  assign result = res_mux_n217; // (signal)
  /*# datapath.vhd:100:12 */
  assign aluout_i = alu_inst_n210; // (signal)
  /*# datapath.vhd:101:12 */
  assign writedata_i = rf_inst_n200; // (signal)
  /*# datapath.vhd:102:12 */
  assign write_en_gated = n187; // (signal)
  /*# datapath.vhd:104:22 */
  assign n162 = pcplus4[31:28]; // extract
  /*# datapath.vhd:104:44 */
  assign n163 = instr[25:0]; // extract
  /*# datapath.vhd:104:37 */
  assign n164 = {n162, n163};
  /*# datapath.vhd:104:58 */
  assign n166 = {n164, 2'b00};
  /*# datapath.vhd:106:5 */
  pc_reg_Bbehavioral_32 pc_reg_inst (
    .clk(clk),
    .reset(reset),
    .d(pcnext),
    .q(pc_reg_inst_n167));
  /*# datapath.vhd:114:5 */
  adder_Bbehavioral pc_add4 (
    .a(pc_i),
    .b(32'b00000000000000000000000000000100),
    .y(pc_add4_n171));
  /*# datapath.vhd:121:5 */
  sl2_Bbehavioral imm_sh (
    .a(signimm),
    .y(imm_sh_n174));
  /*# datapath.vhd:127:5 */
  adder_Bbehavioral pc_add_br (
    .a(pcplus4),
    .b(signimmsh),
    .y(pc_add_br_n177));
  /*# datapath.vhd:134:5 */
  mux2_Bbehavioral_32 pc_br_mux (
    .d0(pcplus4),
    .d1(pcbranch),
    .s(pcsrc),
    .y(pc_br_mux_n180));
  /*# datapath.vhd:143:5 */
  mux2_Bbehavioral_32 pc_jmp_mux (
    .d0(pcnextbr),
    .d1(pcjump),
    .s(jump),
    .y(pc_jmp_mux_n183));
  /*# datapath.vhd:152:37 */
  assign n186 = ~reset;
  /*# datapath.vhd:152:32 */
  assign n187 = regwrite & n186;
  /*# datapath.vhd:156:23 */
  assign n188 = instr[15:0]; // extract
  /*# datapath.vhd:154:5 */
  signext_Bbehavioral sign_ext (
    .a(n188),
    .y(sign_ext_n189));
  /*# datapath.vhd:163:24 */
  assign n192 = instr[20:16]; // extract
  /*# datapath.vhd:164:24 */
  assign n193 = instr[15:11]; // extract
  /*# datapath.vhd:160:5 */
  mux2_Bbehavioral_5 wr_reg_mux (
    .d0(n192),
    .d1(n193),
    .s(regdst),
    .y(wr_reg_mux_n194));
  /*# datapath.vhd:171:32 */
  assign n197 = instr[25:21]; // extract
  /*# datapath.vhd:172:32 */
  assign n198 = instr[20:16]; // extract
  /*# datapath.vhd:169:5 */
  regfile_Bbehavioral rf_inst (
    .read_sel1(n197),
    .read_sel2(n198),
    .write_sel(writereg),
    .write_data(result),
    .write_ena(write_en_gated),
    .clk(clk),
    .data1(rf_inst_n199),
    .data2(rf_inst_n200));
  /*# datapath.vhd:181:5 */
  mux2_Bbehavioral_32 alusrc_mux (
    .d0(writedata_i),
    .d1(signimm),
    .s(alusrc),
    .y(alusrc_mux_n205));
  /*# datapath.vhd:190:5 */
  alu32_Bsynth alu_inst (
    .data1(srca),
    .data2(srcb),
    .aluop(alucontrol),
    .zflag(alu_inst_n208),
    .ltflag(alu_inst_n209),
    .dataout(alu_inst_n210));
  /*# datapath.vhd:200:5 */
  mux2_Bbehavioral_32 res_mux (
    .d0(aluout_i),
    .d1(readdata),
    .s(memtoreg),
    .y(res_mux_n217));
endmodule

module controller_Bstructural
  (input  [5:0] op,
   input  [5:0] funct,
   input  zero,
   input  ltflag,
   output memtoreg,
   output memwrite,
   output pcsrc,
   output alusrc,
   output regdst,
   output regwrite,
   output jump,
   output [3:0] alucontrol);
  wire [1:0] aluop;
  wire [2:0] branch;
  wire md_n112;
  wire md_n113;
  wire [2:0] md_n114;
  wire md_n115;
  wire md_n116;
  wire md_n117;
  wire md_n118;
  wire [1:0] md_n119;
  wire [3:0] ad_n136;
  wire n140;
  wire n142;
  wire n143;
  wire n145;
  wire n146;
  wire n147;
  wire n148;
  wire n150;
  wire n151;
  wire n153;
  wire [4:0] n155;
  reg n156;
  assign memtoreg = md_n112; //(module output)
  assign memwrite = md_n113; //(module output)
  assign pcsrc = n156; //(module output)
  assign alusrc = md_n115; //(module output)
  assign regdst = md_n116; //(module output)
  assign regwrite = md_n117; //(module output)
  assign jump = md_n118; //(module output)
  assign alucontrol = ad_n136; //(module output)
  /*# controller.vhd:44:12 */
  assign aluop = md_n119; // (signal)
  /*# controller.vhd:45:12 */
  assign branch = md_n114; // (signal)
  /*# controller.vhd:47:5 */
  maindec_Bbehavioral md (
    .op(op),
    .memtoreg(md_n112),
    .memwrite(md_n113),
    .branch(md_n114),
    .alusrc(md_n115),
    .regdst(md_n116),
    .regwrite(md_n117),
    .jump(md_n118),
    .aluop(md_n119));
  /*# controller.vhd:60:5 */
  aludec_Bbehavioral ad (
    .funct(funct),
    .aluop(aluop),
    .alucontrol(ad_n136));
  /*# controller.vhd:68:44 */
  assign n140 = branch == 3'b001;
  /*# controller.vhd:69:44 */
  assign n142 = branch == 3'b010;
  /*# controller.vhd:70:22 */
  assign n143 = ltflag | zero;
  /*# controller.vhd:70:44 */
  assign n145 = branch == 3'b011;
  /*# controller.vhd:71:16 */
  assign n146 = ~ltflag;
  /*# controller.vhd:71:33 */
  assign n147 = ~zero;
  /*# controller.vhd:71:28 */
  assign n148 = n146 & n147;
  /*# controller.vhd:71:44 */
  assign n150 = branch == 3'b100;
  /*# controller.vhd:72:15 */
  assign n151 = ~ltflag;
  /*# controller.vhd:72:44 */
  assign n153 = branch == 3'b101;
  /*# controller.vhd:67:5 */
  assign n155 = {n153, n150, n145, n142, n140};
  /*# controller.vhd:67:5 */
  always @*
    case (n155)
      5'b10000: n156 = n151;
      5'b01000: n156 = n148;
      5'b00100: n156 = n143;
      5'b00010: n156 = ltflag;
      5'b00001: n156 = zero;
      default: n156 = 1'b0;
    endcase
endmodule

module dmem_Bbehavioral
  (input  clk,
   input  we,
   input  [31:0] a,
   input  [31:0] wd,
   output [31:0] rd);
  wire [5:0] n84;
  wire [5:0] n93;
  wire [31:0] n102; // mem_rd
  assign rd = n102; //(module output)
  /*# dmem.vhd:23:42 */
  assign n84 = a[7:2]; // extract
  /*# dmem.vhd:28:36 */
  assign n93 = a[7:2]; // extract
  /*# dmem.vhd:28:15 */
  reg [31:0] ram[63:0] ; // memory
  initial begin
    ram[63] = 32'b00000000000000000000000000000000;
    ram[62] = 32'b00000000000000000000000000000000;
    ram[61] = 32'b00000000000000000000000000000000;
    ram[60] = 32'b00000000000000000000000000000000;
    ram[59] = 32'b00000000000000000000000000000000;
    ram[58] = 32'b00000000000000000000000000000000;
    ram[57] = 32'b00000000000000000000000000000000;
    ram[56] = 32'b00000000000000000000000000000000;
    ram[55] = 32'b00000000000000000000000000000000;
    ram[54] = 32'b00000000000000000000000000000000;
    ram[53] = 32'b00000000000000000000000000000000;
    ram[52] = 32'b00000000000000000000000000000000;
    ram[51] = 32'b00000000000000000000000000000000;
    ram[50] = 32'b00000000000000000000000000000000;
    ram[49] = 32'b00000000000000000000000000000000;
    ram[48] = 32'b00000000000000000000000000000000;
    ram[47] = 32'b00000000000000000000000000000000;
    ram[46] = 32'b00000000000000000000000000000000;
    ram[45] = 32'b00000000000000000000000000000000;
    ram[44] = 32'b00000000000000000000000000000000;
    ram[43] = 32'b00000000000000000000000000000000;
    ram[42] = 32'b00000000000000000000000000000000;
    ram[41] = 32'b00000000000000000000000000000000;
    ram[40] = 32'b00000000000000000000000000000000;
    ram[39] = 32'b00000000000000000000000000000000;
    ram[38] = 32'b00000000000000000000000000000000;
    ram[37] = 32'b00000000000000000000000000000000;
    ram[36] = 32'b00000000000000000000000000000000;
    ram[35] = 32'b00000000000000000000000000000000;
    ram[34] = 32'b00000000000000000000000000000000;
    ram[33] = 32'b00000000000000000000000000000000;
    ram[32] = 32'b00000000000000000000000000000000;
    ram[31] = 32'b00000000000000000000000000000000;
    ram[30] = 32'b00000000000000000000000000000000;
    ram[29] = 32'b00000000000000000000000000000000;
    ram[28] = 32'b00000000000000000000000000000000;
    ram[27] = 32'b00000000000000000000000000000000;
    ram[26] = 32'b00000000000000000000000000000000;
    ram[25] = 32'b00000000000000000000000000000000;
    ram[24] = 32'b00000000000000000000000000000000;
    ram[23] = 32'b00000000000000000000000000000000;
    ram[22] = 32'b00000000000000000000000000000000;
    ram[21] = 32'b00000000000000000000000000000000;
    ram[20] = 32'b00000000000000000000000000000000;
    ram[19] = 32'b00000000000000000000000000000000;
    ram[18] = 32'b00000000000000000000000000000000;
    ram[17] = 32'b00000000000000000000000000000000;
    ram[16] = 32'b00000000000000000000000000000000;
    ram[15] = 32'b00000000000000000000000000000000;
    ram[14] = 32'b00000000000000000000000000000000;
    ram[13] = 32'b00000000000000000000000000000000;
    ram[12] = 32'b00000000000000000000000000000000;
    ram[11] = 32'b00000000000000000000000000000000;
    ram[10] = 32'b00000000000000000000000000000000;
    ram[9] = 32'b00000000000000000000000000000000;
    ram[8] = 32'b00000000000000000000000000000000;
    ram[7] = 32'b00000000000000000000000000000000;
    ram[6] = 32'b00000000000000000000000000000000;
    ram[5] = 32'b00000000000000000000000000000000;
    ram[4] = 32'b00000000000000000000000000000000;
    ram[3] = 32'b00000000000000000000000000000000;
    ram[2] = 32'b00000000000000000000000000000000;
    ram[1] = 32'b00000000000000000000000000000000;
    ram[0] = 32'b00000000000000000000000000000000;
    end
  assign n102 = ram[n93];
  always @(posedge clk)
    if (we)
      ram[n84] <= wd;
  /*# dmem.vhd:28:15 */
  /*# dmem.vhd:23:21 */
endmodule

module imem_Bbehavioral
  (input  [31:0] a,
   output [31:0] rd);
  wire [5:0] n69;
  wire [31:0] n78; // mem_rd
  assign rd = n78; //(module output)
  /*# imem.vhd:37:36 */
  assign n69 = a[7:2]; // extract
  /*# imem.vhd:37:15 */
  reg [31:0] n76[63:0] ; // memory
  initial begin
    n76[63] = 32'b00000000000000000000000000000000;
    n76[62] = 32'b00000000000000000000000000000000;
    n76[61] = 32'b00000000000000000000000000000000;
    n76[60] = 32'b00000000000000000000000000000000;
    n76[59] = 32'b00000000000000000000000000000000;
    n76[58] = 32'b00000000000000000000000000000000;
    n76[57] = 32'b00000000000000000000000000000000;
    n76[56] = 32'b00000000000000000000000000000000;
    n76[55] = 32'b00000000000000000000000000000000;
    n76[54] = 32'b00000000000000000000000000000000;
    n76[53] = 32'b00000000000000000000000000000000;
    n76[52] = 32'b00000000000000000000000000000000;
    n76[51] = 32'b00000000000000000000000000000000;
    n76[50] = 32'b00000000000000000000000000000000;
    n76[49] = 32'b00000000000000000000000000000000;
    n76[48] = 32'b00000000000000000000000000000000;
    n76[47] = 32'b00000000000000000000000000000000;
    n76[46] = 32'b00000000000000000000000000000000;
    n76[45] = 32'b00000000000000000000000000000000;
    n76[44] = 32'b00000000000000000000000000000000;
    n76[43] = 32'b00000000000000000000000000000000;
    n76[42] = 32'b00000000000000000000000000000000;
    n76[41] = 32'b00000000000000000000000000000000;
    n76[40] = 32'b00000000000000000000000000000000;
    n76[39] = 32'b00000000000000000000000000000000;
    n76[38] = 32'b00000000000000000000000000000000;
    n76[37] = 32'b00000000000000000000000000000000;
    n76[36] = 32'b00000000000000000000000000000000;
    n76[35] = 32'b00000000000000000000000000000000;
    n76[34] = 32'b00000000000000000000000000000000;
    n76[33] = 32'b00000000000000000000000000000000;
    n76[32] = 32'b00000000000000000000000000000000;
    n76[31] = 32'b00000000000000000000000000000000;
    n76[30] = 32'b00000000000000000000000000000000;
    n76[29] = 32'b00000000000000000000000000000000;
    n76[28] = 32'b00000000000000000000000000000000;
    n76[27] = 32'b00000000000000000000000000000000;
    n76[26] = 32'b00000000000000000000000000000000;
    n76[25] = 32'b00000000000000000000000000000000;
    n76[24] = 32'b00000000000000000000000000000000;
    n76[23] = 32'b00000000000000000000000000000000;
    n76[22] = 32'b00000000000000000000000000000000;
    n76[21] = 32'b00000000000000000000000000000000;
    n76[20] = 32'b00000000000000000000000000000000;
    n76[19] = 32'b00000000000000000000000000000000;
    n76[18] = 32'b00000000000000000000000000000000;
    n76[17] = 32'b10101100000000100000000001010100;
    n76[16] = 32'b00100000000000100000000000000001;
    n76[15] = 32'b00001000000000000000000000010001;
    n76[14] = 32'b10001100000000100000000001010000;
    n76[13] = 32'b10101100011001110000000001000100;
    n76[12] = 32'b00000000111000100011100000100010;
    n76[11] = 32'b00000000100001010011100000100000;
    n76[10] = 32'b00000000111000100010000000101010;
    n76[9] = 32'b00100000000001010000000000000000;
    n76[8] = 32'b00010000100000000000000000000001;
    n76[7] = 32'b00000000011001000010000000101010;
    n76[6] = 32'b00010000101001110000000000001010;
    n76[5] = 32'b00000000101001000010100000100000;
    n76[4] = 32'b00000000011001000010100000100100;
    n76[3] = 32'b00000000111000100010000000100101;
    n76[2] = 32'b00100000011001111111111111110111;
    n76[1] = 32'b00100000000000110000000000001100;
    n76[0] = 32'b00100000000000100000000000000101;
    end
  assign n78 = n76[n69];
  /*# imem.vhd:37:15 */
endmodule

module mips_Bstructural
  (input  clk,
   input  reset,
   output [31:0] pc,
   input  [31:0] instr,
   output memwrite,
   output [31:0] aluout,
   output [31:0] writedata,
   input  [31:0] readdata);
  wire memtoreg;
  wire alusrc;
  wire regdst;
  wire regwrite;
  wire jump;
  wire pcsrc;
  wire zero;
  wire ltflag;
  wire memwrite_i;
  wire [3:0] alucontrol;
  wire [5:0] n25;
  wire [5:0] n26;
  wire ctrl_n27;
  wire ctrl_n28;
  wire ctrl_n29;
  wire ctrl_n30;
  wire ctrl_n31;
  wire ctrl_n32;
  wire ctrl_n33;
  wire [3:0] ctrl_n34;
  wire dp_n51;
  wire dp_n52;
  wire [31:0] dp_n53;
  wire [31:0] dp_n54;
  wire [31:0] dp_n55;
  wire n66;
  wire n67;
  assign pc = dp_n53; //(module output)
  assign memwrite = n67; //(module output)
  assign aluout = dp_n54; //(module output)
  assign writedata = dp_n55; //(module output)
  /*# mips.vhd:54:12 */
  assign memtoreg = ctrl_n27; // (signal)
  /*# mips.vhd:54:22 */
  assign alusrc = ctrl_n30; // (signal)
  /*# mips.vhd:54:30 */
  assign regdst = ctrl_n31; // (signal)
  /*# mips.vhd:54:38 */
  assign regwrite = ctrl_n32; // (signal)
  /*# mips.vhd:54:48 */
  assign jump = ctrl_n33; // (signal)
  /*# mips.vhd:54:54 */
  assign pcsrc = ctrl_n29; // (signal)
  /*# mips.vhd:54:61 */
  assign zero = dp_n51; // (signal)
  /*# mips.vhd:54:67 */
  assign ltflag = dp_n52; // (signal)
  /*# mips.vhd:55:12 */
  assign memwrite_i = ctrl_n28; // (signal)
  /*# mips.vhd:56:12 */
  assign alucontrol = ctrl_n34; // (signal)
  /*# mips.vhd:60:32 */
  assign n25 = instr[31:26]; // extract
  /*# mips.vhd:61:32 */
  assign n26 = instr[5:0]; // extract
  /*# mips.vhd:58:5 */
  controller_Bstructural ctrl (
    .op(n25),
    .funct(n26),
    .zero(zero),
    .ltflag(ltflag),
    .memtoreg(ctrl_n27),
    .memwrite(ctrl_n28),
    .pcsrc(ctrl_n29),
    .alusrc(ctrl_n30),
    .regdst(ctrl_n31),
    .regwrite(ctrl_n32),
    .jump(ctrl_n33),
    .alucontrol(ctrl_n34));
  /*# mips.vhd:74:5 */
  datapath_Bstructural dp (
    .clk(clk),
    .reset(reset),
    .memtoreg(memtoreg),
    .pcsrc(pcsrc),
    .alusrc(alusrc),
    .regdst(regdst),
    .regwrite(regwrite),
    .jump(jump),
    .alucontrol(alucontrol),
    .instr(instr),
    .readdata(readdata),
    .zero(dp_n51),
    .ltflag(dp_n52),
    .pc(dp_n53),
    .aluout(dp_n54),
    .writedata(dp_n55));
  /*# mips.vhd:94:33 */
  assign n66 = ~reset;
  /*# mips.vhd:94:28 */
  assign n67 = memwrite_i & n66;
endmodule

module Main_module
  (input  CLK,
   input  RST,
   output [31:0] Writedata,
   output [31:0] dataadr,
   output memwrite);
  wire [31:0] pc;
  wire [31:0] instr;
  wire [31:0] readdata;
  wire [31:0] aluout_i;
  wire [31:0] writedata_i;
  wire memwrite_i;
  wire [31:0] cpu_n3;
  wire cpu_n4;
  wire [31:0] cpu_n5;
  wire [31:0] cpu_n6;
  wire [31:0] imem_inst_n15;
  wire [31:0] dmem_inst_n18;
  assign Writedata = writedata_i; //(module output)
  assign dataadr = aluout_i; //(module output)
  assign memwrite = memwrite_i; //(module output)
  /*# Main_module.vhd:44:12 */
  assign pc = cpu_n3; // (signal)
  /*# Main_module.vhd:44:16 */
  assign instr = imem_inst_n15; // (signal)
  /*# Main_module.vhd:44:23 */
  assign readdata = dmem_inst_n18; // (signal)
  /*# Main_module.vhd:45:12 */
  assign aluout_i = cpu_n5; // (signal)
  /*# Main_module.vhd:45:22 */
  assign writedata_i = cpu_n6; // (signal)
  /*# Main_module.vhd:46:12 */
  assign memwrite_i = cpu_n4; // (signal)
  /*# Main_module.vhd:48:5 */
  mips_Bstructural cpu (
    .clk(CLK),
    .reset(RST),
    .instr(instr),
    .readdata(readdata),
    .pc(cpu_n3),
    .memwrite(cpu_n4),
    .aluout(cpu_n5),
    .writedata(cpu_n6));
  /*# Main_module.vhd:60:5 */
  imem_Bbehavioral imem_inst (
    .a(pc),
    .rd(imem_inst_n15));
  /*# Main_module.vhd:66:5 */
  dmem_Bbehavioral dmem_inst (
    .clk(CLK),
    .we(memwrite_i),
    .a(aluout_i),
    .wd(writedata_i),
    .rd(dmem_inst_n18));
endmodule

