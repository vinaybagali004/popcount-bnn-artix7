module pc_beh_64(input [63:0] x, output [6:0] y);
  integer i; reg [6:0] cnt;
  always @* begin cnt = 0; for (i = 0; i < 64; i = i + 1) cnt = cnt + x[i]; end
  assign y = cnt;
endmodule
