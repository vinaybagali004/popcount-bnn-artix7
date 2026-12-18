#!/usr/bin/env python3
"""Rebuild Tables 4-11 of the article from the raw results.

usage:  python analysis/reproduce_tables.py [--results results] [--out results/tables.md]

Inputs
  results/results_all.csv   one row per implementation run (E1-E3, P1, P2)
  results/runs/<tag>/       util.rpt, timing.rpt and power.rpt of every run

Only the Python standard library is needed.
"""
import argparse, csv, math, os, re, statistics as st

STY = ["beh", "rca", "csa", "c42", "hybrid"]
HAND = ["rca", "csa", "c42", "hybrid"]
NS = [16, 32, 64, 128, 256]
DADDA = [2, 3, 4, 6, 9, 13, 19, 28, 42, 63, 94, 141, 211, 316]


def load(path):
    rows = list(csv.DictReader(open(path, newline="")))
    for r in rows:
        r["N"] = int(r["N"])
        for k in ("LUT", "FF", "CARRY4"):
            r[k] = int(r[k])
        for k in ("period_ns", "WNS_ns", "Fmax_MHz"):
            r[k] = float(r[k])
        r["lv"] = int(r["logic_levels"]) if r["logic_levels"] not in ("NA", "") else None
        r["P_mW"] = float(r["dyn_power_W"]) * 1000 if r["dyn_power_W"] not in ("NA", "") else None
    return rows


def tag(r):
    return f"{r['exp']}_{r['style']}_{r['N']}_L{r['L']}_{r['flatten']}_T{r['period_ns']:.1f}_{r['strategy']}"


def sel(rows, **kw):
    return [r for r in rows if all(r[k] == v for k, v in kw.items())]


def med(v):
    return st.median(v)


def rng(v, f="{:g}"):
    """'x' if all equal, else 'median (min-max)'."""
    m = med(v)
    if min(v) == max(v):
        return f.format(m)
    return f"{f.format(m)} ({f.format(min(v))}\u2013{f.format(max(v))})"


def pct(a, b):
    return 100.0 * (a / b - 1.0)


def faster(a, b):
    """Rule of Section 4.8: A is faster than B only if A's slowest run beats B's fastest run."""
    return min(a) > max(b)


def verdict(a, b):
    return "faster" if faster(a, b) else ("slower" if faster(b, a) else "tie")


def read(path):
    with open(path, errors="replace") as f:
        return f.read()


def slice_luts(run_dir):
    m = re.search(r"\|\s*Slice LUTs\s*\|\s*(\d+)", read(os.path.join(run_dir, "util.rpt")))
    return int(m.group(1)) if m else None


def path_luts(run_dir):
    """LUT widths on the worst setup path: first 'Logic Levels' line after 'Max Delay Paths'."""
    txt = read(os.path.join(run_dir, "timing.rpt"))
    txt = txt[txt.index("Max Delay Paths"):]
    m = re.search(r"Logic Levels:\s+(\d+)\s+\(([^)]*)\)", txt)
    return {k: int(v) for k, v in re.findall(r"(LUT\d|CARRY4)=(\d+)", m.group(2))}


def power_conf(run_dir):
    txt = read(os.path.join(run_dir, "power.rpt"))
    c = re.search(r"\|\s*Confidence Level\s*\|\s*(\w+)", txt)
    n = re.search(r"\|\s*Design Nets Matched\s*\|\s*([^|]+?)\s*\|", txt)
    return (c.group(1) if c else "?", n.group(1) if n else "?")


