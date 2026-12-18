module pc_beh_256(input [255:0] x, output [8:0] y);
  integer i; reg [8:0] cnt;
  always @* begin cnt = 0; for (i = 0; i < 256; i = i + 1) cnt = cnt + x[i]; end
  assign y = cnt;
endmodule
