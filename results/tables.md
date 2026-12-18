### Consistency checks

- E1: 125 runs; designs whose LUT/FF/CARRY4 differ between strategies: 0
- E2: 75 runs; designs whose LUT/FF/CARRY4 differ between strategies: 0
- E3: 24 runs; designs whose LUT/FF/CARRY4 differ between strategies: 0
- E1 largest negative slack: c42 N=32 S1, WNS = -1.406 ns = 35.1% of T
- N=16: T = 3.0 ns; styles failing timing under S1: rca, csa, c42, hybrid
- N=32: T = 4.0 ns; styles failing timing under S1: beh, rca, csa, c42, hybrid
- N=64: T = 5.0 ns; styles failing timing under S1: beh, rca, csa, c42, hybrid
- N=128: T = 6.5 ns; styles failing timing under S1: beh, rca, csa, c42, hybrid
- N=256: T = 8.0 ns; styles failing timing under S1: beh, rca, csa, c42, hybrid

### Table 4. Post-implementation results (E1, strategies S1-S5)

| N | T (ns) | Style | LUTs | FFs | CARRY4 | Logic levels | Fmax median (MHz) | Fmax range (MHz) |
|---|---|---|---|---|---|---|---|---|
| 16 | 3.0 | beh | 25 | 21 | 0 | 3 | 337.8 | 311.6–343.8 |
| 16 | 3.0 | rca | 23 | 21 | 0 | 3 (3–4) | 342.5 | 311.6–349.4 |
| 16 | 3.0 | csa | 24 | 21 | 0 | 4 | 327.4 | 298.2–336.0 |
| 16 | 3.0 | c42 | 28 | 21 | 0 | 4 | 312.8 | 282.6–329.9 |
| 16 | 3.0 | hybrid | 28 | 21 | 0 | 4 | 314.7 | 309.4–322.0 |
| 32 | 4.0 | beh | 52 | 38 | 0 | 5 | 235.5 | 228.6–243.0 |
| 32 | 4.0 | rca | 54 | 38 | 0 | 5 | 232.1 | 221.1–236.7 |
| 32 | 4.0 | csa | 59 | 38 | 0 | 5 | 236.1 | 226.3–244.0 |
| 32 | 4.0 | c42 | 70 | 38 | 0 | 6 | 206.5 | 185.0–213.8 |
| 32 | 4.0 | hybrid | 56 | 38 | 0 | 5 | 227.7 | 225.8–232.4 |
| 64 | 5.0 | beh | 113 | 71 | 0 | 6 | 186.6 | 184.8–191.9 |
| 64 | 5.0 | rca | 131 | 71 | 0 | 6 | 185.5 | 178.9–187.7 |
| 64 | 5.0 | csa | 114 | 71 | 0 | 6 | 180.3 | 171.5–182.8 |
| 64 | 5.0 | c42 | 138 | 71 | 0 | 7 | 167.9 | 161.9–171.4 |
| 64 | 5.0 | hybrid | 133 | 71 | 0 | 7 | 164.9 | 161.0–166.1 |
| 128 | 6.5 | beh | 229 | 136 | 2 | 7 (7–8) | 145.5 | 142.6–149.7 |
| 128 | 6.5 | rca | 258 | 136 | 0 | 8 (7–8) | 152.4 | 148.2–154.8 |
| 128 | 6.5 | csa | 255 | 136 | 0 | 7 | 141.4 | 137.6–146.2 |
| 128 | 6.5 | c42 | 289 | 136 | 2 | 9 | 120.1 | 117.7–122.0 |
| 128 | 6.5 | hybrid | 257 | 136 | 0 | 8 | 136.4 | 132.9–138.0 |
| 256 | 8.0 | beh | 477 | 265 | 3 | 10 (9–10) | 122.9 | 120.5–124.8 |
| 256 | 8.0 | rca | 534 | 265 | 0 | 9 (9–10) | 123.2 | 122.5–126.5 |
| 256 | 8.0 | csa | 482 | 265 | 0 | 9 | 115.7 | 114.3–117.5 |
| 256 | 8.0 | c42 | 559 | 265 | 3 | 12 (12–13) | 99.5 | 96.4–100.6 |
| 256 | 8.0 | hybrid | 567 | 265 | 3 | 11 (11–12) | 105.8 | 103.6–107.0 |

