module pc_beh_32(input [31:0] x, output [5:0] y);
  integer i; reg [5:0] cnt;
  always @* begin cnt = 0; for (i = 0; i < 32; i = i + 1) cnt = cnt + x[i]; end
  assign y = cnt;
endmodule
