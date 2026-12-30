# AuraQuant Quant Validation Report (2026-12-30 18:27)

- **Dataset:** `27,606` causal samples (`{'MT5': 100000}`) | TP=`1.50R` | Embargo=`24h`
- **Total Concatenated OOS Trades:** `500` across `6` sequential rolling folds

## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)
| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2026-08-25..2026-10-26 | 2026-10-27..2026-11-06 | 296 | 0.4061 | 55 | 38.2% | 0.92 | -0.046R | -2.54R |
| 2 | 2026-09-03..2026-11-06 | 2026-11-08..2026-11-17 | 240 | 0.3990 | 37 | 37.8% | 0.94 | -0.034R | -1.24R |
| 3 | 2026-09-14..2026-11-16 | 2026-11-17..2026-11-27 | 343 | 0.3933 | 93 | 47.3% | 1.30 | +0.157R | +14.61R |
| 4 | 2026-09-24..2026-11-27 | 2026-11-29..2026-12-09 | 100 | 0.3999 | 96 | 38.5% | 0.89 | -0.067R | -6.40R |
| 5 | 2026-10-05..2026-12-08 | 2026-12-09..2026-12-18 | 285 | 0.3906 | 187 | 46.0% | 1.26 | +0.139R | +25.91R |
| 6 | 2026-10-16..2026-12-18 | 2026-12-20..2026-12-30 | 34 | 0.3918 | 32 | 34.4% | 0.72 | -0.186R | -5.95R |

## 2. 3-Way Exit A/B Test (Identical OOS Signals)
| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline (Fixed SL/TP 1.5R) | 500 | 42.6% | +1.429R | -0.976R | **+0.0488R** | **1.087** | +24.38R | 33.04R |
| Simple BE (1.0R -> +0.05R) | 500 | 52.2% | +0.975R | -0.992R | **+0.0351R** | **1.074** | +17.55R | 34.51R |
| 5-Step Profit-Trap Ladder | 500 | 54.2% | +0.753R | -0.841R | **+0.0230R** | **1.060** | +11.48R | 37.04R |

> **Best Expectancy Exit Mode on OOS:** `baseline` (`+0.0488R/trade`, PF `1.087`)

## 3. Monte Carlo Stress Test (3,000 runs | Slippage 0.02–0.08R | Drop 7.5% Winners)
| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.50% | 0.0% | -11.38% | -15.51% | 18.47% | **24.57%** | 26.99% |
| 1.00% | 0.0% | -22.81% | -29.82% | 34.22% | **43.69%** | 47.28% |

## 4. Gemini API Critic Counterfactual A/B Log
- Log file `C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_gemini_ab_log.csv` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring.