### Table 5. Fmax spread and significance (E1)

| N | Fastest tier | Strategy spread (% of median) | Hybrid vs beh | Hybrid vs c42 |
|---|---|---|---|---|
| 16 | beh, rca, csa, c42, hybrid | 4.0–15.1 | -6.8% (tie) | +0.6% (tie) |
| 32 | beh, rca, csa, hybrid | 2.9–13.9 | -3.3% (tie) | +10.3% (faster) |
| 64 | beh, rca | 3.1–6.3 | -11.6% (slower) | -1.8% (tie) |
| 128 | beh, rca | 3.6–6.1 | -6.3% (slower) | +13.6% (faster) |
| 256 | beh, rca | 2.8–4.2 | -13.9% (slower) | +6.3% (faster) |

### Table 6. Median dynamic power P (mW) / energy per popcount Eop (pJ), vectorless (E1)

| N | fclk (MHz) | beh | rca | csa | c42 | hybrid |
|---|---|---|---|---|---|---|
| 16 | 333.3 | 2 / 6.0 | 2 / 6.0 | 2 / 6.0 | 3 / 9.0 | 3 / 9.0 |
| 32 | 250.0 | 4 / 16.0 | 4 (3–4) / 16.0 | 4 / 16.0 | 5 / 20.0 | 4 / 16.0 |
| 64 | 200.0 | 7 / 35.0 | 8 (7–8) / 40.0 | 7 (7–8) / 35.0 | 9 / 45.0 | 9 / 45.0 |
| 128 | 153.8 | 11 / 71.5 | 12 / 78.0 | 14 / 91.0 | 17 / 110.5 | 15 (15–16) / 97.5 |
| 256 | 125.0 | 21 (20–21) / 168.0 | 24 (23–25) / 192.0 | 24 (23–25) / 192.0 | 33 (32–33) / 264.0 | 29 (28–29) / 232.0 |

### Table 7. Vectorless against SAIF-annotated power, N = 64, T = 7.0 ns, S1

| Style | Slice LUTs | LUT change vs T = 5.0 ns (%) | WNS (ns) | Vectorless P (mW) | SAIF P (mW) | SAIF Eop (pJ) | SAIF P vs beh (%) | Confidence | Nets matched |
|---|---|---|---|---|---|---|---|---|---|
| beh | 82 | -26.8 | 0.463 | 5 | 7.88 | 55.1 | – | High | 53%   (131/249) |
| rca | 103 | -20.8 | 0.491 | 6 | 8.21 | 57.5 | +4.3 | High | 50%   (133/267) |
| csa | 95 | -16.7 | 0.907 | 5 | 8.33 | 58.3 | +5.7 | High | 53%   (133/250) |
| c42 | 134 | -2.9 | 0.205 | 7 | 10.75 | 75.2 | +36.4 | High | 50%   (137/274) |
| hybrid | 130 | -1.5 | 0.456 | 6 | 10.18 | 71.3 | +29.2 | High | 51%   (136/269) |

Slice LUTs from util.rpt (P1 runs at 7.0 ns; E1 S1 runs at 5.0 ns).

### Table 8. LUT count / median Fmax (MHz), hierarchy preserved (E2, S1-S3)

| N | beh | rca | csa | c42 | hybrid |
|---|---|---|---|---|---|
| 16 | 25 / 334.2 | 52 / 243.0 | 27 / 256.7 | 36 / 245.8 | 36 / 247.3 |
| 32 | 52 / 237.5 | 114 / 177.0 | 58 / 189.4 | 85 / 168.2 | 77 / 190.8 |
| 64 | 113 / 188.8 | 240 / 144.7 | 122 / 142.9 | 175 / 137.2 | 164 / 144.4 |
| 128 | 229 / 147.4 | 494 / 116.9 | 249 / 124.1 | 364 / 106.2 | 339 / 116.8 |
| 256 | 477 / 123.4 | 1004 / 96.1 | 504 / 101.7 | 744 / 89.8 | 684 / 100.7 |

