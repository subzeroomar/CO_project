module lwr_merge
  (input  [31:0] mem_word,
   input  [31:0] rt_word,
   input  [1:0] byte_off,
   output [31:0] y);
  wire n2;
  wire [7:0] n3;
  wire [23:0] n4;
  wire [31:0] n5;
  wire n7;
  wire [15:0] n8;
  wire [15:0] n9;
  wire [31:0] n10;
  wire n12;
  wire [23:0] n13;
  wire [7:0] n14;
  wire [31:0] n15;
  wire n17;
  wire [3:0] n18;
  reg [31:0] n19;
  assign y = n19; //(module output)
  /*# lwr_merge.vhd:17:59 */
  assign n2 = byte_off == 2'b00;
  /*# lwr_merge.vhd:18:17 */
  assign n3 = rt_word[31:24]; // extract
  /*# lwr_merge.vhd:18:42 */
  assign n4 = mem_word[31:8]; // extract
  /*# lwr_merge.vhd:18:32 */
  assign n5 = {n3, n4};
  /*# lwr_merge.vhd:18:59 */
  assign n7 = byte_off == 2'b01;
  /*# lwr_merge.vhd:19:17 */
  assign n8 = rt_word[31:16]; // extract
  /*# lwr_merge.vhd:19:42 */
  assign n9 = mem_word[31:16]; // extract
  /*# lwr_merge.vhd:19:32 */
  assign n10 = {n8, n9};
  /*# lwr_merge.vhd:19:59 */
  assign n12 = byte_off == 2'b10;
  /*# lwr_merge.vhd:20:17 */
  assign n13 = rt_word[31:8]; // extract
  /*# lwr_merge.vhd:20:42 */
  assign n14 = mem_word[31:24]; // extract
  /*# lwr_merge.vhd:20:32 */
  assign n15 = {n13, n14};
  /*# lwr_merge.vhd:20:59 */
  assign n17 = byte_off == 2'b11;
  /*# lwr_merge.vhd:16:5 */
  assign n18 = {n17, n12, n7, n2};
  /*# lwr_merge.vhd:16:5 */
  always @*
    case (n18)
      4'b1000: n19 = n15;
      4'b0100: n19 = n10;
      4'b0010: n19 = n5;
      4'b0001: n19 = mem_word;
      default: n19 = mem_word;
    endcase
endmodule

