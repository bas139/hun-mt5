# AuraQuant Quant Validation Report — M15 (2026-12-30 18:43)

- **Timeframe:** `M15` | **Dataset:** `103,454` causal samples (`{'MT5': 240000}`) | TP=`1.50R` | Embargo=`24h`
- **Total Concatenated OOS Trades:** `1277` across `6` sequential rolling folds | **OOS Span:** `2025-09-18` → `2026-12-29` (467 days ≈ **15.3 months**)

## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)
| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2024-06-07..2025-09-17 | 2025-09-18..2025-12-05 | 175 | 0.3921 | 305 | 43.0% | 1.13 | +0.072R | +21.88R |
| 2 | 2024-08-23..2025-12-04 | 2025-12-05..2026-02-20 | 150 | 0.4004 | 255 | 45.1% | 1.21 | +0.114R | +29.03R |
| 3 | 2024-11-10..2026-02-20 | 2026-02-22..2026-05-08 | 124 | 0.4038 | 159 | 33.3% | 0.74 | -0.172R | -27.32R |
| 4 | 2025-01-26..2026-05-08 | 2026-05-10..2026-07-27 | 0 | 0.3988 | 234 | 46.6% | 1.26 | +0.135R | +31.64R |
| 5 | 2025-04-14..2026-07-24 | 2026-07-27..2026-10-13 | 42 | 0.3958 | 136 | 27.2% | 0.57 | -0.304R | -41.37R |
| 6 | 2025-07-01..2026-10-12 | 2026-10-13..2026-12-29 | 114 | 0.4034 | 188 | 40.4% | 0.99 | -0.005R | -0.88R |

## 2. 3-Way Exit A/B Test (Identical OOS Signals)
| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline (Fixed SL/TP 1.5R) | 1277 | 40.8% | +1.436R | -0.972R | **+0.0102R** | **1.018** | +12.98R | 56.02R |
| Simple BE (1.0R -> +0.05R) | 1277 | 50.2% | +1.040R | -0.978R | **+0.0349R** | **1.072** | +44.54R | 42.63R |
| 5-Step Profit-Trap Ladder | 1277 | 54.2% | +0.798R | -0.872R | **+0.0331R** | **1.083** | +42.29R | 35.09R |

> **Best Expectancy Exit Mode on OOS:** `simple_be` (`+0.0349R/trade`, PF `1.072`)

## 2B. Per-Symbol OOS Breakdown (Mode: `baseline`)
| Symbol | OOS Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) | MC Prob(Profit) @0.5% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSDc | 832 | 43.1% | +1.467R | -0.987R | **+0.0722R** | **1.129** | +60.09R | 51.44R | 0.0% |
| EURUSDc | 211 | 36.0% | +1.328R | -0.936R | **-0.1203R** | **0.799** | -25.38R | 27.88R | 0.0% |
| USDJPYc | 176 | 38.1% | +1.371R | -0.971R | **-0.0795R** | **0.868** | -13.99R | 25.09R | 0.0% |
| AUDUSDc | 58 | 32.8% | +1.500R | -0.929R | **-0.1334R** | **0.786** | -7.74R | 16.04R | 0.0% |

## 3. Monte Carlo Stress Test (3,000 runs | Mode: `baseline` | Slippage 0.02–0.08R | Drop 7.5% Winners)
| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.50% | 0.0% | -42.08% | -46.18% | 45.79% | **51.02%** | 53.71% |
| 1.00% | 0.0% | -67.89% | -72.26% | 71.75% | **76.86%** | 79.26% |

## 4. Gemini API Critic Counterfactual A/B Log
- Log file `C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_gemini_ab_log.csv` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring.
