#!/usr/bin/env python3
"""
Generate N-input, 1-bit popcount netlists in five styles + wrapper + testbenches.

  beh    : behavioural 'for' loop sum  (what Vivado infers by itself)
  rca    : balanced tree of ripple-carry adders (width grows per level)
  csa    : Wallace-style 3:2 (full/half adder) column compression + final CPA
  c42    : 4:2-compressor-only column compression + final CPA
  hybrid : L layers of 4:2 compressors, then 3:2 CSA tree, then final CPA
           (the architecture of the paper, generalised to any N)

usage: python3 gen_popcount.py N [--layers 2] [--outdir ../rtl] [--tbdir ../tb]
       python3 gen_popcount.py 64 --alias popcount_core --alias-style hybrid
"""
import argparse, os

class Builder:
    def __init__(self):
        self.lines, self.k = [], 0
    def w(self, p="n"):
        self.k += 1; n = f"{p}{self.k}"; self.lines.append(f"  wire {n};"); return n
    def fa(self, a, b, c):
        s, co = self.w("s"), self.w("c")
        self.lines.append(f"  full_adder  u_fa{self.k}(.a({a}),.b({b}),.cin({c}),.sum({s}),.cout({co}));")
        return s, co
    def ha(self, a, b):
        s, co = self.w("s"), self.w("c")
        self.lines.append(f"  half_adder  u_ha{self.k}(.a({a}),.b({b}),.sum({s}),.cout({co}));")
        return s, co
    def c42(self, a, b, c, d, cin):
        s, ca, co = self.w("s"), self.w("k"), self.w("o")
        self.lines.append(f"  compressor_4to2 u_c{self.k}(.a({a}),.b({b}),.c({c}),.d({d}),.cin({cin}),"
                          f".sum({s}),.carry({ca}),.cout({co}));")
        return s, ca, co

def height(cols): return max((len(c) for c in cols), default=0)

def csa_stage(B, cols):
    new = [[] for _ in range(len(cols) + 1)]
    for c, bits in enumerate(cols):
        i = 0
        while len(bits) - i >= 3:
            s, co = B.fa(*bits[i:i+3]); new[c].append(s); new[c+1].append(co); i += 3
        new[c].extend(bits[i:])
    while new and not new[-1]: new.pop()
    return new

def c42_stage(B, cols, pad):
    new = [[] for _ in range(len(cols) + 2)]
    pending = []                      # couts from column c-1 (weight 2^c)
    for c, bits in enumerate(cols):
        nxt, i = [], 0
        while (len(bits) - i >= 4) or (pad and len(bits) - i == 3):
            grp = bits[i:i+4]; i += 4
            d = grp[3] if len(grp) == 4 else "1'b0"
            cin = pending.pop() if pending else "1'b0"
            s, ca, co = B.c42(grp[0], grp[1], grp[2], d, cin)
            new[c].append(s); new[c+1].append(ca); nxt.append(co)
        new[c].extend(bits[i:]); new[c].extend(pending)   # unused couts stay in column c
        pending = nxt
    new[len(cols)].extend(pending)
    while new and not new[-1]: new.pop()
    return new

def cpa(B, cols, W):
    a = [(c[0] if len(c) > 0 else "1'b0") for c in cols]
    b = [(c[1] if len(c) > 1 else "1'b0") for c in cols]
    a = (a + ["1'b0"] * W)[:W]; b = (b + ["1'b0"] * W)[:W]
    B.lines.append(f"  wire [{W-1}:0] opa = {{{','.join(reversed(a))}}};")
    B.lines.append(f"  wire [{W-1}:0] opb = {{{','.join(reversed(b))}}};")
    B.lines.append(f"  assign y = opa + opb;   // single carry-propagate adder (maps to CARRY4)")

def column_netlist(N, style, layers):
    W = N.bit_length(); B = Builder()
    cols = [[f"x[{i}]" for i in range(N)]]
    if style == "csa":
        while height(cols) > 2: cols = csa_stage(B, cols)
    elif style == "c42":
        while height(cols) > 2: cols = c42_stage(B, cols, pad=True)
    elif style == "hybrid":
        for _ in range(layers):
            if height(cols) >= 4: cols = c42_stage(B, cols, pad=False)
        while height(cols) > 2: cols = csa_stage(B, cols)
    cpa(B, cols, W)
    return W, B.lines

def rca_tree(N):
    W = N.bit_length(); L = []; k = 0
    vec = [(f"x[{i}]", 1) for i in range(N)]
    while len(vec) > 1:
        nv = []
        for j in range(0, len(vec) - 1, 2):
            (a, wa), (b, wb) = vec[j], vec[j+1]; w = max(wa, wb); k += 1
            L.append(f"  wire [{w-1}:0] ea{k} = {{{{{w-wa}{{1'b0}}}}, {a}}};")
            L.append(f"  wire [{w-1}:0] eb{k} = {{{{{w-wb}{{1'b0}}}}, {b}}};")
            L.append(f"  wire [{w-1}:0] sm{k}; wire co{k};")
            L.append(f"  rca #(.W({w})) u_rca{k}(.a(ea{k}),.b(eb{k}),.sum(sm{k}),.cout(co{k}));")
            L.append(f"  wire [{w}:0] r{k} = {{co{k}, sm{k}}};")
            nv.append((f"r{k}", w + 1))
        if len(vec) % 2: nv.append(vec[-1])
        vec = nv
    L.append(f"  assign y = {vec[0][0]};")
    return W, L

