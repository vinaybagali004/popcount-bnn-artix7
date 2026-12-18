#!/usr/bin/env python3
"""results/results_all.csv -> median [min-max] tables, win/tie verdicts, clock-period calibration.
  python analysis/collect2.py calibrate --csv results/results_pilot.csv   # after a pilot (S1 only): clock period per N
  python analysis/collect2.py E1             # tables for experiment E1 (also E2, E3)
  python analysis/collect2.py E1 --watts     # power in W instead of mW (the former collect12.py)
Rule used for every verdict: style A beats style B only if A's WORST run beats B's BEST run; otherwise TIE."""
import csv, sys, statistics as st, collections, os
CSV = sys.argv[sys.argv.index("--csv") + 1] if "--csv" in sys.argv else "results/results_all.csv"
rows = list(csv.DictReader(open(CSV)))
for r in rows:
    for k in ("N", "LUT", "FF", "CARRY4"): r[k] = int(r[k])
    for k in ("period_ns", "WNS_ns", "Fmax_MHz"): r[k] = float(r[k])
    r["P"] = float(r["dyn_power_W"]) if r["dyn_power_W"] not in ("NA", "") else None
STY = ["beh", "rca", "csa", "c42", "hybrid"]

def calibrate():
    pilot = [r for r in rows if r["exp"] == "E1" and r["strategy"] == "S1"]
    print("N | clock used | worst WNS (slowest style) | best WNS | suggested period | verdict")
    for n in sorted({r["N"] for r in pilot}):
        g = [r for r in pilot if r["N"] == n]
        T = g[0]["period_ns"]; w = min(r["WNS_ns"] for r in g); b = max(r["WNS_ns"] for r in g)
        sug = round(T - w - 0.1, 1)       # slowest style ends at about -0.1 ns slack
        ok = "OK (keep)" if -0.5 <= w <= 0.0 else ("too tight" if w < -0.5 else "too loose")
        print(f"{n} | {T} | {w:+.3f} | {b:+.3f} | {sug} | {ok}")
    print("\nPut the suggested periods in scripts/periods.csv, delete results/results_all.csv (or move it), rerun.")

def stat(vals): return (st.median(vals), min(vals), max(vals))

def table(exp, key, label, fmt):
    g = [r for r in rows if r["exp"] == exp]
    if exp == "E3":
        keys = sorted({(r["N"], r["L"]) for r in g}, key=lambda t: (t[0], int(t[1])))
        print(f"\n### {exp}: {label} (median [min-max]) , hybrid vs number of 4:2 layers L")
        print("| N | L | " + label + " |\n|---|---|---|")
        for n, L in keys:
            v = [r[key] for r in g if r["N"] == n and r["L"] == L and r[key] is not None]
            if v: m, lo, hi = stat(v); print(f"| {n} | {L} | {fmt(m)} [{fmt(lo)}-{fmt(hi)}] |")
        return
    print(f"\n### {exp}: {label} (median [min-max] over strategies)")
    print("| N | " + " | ".join(STY) + " |\n|---|" + "---|" * len(STY))
    for n in sorted({r["N"] for r in g}):
        cells = []
        for s in STY:
            v = [r[key] for r in g if r["N"] == n and r["style"] == s and r[key] is not None]
            if v: m, lo, hi = stat(v); cells.append(f"{fmt(m)} [{fmt(lo)}-{fmt(hi)}]")
            else: cells.append("-")
        print(f"| {n} | " + " | ".join(cells) + " |")

def verdicts(exp, key, label, lower_is_better):
    g = [r for r in rows if r["exp"] == exp]
    print(f"\n### {exp}: {label}: hybrid vs each other style (worst-beats-best rule)")
    print("| N | " + " | ".join(f"hybrid vs {s}" for s in STY if s != "hybrid") + " |\n|---|---|---|---|---|")
    for n in sorted({r["N"] for r in g}):
        def vals(s): return [r[key] for r in g if r["N"] == n and r["style"] == s and r[key] is not None]
        h = vals("hybrid"); out = []
        for s in STY:
            if s == "hybrid": continue
            o = vals(s)
            if not h or not o: out.append("-"); continue
            hb, hw = (min(h), max(h)) if lower_is_better else (max(h), min(h))   # best, worst
            ob, ow = (min(o), max(o)) if lower_is_better else (max(o), min(o))
            if (hw < ob) if lower_is_better else (hw > ob): out.append("hybrid BETTER")
            elif (ow < hb) if lower_is_better else (ow > hb): out.append("hybrid WORSE")
            else: out.append("tie")
        print(f"| {n} | " + " | ".join(out) + " |")

if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "E1"
    if mode == "calibrate": calibrate(); raise SystemExit
    table(mode, "LUT", "LUTs", lambda x: f"{x:g}")
    table(mode, "Fmax_MHz", "Fmax (MHz)", lambda x: f"{x:.1f}")
    table(mode, "WNS_ns", "WNS (ns)", lambda x: f"{x:+.2f}")
    if "--watts" in sys.argv: table(mode, "P", "Dynamic power (W)", lambda x: f"{x:.3f}")
    else: table(mode, "P", "Dynamic power (mW)", lambda x: f"{x*1000:.3f}")
    if mode != "E3":
        verdicts(mode, "LUT", "LUTs", True); verdicts(mode, "Fmax_MHz", "Fmax", False)
    n_runs = collections.Counter((r["style"], r["N"]) for r in rows if r["exp"] == mode)
    print(f"\nruns per design: min {min(n_runs.values())}, max {max(n_runs.values())}  (report K = strategies used)")
