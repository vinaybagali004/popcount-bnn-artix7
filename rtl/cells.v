// Basic arithmetic cells shared by all popcount styles
module half_adder(input a, b, output sum, cout);
  assign sum  = a ^ b;
  assign cout = a & b;
endmodule

module full_adder(input a, b, cin, output sum, cout);   // 3:2 compressor
  assign sum  = a ^ b ^ cin;
  assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// 4:2 compressor = two cascaded full adders (paper Fig. 10)
// a+b+c+d+cin = sum + 2*(carry + cout).  cout depends only on a,b,c,
// so there is NO ripple between neighbouring compressors in one stage.
module compressor_4to2(input a, b, c, d, cin, output sum, carry, cout);
  wire s1;
  full_adder fa1(.a(a),  .b(b), .cin(c),   .sum(s1),  .cout(cout));
  full_adder fa2(.a(s1), .b(d), .cin(cin), .sum(sum), .cout(carry));
endmodule

// Ripple-carry adder built from full adders (baseline for the RCA tree)
module rca #(parameter W = 4)(input [W-1:0] a, b, output [W-1:0] sum, output cout);
  wire [W:0] c;
  assign c[0] = 1'b0;
  genvar i;
  generate for (i = 0; i < W; i = i + 1) begin : g
    full_adder fa(.a(a[i]), .b(b[i]), .cin(c[i]), .sum(sum[i]), .cout(c[i+1]));
  end endgenerate
  assign cout = c[W];
endmodule
