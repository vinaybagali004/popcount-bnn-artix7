`timescale 1ns/1ps
module tb_popcount_128;
  reg [127:0] x; integer i, n, errs, tests;
  wire [7:0] y_beh; pc_beh_128 d_beh(.x(x), .y(y_beh));
  wire [7:0] y_rca; pc_rca_128 d_rca(.x(x), .y(y_rca));
  wire [7:0] y_csa; pc_csa_128 d_csa(.x(x), .y(y_csa));
  wire [7:0] y_c42; pc_c42_128 d_c42(.x(x), .y(y_c42));
  wire [7:0] y_hybrid; pc_hybrid_128 d_hybrid(.x(x), .y(y_hybrid));
  function integer count(input [127:0] v); integer j; begin count = 0;
    for (j = 0; j < 128; j = j + 1) count = count + v[j]; end endfunction
  integer exp;
  task check; begin #1; exp = count(x); tests = tests + 1;
    if (y_beh !== exp) begin errs = errs + 1; if (errs < 10) $display("FAIL beh N=128 x=%b exp=%0d got=%0d", x, exp, y_beh); end
    if (y_rca !== exp) begin errs = errs + 1; if (errs < 10) $display("FAIL rca N=128 x=%b exp=%0d got=%0d", x, exp, y_rca); end
    if (y_csa !== exp) begin errs = errs + 1; if (errs < 10) $display("FAIL csa N=128 x=%b exp=%0d got=%0d", x, exp, y_csa); end
    if (y_c42 !== exp) begin errs = errs + 1; if (errs < 10) $display("FAIL c42 N=128 x=%b exp=%0d got=%0d", x, exp, y_c42); end
    if (y_hybrid !== exp) begin errs = errs + 1; if (errs < 10) $display("FAIL hybrid N=128 x=%b exp=%0d got=%0d", x, exp, y_hybrid); end
  end endtask
  initial begin
    errs = 0; tests = 0;
    x = 0; check; x = ~x; check;
    for (i = 0; i < 128; i = i + 1) begin x = 0; x[i] = 1; check; x = ~x; check; end
    for (i = 0; i < 128; i = i + 1) begin x = {128{1'b0}}; x = ({128{1'b1}}) >> (128-1-i); check; end
    if (128 <= 16) begin for (n = 0; n < (1<<128); n = n + 1) begin x = n; check; end end
    else begin for (n = 0; n < 50000; n = n + 1) begin
      x = { $random, $random, $random, $random }; check; end end
    if (errs == 0) $display("PASS N=128: %0d vectors, all 5 styles match", tests);
    else $display("FAILED N=128: %0d errors", errs);
    $finish;
  end
endmodule