def emit_module(N, style, layers):
    name = f"pc_{style}_{N}"; W = N.bit_length()
    hdr = f"module {name}(input [{N-1}:0] x, output [{W-1}:0] y);"
    if style == "beh":
        body = [f"  integer i; reg [{W-1}:0] cnt;",
                "  always @* begin cnt = 0; for (i = 0; i < %d; i = i + 1) cnt = cnt + x[i]; end" % N,
                "  assign y = cnt;"]
    elif style == "rca":
        _, body = rca_tree(N)
    else:
        _, body = column_netlist(N, style, layers)
    return name, W, "\n".join([hdr] + body + ["endmodule", ""])

def emit_top(name, N, W, style):
    t = f"top_{style}_{N}"
    return t, f"""module {t}(input clk, input [{N-1}:0] x_in, output reg [{W-1}:0] y_out);
  // registered wrapper -> reg-to-reg timing / meaningful Fmax + power
  reg [{N-1}:0] x_q; wire [{W-1}:0] y;
  {name} dut(.x(x_q), .y(y));
  always @(posedge clk) begin x_q <= x_in; y_out <= y; end
endmodule
"""

def emit_tb(N, styles):
    W = N.bit_length()
    decl = "\n".join(f"  wire [{W-1}:0] y_{s}; pc_{s}_{N} d_{s}(.x(x), .y(y_{s}));" for s in styles)
    chk = "\n".join(f"    if (y_{s} !== exp) begin errs = errs + 1; if (errs < 10) $display(\"FAIL {s} N={N} x=%b exp=%0d got=%0d\", x, exp, y_{s}); end" for s in styles)
    return f"""`timescale 1ns/1ps
module tb_popcount_{N};
  reg [{N-1}:0] x; integer i, n, errs, tests;
{decl}
  function integer count(input [{N-1}:0] v); integer j; begin count = 0;
    for (j = 0; j < {N}; j = j + 1) count = count + v[j]; end endfunction
  integer exp;
  task check; begin #1; exp = count(x); tests = tests + 1;
{chk}
  end endtask
  initial begin
    errs = 0; tests = 0;
    x = 0; check; x = ~x; check;
    for (i = 0; i < {N}; i = i + 1) begin x = 0; x[i] = 1; check; x = ~x; check; end
    for (i = 0; i < {N}; i = i + 1) begin x = {{{N}{{1'b0}}}}; x = ({{{N}{{1'b1}}}}) >> ({N}-1-i); check; end
    if ({N} <= 16) begin for (n = 0; n < (1<<{N}); n = n + 1) begin x = n; check; end end
    else begin for (n = 0; n < 50000; n = n + 1) begin
      x = {{ {', '.join(['$random']*((N+31)//32))} }}; check; end end
    if (errs == 0) $display("PASS N={N}: %0d vectors, all {len(styles)} styles match", tests);
    else $display("FAILED N={N}: %0d errors", errs);
    $finish;
  end
endmodule
"""

def emit_tb_power(t, N, W):
    return f"""`timescale 1ns/1ps
module tb_power_{t};
  reg clk = 0; reg [{N-1}:0] x_in; wire [{W-1}:0] y_out; integer i;
  {t} dut(.clk(clk), .x_in(x_in), .y_out(y_out));
  always #2 clk = ~clk;                       // 250 MHz
  initial begin
    x_in = 0;
    for (i = 0; i < 4000; i = i + 1) begin
      @(negedge clk); x_in = {{ {', '.join(['$random']*((N+31)//32))} }};   // ~50% toggle activity
    end
    $finish;
  end
endmodule
"""

if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("N", type=int); ap.add_argument("--layers", type=int, default=2)
    ap.add_argument("--outdir", default="../rtl"); ap.add_argument("--tbdir", default="../tb")
    ap.add_argument("--alias"); ap.add_argument("--alias-style", default="hybrid")
    a = ap.parse_args(); N = a.N
    styles = ["beh", "rca", "csa", "c42", "hybrid"]
    os.makedirs(a.outdir, exist_ok=True); os.makedirs(a.tbdir, exist_ok=True)
    if a.alias:
        name, W, txt = emit_module(N, a.alias_style, a.layers)
        open(f"{a.outdir}/pc_{a.alias_style}_{N}.v", "w").write(txt)
        open(f"{a.outdir}/{a.alias}.v", "w").write(
            f"module {a.alias}(input [{N-1}:0] x, output [{W-1}:0] y);\n  {name} u(.x(x), .y(y));\nendmodule\n")
        print(f"alias {a.alias} -> {name}"); raise SystemExit
    for s in styles:
        name, W, txt = emit_module(N, s, a.layers)
        open(f"{a.outdir}/{name}.v", "w").write(txt)
        t, top = emit_top(name, N, W, s)
        open(f"{a.outdir}/{t}.v", "w").write(top)
        open(f"{a.tbdir}/tb_power_{t}.v", "w").write(emit_tb_power(t, N, W))
    open(f"{a.tbdir}/tb_popcount_{N}.v", "w").write(emit_tb(N, styles))
    print(f"generated N={N}")
