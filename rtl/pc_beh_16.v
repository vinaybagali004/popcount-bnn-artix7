module pc_beh_16(input [15:0] x, output [4:0] y);
  integer i; reg [4:0] cnt;
  always @* begin cnt = 0; for (i = 0; i < 16; i = i + 1) cnt = cnt + x[i]; end
  assign y = cnt;
endmodule
