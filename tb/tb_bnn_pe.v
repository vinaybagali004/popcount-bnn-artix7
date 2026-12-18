`timescale 1ns/1ps
// Self-checking test: 200-input neuron, SIMD=64 -> 4 chunks (last one padded)
module tb_bnn_pe;
  localparam SIMD = 64, NIN = 200, NCH = 4;
  reg clk = 0; always #2 clk = ~clk;
  reg valid, first, last, flip; reg [SIMD-1:0] act, wgt; reg [15:0] thresh;
  wire ov, ob;
  bnn_pe #(.SIMD(SIMD), .PW(7), .AW(16)) dut(.clk(clk), .valid(valid), .first(first), .last(last),
        .act(act), .wgt(wgt), .thresh(thresh), .flip(flip), .out_valid(ov), .out_bit(ob));
  reg [NCH*SIMD-1:0] A, Wt; integer t, c, i, gold, errs, nbit; reg expb;
  initial begin
    errs = 0; valid = 0; first = 0; last = 0; flip = 0; act = 0; wgt = 0; thresh = 0;
    for (t = 0; t < 300; t = t + 1) begin
      A = {$random,$random,$random,$random,$random,$random,$random,$random};
      Wt = {$random,$random,$random,$random,$random,$random,$random,$random};
      for (i = NIN; i < NCH*SIMD; i = i + 1) begin A[i] = 1'b0; Wt[i] = 1'b1; end  // padding rule
      gold = 0; for (i = 0; i < NIN; i = i + 1) if (A[i] == Wt[i]) gold = gold + 1;
      thresh = 90 + ($random & 31); flip = t[0];
      expb = flip ? (gold < thresh) : (gold >= thresh);
      for (c = 0; c < NCH; c = c + 1) begin
        @(negedge clk); valid = 1; first = (c == 0); last = (c == NCH-1);
        act = A[c*SIMD +: SIMD]; wgt = Wt[c*SIMD +: SIMD];
      end
      @(negedge clk); valid = 0; first = 0; last = 0;
      repeat (4) @(negedge clk);
      if (ob !== expb) begin errs = errs + 1; $display("FAIL t=%0d gold=%0d thr=%0d flip=%0d got=%b", t, gold, thresh, flip, ob); end
    end
    if (errs == 0) $display("PASS bnn_pe: 300 random neurons match golden model"); else $display("FAILED %0d", errs);
    $finish;
  end
endmodule
