module popcount_core(input [63:0] x, output [6:0] y);
  pc_beh_64 u(.x(x), .y(y));
endmodule
