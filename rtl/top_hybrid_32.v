module top_hybrid_32(input clk, input [31:0] x_in, output reg [5:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [31:0] x_q; wire [5:0] y;
  pc_hybrid_32 dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
