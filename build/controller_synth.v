module aludec_Bbehavioral
  (input  [5:0] funct,
   input  [1:0] aluop,
   output [3:0] alucontrol);
  wire n91;
  wire n93;
  wire n95;
  wire n97;
  wire n99;
  wire n101;
  wire n103;
  wire n105;
  wire [5:0] n106;
  reg [3:0] n114;
  wire [1:0] n115;
  reg [3:0] n118;
  assign alucontrol = n118; //(module output)
  /*# aludec.vhd:17:13 */
  assign n91 = aluop == 2'b00;
  /*# aludec.vhd:18:13 */
  assign n93 = aluop == 2'b01;
  /*# aludec.vhd:21:21 */
  assign n95 = funct == 6'b100000;
  /*# aludec.vhd:22:21 */
  assign n97 = funct == 6'b100010;
  /*# aludec.vhd:23:21 */
  assign n99 = funct == 6'b100100;
  /*# aludec.vhd:24:21 */
  assign n101 = funct == 6'b100101;
  /*# aludec.vhd:25:21 */
  assign n103 = funct == 6'b101010;
  /*# aludec.vhd:26:21 */
  assign n105 = funct == 6'b100111;
  /*# aludec.vhd:20:17 */
  assign n106 = {n105, n103, n101, n99, n97, n95};
  /*# aludec.vhd:20:17 */
  always @*
    case (n106)
      6'b100000: n114 = 4'b1100;
      6'b010000: n114 = 4'b0111;
      6'b001000: n114 = 4'b0001;
      6'b000100: n114 = 4'b0000;
      6'b000010: n114 = 4'b0110;
      6'b000001: n114 = 4'b0010;
      default: n114 = 4'b0000;
    endcase
  /*# aludec.vhd:16:9 */
  assign n115 = {n93, n91};
  /*# aludec.vhd:16:9 */
  always @*
    case (n115)
      2'b10: n118 = 4'b0110;
      2'b01: n118 = 4'b0010;
      default: n118 = n114;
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
  wire n46;
  wire n48;
  wire n50;
  wire n52;
  wire n54;
  wire n56;
  wire n58;
  wire n60;
  wire n62;
  wire n64;
  wire [9:0] n65;
  reg [10:0] n77;
  wire n79;
  wire n80;
  wire n81;
  wire [2:0] n82;
  wire n83;
  wire n84;
  wire n85;
  wire [1:0] n86;
  assign memtoreg = n84; //(module output)
  assign memwrite = n83; //(module output)
  assign branch = n82; //(module output)
  assign alusrc = n81; //(module output)
  assign regdst = n80; //(module output)
  assign regwrite = n79; //(module output)
  assign jump = n85; //(module output)
  assign aluop = n86; //(module output)
  /*# maindec.vhd:19:12 */
  assign controls = n77; // (signal)
  /*# maindec.vhd:24:13 */
  assign n46 = op == 6'b000000;
  /*# maindec.vhd:25:13 */
  assign n48 = op == 6'b100011;
  /*# maindec.vhd:26:13 */
  assign n50 = op == 6'b101011;
  /*# maindec.vhd:27:13 */
  assign n52 = op == 6'b001000;
  /*# maindec.vhd:28:13 */
  assign n54 = op == 6'b000010;
  /*# maindec.vhd:29:13 */
  assign n56 = op == 6'b000100;
  /*# maindec.vhd:30:13 */
  assign n58 = op == 6'b000101;
  /*# maindec.vhd:31:13 */
  assign n60 = op == 6'b000110;
  /*# maindec.vhd:32:13 */
  assign n62 = op == 6'b000111;
  /*# maindec.vhd:33:13 */
  assign n64 = op == 6'b000001;
  /*# maindec.vhd:23:9 */
  assign n65 = {n64, n62, n60, n58, n56, n54, n52, n50, n48, n46};
  /*# maindec.vhd:23:9 */
  always @*
    case (n65)
      10'b1000000000: n77 = 11'b00010100001;
      10'b0100000000: n77 = 11'b00010000001;
      10'b0010000000: n77 = 11'b00001100001;
      10'b0001000000: n77 = 11'b00001000001;
      10'b0000100000: n77 = 11'b00000100001;
      10'b0000010000: n77 = 11'b00000000100;
      10'b0000001000: n77 = 11'b10100000000;
      10'b0000000100: n77 = 11'b00100010000;
      10'b0000000010: n77 = 11'b10100001000;
      10'b0000000001: n77 = 11'b11000000010;
      default: n77 = 11'b00000000000;
    endcase
  /*# maindec.vhd:38:25 */
  assign n79 = controls[10]; // extract
  /*# maindec.vhd:39:25 */
  assign n80 = controls[9]; // extract
  /*# maindec.vhd:40:25 */
  assign n81 = controls[8]; // extract
  /*# maindec.vhd:41:25 */
  assign n82 = controls[7:5]; // extract
  /*# maindec.vhd:42:25 */
  assign n83 = controls[4]; // extract
  /*# maindec.vhd:43:25 */
  assign n84 = controls[3]; // extract
  /*# maindec.vhd:44:25 */
  assign n85 = controls[2]; // extract
  /*# maindec.vhd:45:25 */
  assign n86 = controls[1:0]; // extract
