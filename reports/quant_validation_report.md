# AuraQuant Quant Validation Report (2026-12-30 16:34)

- **Dataset:** `27,922` causal samples (`{'MT5': 100000}`) | TP=`1.50R` | Embargo=`24h`
- **Total Concatenated OOS Trades:** `520` across `6` sequential rolling folds

## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)
| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2026-08-25..2026-10-26 | 2026-10-27..2026-11-06 | 302 | 0.4059 | 9 | 44.4% | 1.11 | +0.062R | +0.56R |
| 2 | 2026-09-03..2026-11-06 | 2026-11-08..2026-11-17 | 306 | 0.3910 | 17 | 70.6% | 3.60 | +0.765R | +13.00R |
| 3 | 2026-09-14..2026-11-16 | 2026-11-17..2026-11-27 | 367 | 0.3905 | 70 | 50.0% | 1.42 | +0.202R | +14.15R |
| 4 | 2026-09-24..2026-11-27 | 2026-11-29..2026-12-09 | 113 | 0.3989 | 102 | 34.3% | 0.76 | -0.160R | -16.31R |
| 5 | 2026-10-05..2026-12-08 | 2026-12-09..2026-12-18 | 282 | 0.3939 | 226 | 40.3% | 0.94 | -0.038R | -8.57R |
| 6 | 2026-10-16..2026-12-18 | 2026-12-20..2026-12-30 | 70 | 0.3924 | 96 | 38.5% | 0.87 | -0.080R | -7.71R |

## 2. 3-Way Exit A/B Test (Identical OOS Signals)
| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline (Fixed SL/TP 1.5R) | 520 | 41.1% | +1.388R | -0.986R | **-0.0094R** | **0.984** | -4.87R | 51.78R |
| Simple BE (1.0R -> +0.05R) | 520 | 51.5% | +0.971R | -0.987R | **+0.0224R** | **1.047** | +11.66R | 38.08R |
| 5-Step Profit-Trap Ladder | 520 | 52.5% | +0.739R | -0.842R | **-0.0121R** | **0.970** | -6.27R | 38.03R |

> **Best Expectancy Exit Mode on OOS:** `simple_be` (`+0.0224R/trade`, PF `1.047`)

## 3. Monte Carlo Stress Test (3,000 runs | Slippage 0.02–0.08R | Drop 7.5% Winners)
| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.50% | 0.0% | -15.71% | -19.29% | 20.55% | **25.87%** | 28.18% |
| 1.00% | 0.0% | -30.01% | -35.81% | 37.60% | **45.60%** | 48.97% |

## 4. Gemini API Critic Counterfactual A/B Log
- Log file `C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_gemini_ab_log.csv` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring.
