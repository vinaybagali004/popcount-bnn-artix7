module top_hybrid_64(input clk, input [63:0] x_in, output reg [6:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [63:0] x_q; wire [6:0] y;
  pc_hybrid_64 dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