def table(title, head, body, note=None):
    out = [f"### {title}", "", "| " + " | ".join(head) + " |", "|" + "---|" * len(head)]
    out += ["| " + " | ".join(str(x) for x in row) + " |" for row in body]
    if note:
        out += ["", note]
    return "\n".join(out) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", default="results")
    ap.add_argument("--out", default=None)
    a = ap.parse_args()
    rows = load(os.path.join(a.results, "results_all.csv"))
    runs = os.path.join(a.results, "runs")
    E1, E2, E3 = sel(rows, exp="E1"), sel(rows, exp="E2"), sel(rows, exp="E3")
    T = {n: sel(E1, N=n)[0]["period_ns"] for n in NS}
    out = []

    # --- consistency checks quoted in Section 4.3 ---
    chk = []
    for exp in ("E1", "E2", "E3"):
        g = sel(rows, exp=exp)
        keys = {(r["style"], r["N"], r["L"]) for r in g}
        varies = [k for k in keys if len({(r["LUT"], r["FF"], r["CARRY4"]) for r in g
                                          if (r["style"], r["N"], r["L"]) == k}) > 1]
        chk.append(f"- {exp}: {len(g)} runs; designs whose LUT/FF/CARRY4 differ between strategies: {len(varies)}")
    worst = max(E1, key=lambda r: -r["WNS_ns"] / r["period_ns"])
    chk.append(f"- E1 largest negative slack: {worst['style']} N={worst['N']} {worst['strategy']}, "
               f"WNS = {worst['WNS_ns']} ns = {-100*worst['WNS_ns']/worst['period_ns']:.1f}% of T")
    for n in NS:
        fails = [r["style"] for r in sel(E1, N=n, strategy="S1") if r["WNS_ns"] < 0]
        chk.append(f"- N={n}: T = {T[n]} ns; styles failing timing under S1: {', '.join(fails) or 'none'}")
    out.append("### Consistency checks\n\n" + "\n".join(chk) + "\n")

    # --- Table 4 ---
    body = []
    for n in NS:
        for s in STY:
            g = sel(E1, N=n, style=s)
            f = [r["Fmax_MHz"] for r in g]
            body.append([n, T[n], s, g[0]["LUT"], g[0]["FF"], g[0]["CARRY4"], rng([r["lv"] for r in g]),
                         f"{med(f):.1f}", f"{min(f):.1f}\u2013{max(f):.1f}"])
    out.append(table("Table 4. Post-implementation results (E1, strategies S1-S5)",
                     ["N", "T (ns)", "Style", "LUTs", "FFs", "CARRY4", "Logic levels", "Fmax median (MHz)",
                      "Fmax range (MHz)"], body))

    # --- Table 5 ---
    body = []
    for n in NS:
        F = {s: [r["Fmax_MHz"] for r in sel(E1, N=n, style=s)] for s in STY}
        tier = [s for s in STY if not any(faster(F[o], F[s]) for o in STY if o != s)]
        spread = [100 * (max(F[s]) - min(F[s])) / med(F[s]) for s in STY]
        hb, hc = pct(med(F["hybrid"]), med(F["beh"])), pct(med(F["hybrid"]), med(F["c42"]))
        body.append([n, ", ".join(tier), f"{min(spread):.1f}\u2013{max(spread):.1f}",
                     f"{hb:+.1f}% ({verdict(F['hybrid'], F['beh'])})", f"{hc:+.1f}% ({verdict(F['hybrid'], F['c42'])})"])
    out.append(table("Table 5. Fmax spread and significance (E1)",
                     ["N", "Fastest tier", "Strategy spread (% of median)", "Hybrid vs beh", "Hybrid vs c42"], body))

    # --- Table 6 ---
    body = []
    for n in NS:
        fclk = 1000.0 / T[n]
        cells = []
        for s in STY:
            p = [r["P_mW"] for r in sel(E1, N=n, style=s)]
            cells.append(f"{rng(p, '{:.0f}')} / {med(p) / fclk * 1000:.1f}")
        body.append([n, f"{fclk:.1f}"] + cells)
    out.append(table("Table 6. Median dynamic power P (mW) / energy per popcount Eop (pJ), vectorless (E1)",
                     ["N", "fclk (MHz)"] + STY, body))

    # --- Table 7 (E4 = P1 vectorless + P2 SAIF at N = 64, T = 7.0 ns) ---
    body = []
    P1, P2 = sel(rows, exp="P1"), sel(rows, exp="P2")
    beh_saif = sel(P2, style="beh")[0]["P_mW"]
    for s in STY:
        p1 = [r for r in sel(P1, style=s) if r["period_ns"] == 7.0][0]
        p2 = sel(P2, style=s)[0]
        l7 = slice_luts(os.path.join(runs, tag(p1)))
        l5 = slice_luts(os.path.join(runs, tag(sel(E1, style=s, N=64, strategy="S1")[0])))
        conf, nets = power_conf(os.path.join(runs, tag(p2)))
        body.append([s, l7, f"{pct(l7, l5):+.1f}", f"{p1['WNS_ns']:.3f}", f"{p1['P_mW']:.0f}", f"{p2['P_mW']:.2f}",
                     f"{p2['P_mW'] / (1000 / 7.0) * 1000:.1f}",
                     "\u2013" if s == "beh" else f"{pct(p2['P_mW'], beh_saif):+.1f}", conf, nets])
    out.append(table("Table 7. Vectorless against SAIF-annotated power, N = 64, T = 7.0 ns, S1",
                     ["Style", "Slice LUTs", "LUT change vs T = 5.0 ns (%)", "WNS (ns)", "Vectorless P (mW)",
                      "SAIF P (mW)", "SAIF Eop (pJ)", "SAIF P vs beh (%)", "Confidence", "Nets matched"], body,
                     "Slice LUTs from util.rpt (P1 runs at 7.0 ns; E1 S1 runs at 5.0 ns)."))

    # --- Table 8 + E2 vs E1 comparison ---
    body, cmp_ = [], {s: ([], []) for s in STY}
    for n in NS:
        cells = []
        for s in STY:
            g2 = sel(E2, N=n, style=s)
            f2 = med([r["Fmax_MHz"] for r in g2])
            f1 = med([r["Fmax_MHz"] for r in sel(E1, N=n, style=s) if r["strategy"] in ("S1", "S2", "S3")])
            l1 = sel(E1, N=n, style=s)[0]["LUT"]
            cmp_[s][0].append(pct(f2, f1)); cmp_[s][1].append(pct(g2[0]["LUT"], l1))
            cells.append(f"{g2[0]['LUT']} / {f2:.1f}")
        body.append([n] + cells)
    note = "Change against the flattened flow (E1, medians of S1-S3):\n\n" + "\n".join(
        f"- {s}: median Fmax {min(c[0]):+.1f}% to {max(c[0]):+.1f}%; LUTs {min(c[1]):+.1f}% to {max(c[1]):+.1f}%"
        for s, c in cmp_.items())
    sig = []
    for n in NS:
        F = {s: [r["Fmax_MHz"] for r in sel(E2, N=n, style=s)] for s in STY}
        sig.append(f"- N={n}: beh faster than all others: {all(faster(F['beh'], F[o]) for o in HAND)}; "
                   f"hybrid vs c42: {verdict(F['hybrid'], F['c42'])}; hybrid vs csa: {verdict(F['hybrid'], F['csa'])}")
    out.append(table("Table 8. LUT count / median Fmax (MHz), hierarchy preserved (E2, S1-S3)",
                     ["N"] + STY, body, note + "\n\nSignificance (E2):\n\n" + "\n".join(sig)))

    # --- Table 9 ---
    body = []
    for n in (64, 256):
        for L in ("0", "1", "2", "3"):
            g = [r for r in E3 if r["N"] == n and r["L"] == L]
            f = [r["Fmax_MHz"] for r in g]
            body.append([n, L, g[0]["LUT"], g[0]["CARRY4"], rng([r["lv"] for r in g]), f"{med(f):.1f}",
                         f"{min(f):.1f}\u2013{max(f):.1f}", rng([r["P_mW"] for r in g], "{:.0f}")])
    out.append(table("Table 9. Number of 4:2 layers L (E3, S1-S3)",
                     ["N", "L", "LUTs", "CARRY4", "Logic levels", "Fmax median (MHz)", "Fmax range (MHz)",
                      "Pdyn (mW)"], body))

    # --- Table 10 ---
    body = []
    for n in NS:
        csa_model = next(i for i, d in enumerate(DADDA) if d >= n)
        c42_model = math.ceil(math.log2(n / 2))
        lv = lambda g, s: rng([r["lv"] for r in sel(g, N=n, style=s)])
        body.append([n, csa_model, lv(E1, "csa"), lv(E2, "csa"), c42_model, lv(E1, "c42"), lv(E2, "c42"),
                     lv(E1, "hybrid"), lv(E2, "hybrid"), lv(E1, "beh")])
    out.append(table("Table 10. Critical-path logic levels: model against measurement",
                     ["N", "csa model", "csa flat", "csa hier.", "c42 model", "c42 flat", "c42 hier.",
                      "hybrid flat", "hybrid hier.", "beh flat"], body,
                     "Models: Dadda stage count for csa, ceil(log2(N/2)) for c42 (reduction levels only)."))

    # --- Table 11 ---
    body = []
    for s in STY:
        row = [s]
        for g in (E1, E2):
            tot = {}
            for n in NS:
                for k, v in path_luts(os.path.join(runs, tag(sel(g, N=n, style=s, strategy="S1")[0]))).items():
                    tot[k] = tot.get(k, 0) + v
            luts = sum(v for k, v in tot.items() if k.startswith("LUT"))
            wide = tot.get("LUT5", 0) + tot.get("LUT6", 0)
            narrow = tot.get("LUT2", 0) + tot.get("LUT3", 0)
            row += [luts, f"{100 * wide / luts:.0f}", f"{100 * narrow / luts:.0f}"]
        body.append(row)
    out.append(table("Table 11. LUT widths on the worst setup path, S1, summed over N = 16-256",
                     ["Style", "Path LUTs, flattened", "LUT5/LUT6 (%)", "LUT2/LUT3 (%)", "Path LUTs, hierarchy kept",
                      "LUT5/LUT6 (%)", "LUT2/LUT3 (%)"], body))

    text = "\n".join(out)
    print(text)
    if a.out:
        open(a.out, "w").write(text)


if __name__ == "__main__":
    main()
