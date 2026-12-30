# AuraQuant 17-Month Gold-Only Forensics Report (2026-12-30 18:47)

- **XAUUSDc M5 History:** `99,000` bars (`2025-08-01` .. `2026-12-30`) | `45,953` causal samples
- **OOS Span:** `2026-04-20` .. `2026-12-30` across `8` rolling folds (`Embargo = 24h`, `TP = 1.50R`, MT5-parity indicators)
- **Underlying Gold Spot Move during OOS:** `4787.32` -> `3539.97` (**`-26.06%`**)

## 1. Gold-Only (XAUUSDc) vs Forex (EURUSDc) — 16-17 Month OOS Comparison
| Dataset / Exit Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSDc ONLY — Baseline (Fixed 1.5R) | 774 | 42.0% | +1.409R | -0.983R | **+0.0212R** | **1.037** | +16.41R | **37.64R** |
| XAUUSDc ONLY — Simple BE (1.0R->+0.05R) | 774 | 52.2% | +0.972R | -0.994R | **+0.0324R** | **1.068** | +25.09R | **32.37R** |
| XAUUSDc ONLY — 5-Step Ladder | 774 | 52.8% | +0.801R | -0.854R | **+0.0207R** | **1.051** | +16.04R | **21.78R** |
| XAUUSDc + Quad-TF Strict — Baseline | 527 | 44.0% | +1.400R | -0.983R | **+0.0663R** | **1.120** | +34.92R | **26.14R** |
| XAUUSDc + Quad-TF Strict — Simple BE | 527 | 53.9% | +0.984R | -0.997R | **+0.0706R** | **1.154** | +37.22R | **24.20R** |
| XAUUSDc + Quad-TF Strict — 5-Step | 527 | 54.5% | +0.804R | -0.869R | **+0.0424R** | **1.107** | +22.32R | **21.23R** |
| EURUSDc ONLY — Baseline (Fixed 1.5R) | 350 | 43.1% | +1.411R | -0.977R | **+0.0533R** | **1.096** | +18.67R | **26.00R** |
| EURUSDc ONLY — Simple BE (1.0R->+0.05R) | 350 | 51.7% | +0.990R | -0.978R | **+0.0398R** | **1.084** | +13.93R | **25.98R** |
| EURUSDc ONLY — 5-Step Ladder | 350 | 54.6% | +0.780R | -0.909R | **+0.0129R** | **1.031** | +4.52R | **26.89R** |

## 2. Gold Buy vs Sell Forensic Split (Using Best Mode: `simple_be` + `simple_be`)
| Direction / Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSDc BUY (Baseline) | 85 | 35.3% | +1.454R | -1.000R | **-0.1340R** | **0.793** | -11.39R | **17.50R** |
| XAUUSDc BUY (Simple BE) | 85 | 45.9% | +0.942R | -1.000R | **-0.1088R** | **0.799** | -9.25R | **14.90R** |
| XAUUSDc BUY (5-Step) | 85 | 49.4% | +0.725R | -0.885R | **-0.0893R** | **0.800** | -7.59R | **10.62R** |
| XAUUSDc SELL (Baseline) | 689 | 42.8% | +1.404R | -0.981R | **+0.0403R** | **1.072** | +27.80R | **33.36R** |
| XAUUSDc SELL (Simple BE) | 689 | 53.0% | +0.976R | -0.993R | **+0.0498R** | **1.107** | +34.34R | **23.12R** |
| XAUUSDc SELL (5-Step) | 689 | 53.3% | +0.810R | -0.850R | **+0.0343R** | **1.086** | +23.63R | **21.16R** |

## 3. Gold Session Breakdown (UTC | Mode: `simple_be`)
| Session (UTC) | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Asia (00-06 UTC) | 259 | 51.7% | +0.984R | -0.995R | **+0.0292R** | **1.061** | +7.57R | **17.90R** |
| London (07-12 UTC) | 156 | 59.6% | +0.939R | -1.000R | **+0.1558R** | **1.386** | +24.30R | **14.30R** |
| New York (13-20 UTC) | 284 | 47.5% | +1.045R | -0.990R | **-0.0223R** | **0.957** | -6.33R | **32.12R** |
| Late/Roll (21-23 UTC) | 75 | 56.0% | +0.775R | -1.000R | **-0.0060R** | **0.986** | -0.45R | **9.15R** |

## 4. Gold Fold-by-Fold Market Regime Diagnosis (8 Rolling OOS Folds | `simple_be`)
| Fold | Test Window (OOS) | Gold Move % | Avg ADX14 | Avg Chop6 | Regime | Trades | WR % | PF | Total R | Max DD (R) |
| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 2026-04-17..2026-05-19 | -6.31% | 27.1 | 2.66 | Strong Trend (DN) | 81 | 48.1% | 0.84 | -6.90R | 10.65R |
| 2 | 2026-05-19..2026-06-19 | -9.25% | 33.2 | 2.67 | Strong Trend (DN) | 142 | 58.5% | 1.33 | +19.72R | 14.50R |
| 3 | 2026-06-21..2026-07-22 | -0.62% | 35.8 | 2.52 | Mixed / Transition | 59 | 45.8% | 0.86 | -4.35R | 22.00R |
| 4 | 2026-07-22..2026-08-24 | +14.57% | 34.9 | 2.46 | Strong Trend (UP) | 50 | 50.0% | 0.86 | -3.45R | 11.25R |
| 5 | 2026-08-24..2026-09-25 | -7.38% | 31.0 | 2.46 | Strong Trend (DN) | 60 | 45.0% | 0.79 | -7.00R | 11.80R |
| 6 | 2026-09-25..2026-10-27 | -4.79% | 34.3 | 2.49 | Strong Trend (DN) | 100 | 57.0% | 1.27 | +11.16R | 17.07R |
| 7 | 2026-10-27..2026-11-27 | -8.80% | 32.7 | 2.70 | Strong Trend (DN) | 168 | 53.0% | 1.18 | +14.32R | 8.90R |
| 8 | 2026-11-29..2026-12-30 | -3.16% | 28.9 | 2.70 | Pullback / Reversal DN | 114 | 50.0% | 1.03 | +1.60R | 17.35R |

## 5. Dual Monte Carlo Stress Test on Gold-Only OOS (3,000 runs | `simple_be`)
| Scenario | Risk/Trade | Prob(Profit) | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Realistic (Slippage 0.02-0.06R ONLY, Drop 0%) | 0.50% | 0.0% | -4.02% | -4.27% | 16.52% | **23.36%** | 25.83% |
| Realistic (Slippage 0.02-0.06R ONLY, Drop 0%) | 1.00% | 0.0% | -10.01% | -10.47% | 31.05% | **41.93%** | 45.69% |
| Harsh (Slippage 0.02-0.08R + Drop 7.5% Wins) | 0.50% | 0.0% | -19.59% | -23.72% | 25.14% | **31.27%** | 33.55% |
| Harsh (Slippage 0.02-0.08R + Drop 7.5% Wins) | 1.00% | 0.0% | -36.77% | -43.09% | 44.91% | **53.54%** | 56.48% |
| Realistic Quad-TF Strict (simple_be, n=527) | 0.50% | 100.0% | +7.53% | +7.29% | 10.63% | **16.12%** | 18.50% |

## 6. Hard Gate Verdict (`PF >= 1.25` AND `Max DD <= 25R`)
- **Gold-Only Standard (`simple_be`):** PF=`1.068`, Max DD=`32.37R` -> **FAIL**
- **Gold-Only Quad-TF Strict (`simple_be`):** PF=`1.154`, Max DD=`24.20R` -> **FAIL**
