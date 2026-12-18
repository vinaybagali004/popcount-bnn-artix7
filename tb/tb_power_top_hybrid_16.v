`timescale 1ns/1ps
module tb_power_top_hybrid_16;
  reg clk = 0; reg [15:0] x_in; wire [4:0] y_out; integer i;
  top_hybrid_16 dut(.clk(clk), .x_in(x_in), .y_out(y_out));
  always #2 clk = ~clk;                       // 250 MHz
  initial begin
    x_in = 0;
    for (i = 0; i < 4000; i = i + 1) begin
      @(negedge clk); x_in = { $random };   // ~50% toggle activity
    end
    $finish;
  end
endmodule
