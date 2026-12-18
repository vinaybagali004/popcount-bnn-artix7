#!/usr/bin/env python3
"""Draw Figs. 5 and 6 of the article from results/results_all.csv (experiment E1).

usage:  python analysis/make_figures.py [--results results] [--outdir figures]
needs:  pandas, matplotlib
Fig. 5: LUT count of each hand-built style relative to beh.
Fig. 6: median Fmax of each hand-built style relative to beh's median Fmax; bars show each
        style's minimum-to-maximum range over the five strategies, against beh's median.
"""
import argparse, os
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

NS = [16, 32, 64, 128, 256]
STYLES = {  # colour, marker, linestyle, linewidth, horizontal offset (Fig. 6)
    "rca":    ("#9a9a9a", "s", (0, (4, 2)), 1.2, -0.21),
    "csa":    ("#5f5f5f", "^", (0, (1, 1.5)), 1.2, -0.07),
    "c42":    ("#2b2b2b", "D", (0, (5, 1.5, 1, 1.5)), 1.2, 0.07),
    "hybrid": ("#1f6fc5", "o", "-", 2.0, 0.21),
}
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 8, "pdf.fonttype": 42, "axes.linewidth": 0.8})


def axes_common(ax, ticks, ylabel):
    ax.axhline(0, color="#333333", linewidth=0.9, zorder=1)
    ax.set_xticks(range(len(NS)), [str(n) for n in NS])
    ax.set_xlim(-0.5, len(NS) - 0.5)
    ax.set_yticks(ticks, ["0 (beh)" if t == 0 else f"{t:d}".replace("-", "\u2212") for t in ticks])
    ax.yaxis.grid(True, color="#e3e3e3", linewidth=0.6)
    ax.set_axisbelow(True)
    for sp in ("top", "right"):
        ax.spines[sp].set_visible(False)
    ax.set_xlabel("N (popcount inputs)")
    ax.set_ylabel(ylabel)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.22), ncol=4, frameon=False,
              handlelength=2.6, columnspacing=1.0, fontsize=7)


def marker_size(m):
    return 3.8 if m == "D" else 4.2


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", default="results")
    ap.add_argument("--outdir", default="figures")
    a = ap.parse_args()
    os.makedirs(a.outdir, exist_ok=True)
    d = pd.read_csv(os.path.join(a.results, "results_all.csv"))
    e = d[d.exp == "E1"]
    lut = e.groupby(["N", "style"]).LUT.first()
    f = e.groupby(["N", "style"]).Fmax_MHz.agg(["median", "min", "max"])

    # Fig. 5
    fig, ax = plt.subplots(figsize=(3.34, 2.52))
    for s, (c, m, ls, lw, _) in STYLES.items():
        ax.plot(range(len(NS)), [100 * (lut[(n, s)] / lut[(n, "beh")] - 1) for n in NS], color=c, marker=m,
                linestyle=ls, linewidth=lw, markersize=marker_size(m), label=s, zorder=3)
    ax.set_ylim(-11, 37)
    axes_common(ax, [30, 20, 10, 0, -10], "LUTs relative to beh (%)")
    fig.tight_layout(pad=0.3)
    for ext in ("pdf", "png"):
        fig.savefig(os.path.join(a.outdir, f"Figure_5.{ext}"), dpi=600)
    plt.close(fig)

    # Fig. 6
    fig, ax = plt.subplots(figsize=(3.34, 2.636))
    for s, (c, m, ls, lw, off) in STYLES.items():
        b = [f.loc[(n, "beh"), "median"] for n in NS]
        rel = [100 * (f.loc[(n, s), "median"] / bb - 1) for n, bb in zip(NS, b)]
        lo = [100 * (f.loc[(n, s), "min"] / bb - 1) for n, bb in zip(NS, b)]
        hi = [100 * (f.loc[(n, s), "max"] / bb - 1) for n, bb in zip(NS, b)]
        x = [i + off for i in range(len(NS))]
        ax.errorbar(x, rel, yerr=[[r - l for r, l in zip(rel, lo)], [h - r for r, h in zip(rel, hi)]], fmt="none",
                    ecolor=c, elinewidth=0.8, capsize=1.8, capthick=0.8, zorder=2)
        ax.plot(x, rel, color=c, marker=m, linestyle=ls, linewidth=lw, markersize=marker_size(m), label=s, zorder=3)
    ax.set_ylim(-24, 9)
    axes_common(ax, [5, 0, -5, -10, -15, -20], "Median $F_\\mathrm{max}$ relative to beh (%)")
    fig.tight_layout(pad=0.3)
    for ext in ("pdf", "png"):
        fig.savefig(os.path.join(a.outdir, f"Figure_6.{ext}"), dpi=600)
    plt.close(fig)
    print(f"wrote Figure_5 and Figure_6 (.pdf, .png) to {a.outdir}")


if __name__ == "__main__":
    main()
