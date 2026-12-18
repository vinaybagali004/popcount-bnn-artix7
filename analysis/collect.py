#!/usr/bin/env python3
"""Quick overview of one experiment: median LUT, Fmax and dynamic power per style and N, and a 3-panel plot.

usage:  python analysis/collect.py [E1|E2] [--csv results/results_all.csv] [--out results/overview_E1.png]
Medians are taken over the strategies of each design. Standard library only, plus matplotlib for the plot.
For the article's tables use reproduce_tables.py; for median [min-max] tables and win/tie verdicts use collect2.py.
"""
import csv, statistics as st, sys

args = sys.argv[1:]
opt = lambda k, d: args[args.index(k) + 1] if k in args else d
exp = next((a for a in args if a in ("E1", "E2")), "E1")
path = opt("--csv", "results/results_all.csv")
out = opt("--out", f"results/overview_{exp}.png")

rows = [r for r in csv.DictReader(open(path, newline="")) if r["exp"] == exp]
styles = ["beh", "rca", "csa", "c42", "hybrid"]
Ns = sorted({int(r["N"]) for r in rows})
KEYS = [("LUT", "LUTs", "{:.0f}", 1), ("Fmax_MHz", "Fmax (MHz)", "{:.1f}", 1), ("dyn_power_W", "Dynamic power (mW)", "{:.1f}", 1000)]


def median(style, n, key, scale):
    v = [float(r[key]) * scale for r in rows if r["style"] == style and int(r["N"]) == n and r[key] not in ("NA", "")]
    return st.median(v) if v else None


for key, label, fmt, scale in KEYS:
    print(f"\n### {exp}: {label}, median over strategies\n| N | " + " | ".join(styles) + " |\n|---|" + "---|" * len(styles))
    for n in Ns:
        cells = [median(s, n, key, scale) for s in styles]
        print(f"| {n} | " + " | ".join("-" if c is None else fmt.format(c) for c in cells) + " |")

try:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
except ImportError:
    print("\nmatplotlib not installed: pip install matplotlib (tables above are complete)")
    raise SystemExit
fig, ax = plt.subplots(1, 3, figsize=(12, 3.4))
for a, (key, label, _, scale) in zip(ax, KEYS):
    for s in styles:
        a.plot(Ns, [median(s, n, key, scale) for n in Ns], marker="o", label=s)
    a.set_xscale("log", base=2)
    a.set_xticks(Ns, [str(n) for n in Ns])
    a.set_xlabel("Popcount inputs N")
    a.set_ylabel(label)
    a.grid(alpha=0.3)
ax[0].legend()
fig.suptitle(f"Experiment {exp}: medians over implementation strategies", fontsize=10)
plt.tight_layout()
plt.savefig(out, dpi=200)
print(f"\nsaved {out}")
