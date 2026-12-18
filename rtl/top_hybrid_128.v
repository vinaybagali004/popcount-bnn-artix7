module top_hybrid_128(input clk, input [127:0] x_in, output reg [7:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [127:0] x_q; wire [7:0] y;
  pc_hybrid_128 dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
