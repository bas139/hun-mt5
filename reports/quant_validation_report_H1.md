# AuraQuant Quant Validation Report — H1 (2026-12-30 18:39)

- **Timeframe:** `H1` | **Dataset:** `25,695` causal samples (`{'MT5': 60000}`) | TP=`1.50R` | Embargo=`24h`
- **Total Concatenated OOS Trades:** `342` across `6` sequential rolling folds

## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)
| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2024-06-19..2025-09-22 | 2025-09-23..2025-12-09 | 50 | 0.4009 | 46 | 30.4% | 0.64 | -0.253R | -11.62R |
| 2 | 2024-09-03..2025-12-08 | 2025-12-09..2026-02-24 | 48 | 0.3958 | 67 | 40.3% | 1.01 | +0.007R | +0.50R |
| 3 | 2024-11-19..2026-02-22 | 2026-02-24..2026-05-11 | 33 | 0.4054 | 37 | 43.2% | 1.14 | +0.081R | +3.00R |
| 4 | 2025-02-03..2026-05-08 | 2026-05-11..2026-07-27 | 42 | 0.3946 | 56 | 46.4% | 1.23 | +0.122R | +6.81R |
| 5 | 2025-04-21..2026-07-24 | 2026-07-27..2026-10-12 | 34 | 0.3929 | 68 | 30.9% | 0.68 | -0.214R | -14.57R |
| 6 | 2025-07-07..2026-10-09 | 2026-10-12..2026-12-28 | 32 | 0.3910 | 68 | 47.1% | 1.30 | +0.160R | +10.87R |

## 2. 3-Way Exit A/B Test (Identical OOS Signals)
| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline (Fixed SL/TP 1.5R) | 342 | 39.8% | +1.471R | -0.996R | **-0.0147R** | **0.976** | -5.02R | 25.57R |
| Simple BE (1.0R -> +0.05R) | 342 | 46.5% | +1.035R | -1.000R | **-0.0539R** | **0.899** | -18.45R | 37.05R |
| 5-Step Profit-Trap Ladder | 342 | 44.7% | +0.929R | -0.886R | **-0.0743R** | **0.848** | -25.42R | 41.63R |

> **Best Expectancy Exit Mode on OOS:** `baseline` (`-0.0147R/trade`, PF `0.976`)

## 3. Monte Carlo Stress Test (3,000 runs | Mode: `baseline` | Slippage 0.02–0.08R | Drop 7.5% Winners)
| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.50% | 0.0% | -17.18% | -20.26% | 20.76% | **25.36%** | 27.54% |
| 1.00% | 0.0% | -32.22% | -37.16% | 37.81% | **44.76%** | 47.92% |

## 4. Gemini API Critic Counterfactual A/B Log
- Log file `C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_gemini_ab_log.csv` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring.
