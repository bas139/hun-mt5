# AuraQuant Gold-Only (XAUUSDc M15) Forensics Report (2026-12-30 18:50)

- **History Loaded:** `60,000` M15 bars (`2024-06-05` .. `2026-12-30` = `30.9` months) | `26,836` causal samples | **Gold-Only (no Forex, no Session filter)**
- **OOS Span:** `2025-09-22` .. `2026-12-30` (`15.3` months) across `8` rolling folds (`Embargo = 24h`, `TP = 1.50R`, MT5-parity indicators)
- **Underlying Gold Spot Move during OOS:** `3691.44` -> `3539.97` (**`-4.10%`**)

## 1. XAUUSDc M15 Gold-Only — 3-Way Exit A/B (Standard 2-TF vs Strict Quad-TF)
| Filter / Exit Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSDc M15 (2-TF) — Baseline (1.5R) | 912 | 46.5% | +1.477R | -0.989R | **+0.1575R** | **1.298** | +143.65R | **30.00R** |
| XAUUSDc M15 (2-TF) — Simple BE (1.0R->+0.05R) | 912 | 54.7% | +1.069R | -0.987R | **+0.1379R** | **1.309** | +125.75R | **23.70R** |
| XAUUSDc M15 (2-TF) — 5-Step Ladder | 912 | 57.6% | +0.831R | -0.885R | **+0.1025R** | **1.273** | +93.48R | **16.32R** |
| XAUUSDc M15 (Quad-TF Strict) — Baseline | 744 | 48.2% | +1.473R | -0.992R | **+0.1971R** | **1.384** | +146.64R | **27.00R** |
| XAUUSDc M15 (Quad-TF Strict) — Simple BE | 744 | 57.0% | +1.040R | -0.991R | **+0.1667R** | **1.391** | +124.03R | **20.75R** |
| XAUUSDc M15 (Quad-TF Strict) — 5-Step | 744 | 59.5% | +0.834R | -0.878R | **+0.1415R** | **1.398** | +105.25R | **16.32R** |

## 2. Gold Buy vs Sell Split (2-TF All & Quad-TF Strict)
| Direction / Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2-TF BUY (Baseline) | 541 | 45.8% | +1.478R | -0.982R | **+0.1456R** | **1.274** | +78.79R | **30.00R** |
| 2-TF BUY (Simple BE) | 541 | 53.4% | +1.098R | -0.979R | **+0.1305R** | **1.286** | +70.58R | **23.70R** |
| 2-TF BUY (5-Step) | 541 | 56.2% | +0.859R | -0.880R | **+0.0973R** | **1.252** | +52.65R | **16.32R** |
| 2-TF SELL (Baseline) | 371 | 47.4% | +1.476R | -1.000R | **+0.1748R** | **1.333** | +64.86R | **15.47R** |
| 2-TF SELL (Simple BE) | 371 | 56.6% | +1.029R | -0.999R | **+0.1487R** | **1.343** | +55.16R | **11.00R** |
| 2-TF SELL (5-Step) | 371 | 59.6% | +0.791R | -0.894R | **+0.1101R** | **1.305** | +40.84R | **8.95R** |
| Quad-TF BUY (Baseline) | 452 | 48.7% | +1.475R | -0.988R | **+0.2108R** | **1.416** | +95.28R | **27.00R** |
| Quad-TF BUY (Simple BE) | 452 | 56.6% | +1.074R | -0.986R | **+0.1810R** | **1.424** | +81.82R | **20.75R** |
| Quad-TF BUY (5-Step) | 452 | 58.9% | +0.847R | -0.868R | **+0.1415R** | **1.396** | +63.95R | **16.32R** |
| Quad-TF SELL (Baseline) | 292 | 47.6% | +1.470R | -0.999R | **+0.1759R** | **1.336** | +51.36R | **16.97R** |
| Quad-TF SELL (Simple BE) | 292 | 57.5% | +0.989R | -0.999R | **+0.1446R** | **1.341** | +42.22R | **12.53R** |
| Quad-TF SELL (5-Step) | 292 | 60.6% | +0.815R | -0.895R | **+0.1415R** | **1.401** | +41.30R | **9.34R** |

