module top_hybrid_16(input clk, input [15:0] x_in, output reg [4:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [15:0] x_q; wire [4:0] y;
  pc_hybrid_16 dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