Change against the flattened flow (E1, medians of S1-S3):

- beh: median Fmax -1.3% to +0.8%; LUTs +0.0% to +0.0%
- rca: median Fmax -30.3% to -21.6%; LUTs +83.2% to +126.1%
- csa: median Fmax -21.6% to -11.6%; LUTs -2.4% to +12.5%
- c42: median Fmax -21.4% to -10.5%; LUTs +21.4% to +33.1%
- hybrid: median Fmax -20.3% to -5.6%; LUTs +20.6% to +37.5%

Significance (E2):

- N=16: beh faster than all others: True; hybrid vs c42: tie; hybrid vs csa: tie
- N=32: beh faster than all others: True; hybrid vs c42: faster; hybrid vs csa: tie
- N=64: beh faster than all others: True; hybrid vs c42: faster; hybrid vs csa: tie
- N=128: beh faster than all others: True; hybrid vs c42: faster; hybrid vs csa: slower
- N=256: beh faster than all others: True; hybrid vs c42: faster; hybrid vs csa: tie

### Table 9. Number of 4:2 layers L (E3, S1-S3)

| N | L | LUTs | CARRY4 | Logic levels | Fmax median (MHz) | Fmax range (MHz) | Pdyn (mW) |
|---|---|---|---|---|---|---|---|
| 64 | 0 | 114 | 0 | 6 | 180.3 | 179.6–181.4 | 7 |
| 64 | 1 | 126 | 0 | 6 | 175.3 | 171.4–176.1 | 8 (8–9) |
| 64 | 2 | 133 | 0 | 7 | 164.9 | 161.0–165.9 | 9 |
| 64 | 3 | 136 | 0 | 7 | 153.0 | 150.2–158.7 | 9 |
| 256 | 0 | 482 | 0 | 9 | 115.0 | 114.3–116.1 | 24 |
| 256 | 1 | 535 | 0 | 9 | 117.2 | 114.8–118.7 | 28 |
| 256 | 2 | 567 | 3 | 11 (11–12) | 106.7 | 104.7–107.0 | 29 (28–29) |
| 256 | 3 | 545 | 3 | 11 | 104.0 | 101.8–105.5 | 30 |

### Table 10. Critical-path logic levels: model against measurement

| N | csa model | csa flat | csa hier. | c42 model | c42 flat | c42 hier. | hybrid flat | hybrid hier. | beh flat |
|---|---|---|---|---|---|---|---|---|---|
| 16 | 6 | 4 | 6 | 3 | 4 | 7 | 4 | 7 | 3 |
| 32 | 8 | 5 | 8 | 4 | 6 | 10 | 5 | 8 | 5 |
| 64 | 10 | 6 | 11 (9–11) | 5 | 7 | 11 (10–11) | 7 | 10 | 6 |
| 128 | 11 | 7 | 11 | 6 | 9 | 14 (13–14) | 8 | 11 (11–12) | 7 (7–8) |
| 256 | 13 | 9 | 13 | 7 | 12 (12–13) | 17 (16–17) | 11 (11–12) | 14 (13–14) | 10 (9–10) |

Models: Dadda stage count for csa, ceil(log2(N/2)) for c42 (reduction levels only).

### Table 11. LUT widths on the worst setup path, S1, summed over N = 16-256

| Style | Path LUTs, flattened | LUT5/LUT6 (%) | LUT2/LUT3 (%) | Path LUTs, hierarchy kept | LUT5/LUT6 (%) | LUT2/LUT3 (%) |
|---|---|---|---|---|---|---|
| beh | 28 | 71 | 29 | 28 | 68 | 32 |
| rca | 30 | 60 | 17 | 55 | 0 | 100 |
| csa | 31 | 77 | 23 | 49 | 6 | 92 |
| c42 | 35 | 60 | 17 | 55 | 2 | 96 |
| hybrid | 33 | 73 | 12 | 48 | 2 | 96 |