## 3. Gold Session Breakdown (Unfiltered Observation | 2-TF `baseline` & Quad-TF `baseline`)
| Filter / Session (UTC) | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2-TF | Asia (00-06 UTC) | 221 | 48.9% | +1.461R | -0.994R | **+0.2060R** | **1.406** | +45.53R | **11.00R** |
| 2-TF | London (07-12 UTC) | 280 | 36.1% | +1.478R | -0.995R | **-0.1027R** | **0.838** | -28.77R | **56.00R** |
| 2-TF | New York (13-20 UTC) | 364 | 50.8% | +1.482R | -0.979R | **+0.2717R** | **1.564** | +98.89R | **20.61R** |
| 2-TF | Late/Roll (21-23 UTC) | 47 | 63.8% | +1.500R | -1.000R | **+0.5957R** | **2.647** | +28.00R | **4.00R** |
| Quad-TF | Asia (00-06 UTC) | 173 | 51.5% | +1.453R | -1.000R | **+0.2618R** | **1.539** | +45.29R | **11.50R** |
| Quad-TF | London (07-12 UTC) | 227 | 36.1% | +1.473R | -0.993R | **-0.1025R** | **0.838** | -23.27R | **41.50R** |
| Quad-TF | New York (13-20 UTC) | 303 | 54.1% | +1.480R | -0.986R | **+0.3486R** | **1.771** | +105.61R | **18.11R** |
| Quad-TF | Late/Roll (21-23 UTC) | 41 | 58.5% | +1.500R | -1.000R | **+0.4634R** | **2.118** | +19.00R | **4.00R** |

## 4. Fold-by-Fold Market Regime Diagnosis (2-TF `baseline`)
| Fold | Test Window (OOS) | Gold Move % | Avg ADX14 | Avg Chop6 | Regime | Trades | WR % | PF | Total R | Max DD (R) |
| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 2025-09-18..2025-11-14 | +11.56% | 30.7 | 2.64 | Strong Trend (UP) | 224 | 53.1% | 1.69 | +72.25R | 18.50R |
| 2 | 2025-11-16..2026-01-13 | +12.34% | 29.3 | 2.66 | Strong Trend (UP) | 113 | 38.0% | 0.92 | -5.46R | 24.46R |
| 3 | 2026-01-13..2026-03-12 | +11.17% | 27.3 | 2.66 | Strong Trend (UP) | 152 | 43.4% | 1.17 | +14.00R | 18.53R |
| 4 | 2026-03-12..2026-05-08 | -8.24% | 29.5 | 2.71 | Strong Trend (DN) | 9 | 22.2% | 0.43 | -4.00R | 5.00R |
| 5 | 2026-05-10..2026-07-07 | -12.53% | 30.8 | 2.61 | Strong Trend (DN) | 139 | 51.1% | 1.51 | +34.60R | 15.47R |
| 6 | 2026-07-07..2026-09-04 | +6.60% | 27.7 | 2.72 | Strong Trend (UP) | 84 | 35.7% | 0.83 | -8.90R | 19.50R |
| 7 | 2026-09-04..2026-10-30 | -13.51% | 37.1 | 2.76 | Strong Trend (DN) | 52 | 51.9% | 1.62 | +15.50R | 8.00R |
| 8 | 2026-11-01..2026-12-29 | -9.10% | 34.4 | 2.54 | Strong Trend (DN) | 139 | 47.5% | 1.35 | +25.67R | 10.00R |

## 5. True Bootstrap Monte Carlo (replace=True | 3,000 runs)
| Dataset | Scenario | Risk/Trade | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2-TF `baseline` (n=912) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **99.8%** | +66.47% | +24.61% | 9.84% | **16.12%** | 20.22% |
| 2-TF `baseline` (n=912) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **99.7%** | +167.61% | +50.02% | 18.99% | **30.14%** | 36.91% |
| 2-TF `baseline` (n=912) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **92.3%** | +28.36% | -4.18% | 12.74% | **22.72%** | 28.77% |
| 2-TF `baseline` (n=912) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **90.7%** | +59.34% | -11.14% | 24.34% | **41.10%** | 49.90% |
| Quad-TF `baseline` (n=744) | Realistic (Slip 0.02-0.06R, Drop 0%) | 0.50% | **100.0%** | +76.07% | +33.47% | 8.03% | **13.33%** | 16.48% |
| Quad-TF `baseline` (n=744) | Realistic (Slip 0.02-0.06R, Drop 0%) | 1.00% | **100.0%** | +201.19% | +73.19% | 15.61% | **25.21%** | 30.64% |
| Quad-TF `baseline` (n=744) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 0.50% | **98.3%** | +40.59% | +6.89% | 9.87% | **17.21%** | 22.05% |
| Quad-TF `baseline` (n=744) | Harsh (Slip 0.02-0.08R, Drop 7.5%) | 1.00% | **97.9%** | +92.35% | +11.22% | 19.08% | **31.93%** | 39.93% |

## 6. Hard Gate Verdict (`PF >= 1.25` AND `Max DD <= 25R`)
- **XAUUSDc M15 Standard 2-TF (`baseline`):** PF=`1.298`, Max DD=`30.00R` -> **FAIL**
- **XAUUSDc M15 Quad-TF Strict (`baseline`):** PF=`1.384`, Max DD=`27.00R` -> **FAIL**
