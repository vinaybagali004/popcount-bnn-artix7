module pc_beh_128(input [127:0] x, output [7:0] y);
  integer i; reg [7:0] cnt;
  always @* begin cnt = 0; for (i = 0; i < 128; i = i + 1) cnt = cnt + x[i]; end
  assign y = cnt;
endmodule
