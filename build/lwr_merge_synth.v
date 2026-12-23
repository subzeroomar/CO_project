module lwr_merge
  (input  [31:0] mem_word,
   input  [31:0] rt_word,
   input  [1:0] byte_off,
   output [31:0] y);
  wire [23:0] n1;
  wire [7:0] n2;
  wire [31:0] n3;
  wire n5;
  wire [15:0] n6;
  wire [15:0] n7;
  wire [31:0] n8;
  wire n10;
  wire [7:0] n11;
  wire [23:0] n12;
  wire [31:0] n13;
  wire n15;
  wire n17;
  wire [3:0] n18;
  reg [31:0] n19;
  assign y = n19; //(module output)
  /*# lwr_merge.vhd:17:17 */
  assign n1 = rt_word[31:8]; // extract
  /*# lwr_merge.vhd:17:42 */
  assign n2 = mem_word[31:24]; // extract
  /*# lwr_merge.vhd:17:32 */
  assign n3 = {n1, n2};
  /*# lwr_merge.vhd:17:59 */
  assign n5 = byte_off == 2'b00;
  /*# lwr_merge.vhd:18:17 */
  assign n6 = rt_word[31:16]; // extract
  /*# lwr_merge.vhd:18:42 */
  assign n7 = mem_word[31:16]; // extract
  /*# lwr_merge.vhd:18:32 */
  assign n8 = {n6, n7};
  /*# lwr_merge.vhd:18:59 */
  assign n10 = byte_off == 2'b01;
  /*# lwr_merge.vhd:19:17 */
  assign n11 = rt_word[31:24]; // extract
  /*# lwr_merge.vhd:19:42 */
  assign n12 = mem_word[31:8]; // extract
  /*# lwr_merge.vhd:19:32 */
  assign n13 = {n11, n12};
  /*# lwr_merge.vhd:19:59 */
  assign n15 = byte_off == 2'b10;
  /*# lwr_merge.vhd:20:59 */
  assign n17 = byte_off == 2'b11;
  /*# lwr_merge.vhd:16:5 */
  assign n18 = {n17, n15, n10, n5};
  /*# lwr_merge.vhd:16:5 */
  always @*
    case (n18)
      4'b1000: n19 = mem_word;
      4'b0100: n19 = n13;
      4'b0010: n19 = n8;
      4'b0001: n19 = n3;
      default: n19 = mem_word;
    endcase
endmodule

