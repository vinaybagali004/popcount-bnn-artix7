module top_c42_256(input clk, input [255:0] x_in, output reg [8:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [255:0] x_q; wire [8:0] y;
  pc_c42_256 dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