endmodule

module controller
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
  wire \md.memtoreg ;
  wire \md.memwrite ;
  wire \md.alusrc ;
  wire \md.regdst ;
  wire \md.regwrite ;
  wire \md.jump ;
  wire [3:0] \ad.alucontrol ;
  wire n18;
  wire n20;
  wire n21;
  wire n23;
  wire n24;
  wire n25;
  wire n26;
  wire n28;
  wire n29;
  wire n31;
  wire [4:0] n33;
  reg n34;
  assign memtoreg = \md.memtoreg ; //(module output)
  assign memwrite = \md.memwrite ; //(module output)
  assign pcsrc = n34; //(module output)
  assign alusrc = \md.alusrc ; //(module output)
  assign regdst = \md.regdst ; //(module output)
  assign regwrite = \md.regwrite ; //(module output)
  assign jump = \md.jump ; //(module output)
  assign alucontrol = \ad.alucontrol ; //(module output)
  /*# controller.vhd:25:5 */
  maindec_Bbehavioral md (
    .op(op),
    .memtoreg(\md.memtoreg ),
    .memwrite(\md.memwrite ),
    .branch(branch),
    .alusrc(\md.alusrc ),
    .regdst(\md.regdst ),
    .regwrite(\md.regwrite ),
    .jump(\md.jump ),
    .aluop(aluop));
  /*# controller.vhd:38:5 */
  aludec_Bbehavioral ad (
    .funct(funct),
    .aluop(aluop),
    .alucontrol(\ad.alucontrol ));
  /*# controller.vhd:46:44 */
  assign n18 = branch == 3'b001;
  /*# controller.vhd:47:44 */
  assign n20 = branch == 3'b010;
  /*# controller.vhd:48:22 */
  assign n21 = ltflag | zero;
  /*# controller.vhd:48:44 */
  assign n23 = branch == 3'b011;
  /*# controller.vhd:49:16 */
  assign n24 = ~ltflag;
  /*# controller.vhd:49:33 */
  assign n25 = ~zero;
  /*# controller.vhd:49:28 */
  assign n26 = n24 & n25;
  /*# controller.vhd:49:44 */
  assign n28 = branch == 3'b100;
  /*# controller.vhd:50:15 */
  assign n29 = ~ltflag;
  /*# controller.vhd:50:44 */
  assign n31 = branch == 3'b101;
  /*# controller.vhd:45:5 */
  assign n33 = {n31, n28, n23, n20, n18};
  /*# controller.vhd:45:5 */
  always @*
    case (n33)
      5'b10000: n34 = n29;
      5'b01000: n34 = n26;
      5'b00100: n34 = n21;
      5'b00010: n34 = ltflag;
      5'b00001: n34 = zero;
      default: n34 = 1'b0;
    endcase
endmodule

