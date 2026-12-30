# AuraQuant Quant Validation Report — M15 (2026-12-30 18:38)

- **Timeframe:** `M15` | **Dataset:** `23,929` causal samples (`{'MT5': 60000}`) | TP=`1.50R` | Embargo=`24h`
- **Total Concatenated OOS Trades:** `290` across `6` sequential rolling folds

## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)
| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2026-05-15..2026-09-04 | 2026-09-06..2026-09-25 | 0 | 0.4065 | 33 | 57.6% | 1.98 | +0.414R | +13.68R |
| 2 | 2026-06-02..2026-09-24 | 2026-09-25..2026-10-14 | 162 | 0.3839 | 25 | 20.0% | 0.38 | -0.500R | -12.50R |
| 3 | 2026-06-21..2026-10-13 | 2026-10-14..2026-11-02 | 146 | 0.3933 | 29 | 48.3% | 1.37 | +0.192R | +5.57R |
| 4 | 2026-07-10..2026-10-30 | 2026-11-02..2026-11-20 | 164 | 0.3869 | 54 | 57.4% | 2.02 | +0.435R | +23.50R |
| 5 | 2026-07-29..2026-11-20 | 2026-11-22..2026-12-10 | 0 | 0.4101 | 82 | 39.0% | 0.96 | -0.024R | -2.00R |
| 6 | 2026-08-17..2026-12-09 | 2026-12-10..2026-12-29 | 179 | 0.3925 | 67 | 44.8% | 1.22 | +0.119R | +8.00R |

## 2. 3-Way Exit A/B Test (Identical OOS Signals)
| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline (Fixed SL/TP 1.5R) | 290 | 45.2% | +1.490R | -1.000R | **+0.1250R** | **1.228** | +36.25R | 24.50R |
| Simple BE (1.0R -> +0.05R) | 290 | 52.8% | +1.052R | -1.000R | **+0.0825R** | **1.175** | +23.92R | 26.25R |
| 5-Step Profit-Trap Ladder | 290 | 57.9% | +0.773R | -0.914R | **+0.0631R** | **1.164** | +18.29R | 16.16R |

> **Best Expectancy Exit Mode on OOS:** `baseline` (`+0.1250R/trade`, PF `1.228`)

## 3. Monte Carlo Stress Test (3,000 runs | Mode: `baseline` | Slippage 0.02–0.08R | Drop 7.5% Winners)
| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.50% | 93.3% | +3.31% | -0.49% | 9.44% | **14.17%** | 16.38% |
| 1.00% | 89.1% | +5.60% | -2.00% | 18.26% | **26.55%** | 30.32% |

## 4. Gemini API Critic Counterfactual A/B Log
- Log file `C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_gemini_ab_log.csv` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring.
