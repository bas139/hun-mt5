# AuraQuant Non-Overlapping Gold-Only (XAUUSDc M15) Report (2026-12-30 18:54)

- **History:** `60,000` M15 bars (`2024-06-05` .. `2026-12-30` = `30.9` months) | `26,836` samples | **Gold-Only, NO Forex, NO Session Filter**
- **OOS Span:** `2025-09-22` .. `2026-12-30` (`15.3` months) | `8` rolling folds (`Embargo = 24h`, `TP = 1.50R`, MT5-parity)
- **Gold Spot Move in OOS:** `3691.44` -> `3539.97` (**`-4.10%`**)
- **Overlap Reduction:** Raw OOS signals (`2-TF=912`, `Quad-TF=744`) -> Strict 1-Trade-at-a-Time Non-Overlapping

## 1. Strict Non-Overlapping Walk-Forward Results (1 Active Position Max, Identical to MT5)
| Configuration | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2-TF Non-Overlap — Baseline (1.5R) | 421 | 45.8% | +1.463R | -0.986R | **+0.1364R** | **1.255** | +57.43R | **12.82R** |
| 2-TF Non-Overlap — Simple BE (1.0R->+0.05R) | 453 | 54.5% | +1.059R | -0.985R | **+0.1294R** | **1.289** | +58.63R | **10.46R** |
| 2-TF Non-Overlap — 5-Step Ladder | 530 | 56.8% | +0.835R | -0.881R | **+0.0934R** | **1.245** | +49.52R | **11.88R** |
| Quad-TF Non-Overlap — Baseline (1.5R) | 332 | 47.3% | +1.454R | -0.991R | **+0.1654R** | **1.317** | +54.91R | **13.82R** |
| Quad-TF Non-Overlap — Simple BE (1.0R->+0.05R) | 360 | 56.1% | +1.039R | -0.990R | **+0.1488R** | **1.343** | +53.56R | **10.87R** |
| Quad-TF Non-Overlap — 5-Step Ladder | 423 | 58.2% | +0.838R | -0.880R | **+0.1189R** | **1.323** | +50.30R | **13.21R** |
| Quad-TF Non-Overlap + 3-Bar Loss CD — Baseline | 308 | 47.1% | +1.460R | -0.996R | **+0.1607R** | **1.305** | +49.49R | **15.21R** |
| Quad-TF Non-Overlap + 3-Bar Loss CD — Simple BE | 333 | 55.0% | +1.031R | -0.995R | **+0.1184R** | **1.264** | +39.42R | **12.66R** |
| Quad-TF Non-Overlap + 3-Bar Loss CD — 5-Step | 385 | 57.1% | +0.821R | -0.881R | **+0.0912R** | **1.242** | +35.12R | **12.51R** |

## 2. Non-Overlapping Buy vs Sell Split (Quad-TF Strict: Baseline & Simple BE)
| Direction / Exit Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Quad-TF Non-Overlap BUY (Baseline) | 190 | 47.4% | +1.448R | -0.985R | **+0.1675R** | **1.323** | +31.82R | **13.82R** |
| Quad-TF Non-Overlap SELL (Baseline) | 142 | 47.2% | +1.463R | -0.999R | **+0.1626R** | **1.308** | +23.09R | **8.50R** |
| Quad-TF Non-Overlap BUY (Simple BE) | 208 | 54.8% | +1.052R | -0.984R | **+0.1323R** | **1.298** | +27.52R | **10.87R** |
| Quad-TF Non-Overlap SELL (Simple BE) | 152 | 57.9% | +1.022R | -0.999R | **+0.1713R** | **1.408** | +26.05R | **7.85R** |

## 3. Non-Overlapping Session Observation (Unfiltered | Quad-TF Baseline & Simple BE)
| Mode / Session (UTC) | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline | Asia (00-06 UTC) | 87 | 50.6% | +1.404R | -1.000R | **+0.2160R** | **1.437** | +18.79R | **5.50R** |
| Baseline | London (07-12 UTC) | 96 | 36.5% | +1.446R | -0.989R | **-0.1014R** | **0.839** | -9.73R | **20.32R** |
| Baseline | New York (13-20 UTC) | 133 | 51.9% | +1.484R | -0.985R | **+0.2959R** | **1.624** | +39.35R | **6.50R** |
| Baseline | Late/Roll (21-23 UTC) | 16 | 56.2% | +1.500R | -1.000R | **+0.4062R** | **1.929** | +6.50R | **2.00R** |
| Simple BE | Asia (00-06 UTC) | 95 | 61.0% | +1.040R | -1.000R | **+0.2454R** | **1.630** | +23.32R | **5.78R** |
| Simple BE | London (07-12 UTC) | 106 | 46.2% | +0.849R | -0.989R | **-0.1392R** | **0.738** | -14.76R | **21.70R** |
| Simple BE | New York (13-20 UTC) | 140 | 60.7% | +1.128R | -0.982R | **+0.2993R** | **1.776** | +41.90R | **5.40R** |
| Simple BE | Late/Roll (21-23 UTC) | 19 | 52.6% | +1.210R | -1.000R | **+0.1632R** | **1.344** | +3.10R | **3.95R** |

