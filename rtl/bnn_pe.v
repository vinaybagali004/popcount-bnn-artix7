// One BNN processing element: SIMD XNOR + popcount per cycle, accumulate over chunks,
// threshold (batch-norm folded) -> 1-bit output.
// Needs a module named popcount_core (N=SIMD) -> generate with:
//   python3 gen/gen_popcount.py 64 --alias popcount_core --alias-style hybrid
// Padding rule when #inputs is not a multiple of SIMD: pad activation with 0 and weight with 1 (XNOR = 0).
module bnn_pe #(parameter SIMD = 64, PW = 7, AW = 16)(
  input clk,
  input valid, first, last,           // one chunk per cycle; first/last flag chunk 0 / final chunk
  input [SIMD-1:0] act, wgt,
  input [AW-1:0] thresh, input flip,  // flip=1 when BN gamma<0 (inequality reversed)
  output reg out_valid, output reg out_bit);

  wire [SIMD-1:0] xn = ~(act ^ wgt);
  wire [PW-1:0] pcnt;
  popcount_core pc(.x(xn), .y(pcnt));

  reg [PW-1:0] pc_q; reg v_q, f_q, l_q; reg [AW-1:0] acc, nxt;
  always @(posedge clk) begin
    v_q <= valid; f_q <= first; l_q <= last; pc_q <= pcnt; out_valid <= 1'b0;
    if (v_q) begin
      nxt = f_q ? {{(AW-PW){1'b0}}, pc_q} : acc + pc_q;
      acc <= nxt;
      if (l_q) begin out_valid <= 1'b1; out_bit <= flip ? (nxt < thresh) : (nxt >= thresh); end
    end
  end
endmodule