## 4. Non-Overlapping Fold-by-Fold Market Regime (Quad-TF `Simple BE`)
| Fold | Test Window (OOS) | Gold Move % | Avg ADX14 | Avg Chop6 | Regime | Trades | WR % | PF | Total R | Max DD (R) |
| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 2025-09-18..2025-11-14 | +11.56% | 30.9 | 2.51 | Strong Trend (UP) | 89 | 59.5% | 1.60 | +21.75R | 6.90R |
| 2 | 2025-11-16..2026-01-13 | +12.34% | 30.5 | 2.69 | Strong Trend (UP) | 49 | 49.0% | 0.98 | -0.56R | 9.46R |
| 3 | 2026-01-13..2026-03-12 | +11.17% | 28.0 | 2.55 | Strong Trend (UP) | 50 | 52.0% | 1.26 | +6.08R | 5.30R |
| 4 | 2026-03-12..2026-05-08 | -8.24% | 30.2 | 2.64 | Strong Trend (DN) | 6 | 50.0% | 1.02 | +0.05R | 2.00R |
| 5 | 2026-05-10..2026-07-07 | -12.53% | 32.6 | 2.54 | Strong Trend (DN) | 61 | 60.7% | 1.53 | +12.65R | 5.20R |
| 6 | 2026-07-07..2026-09-04 | +6.60% | 28.5 | 2.53 | Strong Trend (UP) | 26 | 53.9% | 1.16 | +1.84R | 3.40R |
| 7 | 2026-09-04..2026-10-30 | -13.51% | 43.2 | 2.61 | Strong Trend (DN) | 22 | 63.6% | 2.08 | +8.65R | 3.00R |
| 8 | 2026-11-01..2026-12-29 | -9.10% | 33.5 | 2.41 | Strong Trend (DN) | 57 | 54.4% | 1.12 | +3.10R | 7.85R |

## 5. True Bootstrap Monte Carlo (replace=True | 3,000 runs | BOTH Baseline & Simple BE)
| Non-Overlap Strategy | Scenario | Risk/Trade | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Quad-TF Non-Overlap Baseline (n=332) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **96.1%** | +22.93% | +1.36% | 6.98% | **12.54%** | 15.70% |
| Quad-TF Non-Overlap Baseline (n=332) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **95.6%** | +49.21% | +1.49% | 13.59% | **23.80%** | 29.21% |
| Quad-TF Non-Overlap Baseline (n=332) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **82.4%** | +10.95% | -7.62% | 8.41% | **16.05%** | 20.05% |
| Quad-TF Non-Overlap Baseline (n=332) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **81.1%** | +21.62% | -15.64% | 16.31% | **29.92%** | 36.42% |
| Quad-TF Non-Overlap Simple BE (n=360) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **96.9%** | +20.73% | +2.34% | 6.69% | **12.05%** | 15.28% |
| Quad-TF Non-Overlap Simple BE (n=360) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **96.6%** | +44.12% | +3.56% | 13.06% | **22.93%** | 28.69% |
| Quad-TF Non-Overlap Simple BE (n=360) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **82.8%** | +10.35% | -6.68% | 8.03% | **15.05%** | 19.29% |
| Quad-TF Non-Overlap Simple BE (n=360) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **81.1%** | +20.47% | -13.82% | 15.62% | **28.25%** | 35.24% |
| 2-TF Non-Overlap Baseline (n=421) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **94.3%** | +22.00% | -0.64% | 8.34% | **14.87%** | 19.17% |
| 2-TF Non-Overlap Baseline (n=421) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **93.7%** | +46.50% | -2.80% | 16.20% | **27.89%** | 35.09% |
| 2-TF Non-Overlap Baseline (n=421) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **73.4%** | +8.10% | -11.80% | 10.44% | **19.48%** | 24.36% |
| 2-TF Non-Overlap Baseline (n=421) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **71.2%** | +15.07% | -23.36% | 20.18% | **35.74%** | 43.51% |
| 2-TF Non-Overlap Simple BE (n=453) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **95.0%** | +21.80% | -0.12% | 7.74% | **14.46%** | 17.77% |
| 2-TF Non-Overlap Simple BE (n=453) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **94.3%** | +46.25% | -1.63% | 15.07% | **27.28%** | 32.81% |
| 2-TF Non-Overlap Simple BE (n=453) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **76.0%** | +8.33% | -10.85% | 9.82% | **18.70%** | 23.34% |
| 2-TF Non-Overlap Simple BE (n=453) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **73.9%** | +15.77% | -21.61% | 18.96% | **34.47%** | 41.80% |

## 6. Hard Gate Verdict (`PF >= 1.25` AND `Max DD <= 25R` on Non-Overlapping OOS)
- **2-TF Non-Overlap Baseline:** Trades=`421` | PF=`1.255` | Max DD=`12.82R` -> **PASS**
- **2-TF Non-Overlap Simple BE:** Trades=`453` | PF=`1.289` | Max DD=`10.46R` -> **PASS**
- **Quad-TF Non-Overlap Baseline:** Trades=`332` | PF=`1.317` | Max DD=`13.82R` -> **PASS**
- **Quad-TF Non-Overlap Simple BE:** Trades=`360` | PF=`1.343` | Max DD=`10.87R` -> **PASS**
- **Quad-TF Non-Overlap + 3-Bar CD Baseline:** Trades=`308` | PF=`1.305` | Max DD=`15.21R` -> **PASS**
- **Quad-TF Non-Overlap + 3-Bar CD Simple BE:** Trades=`333` | PF=`1.264` | Max DD=`12.66R` -> **PASS**
