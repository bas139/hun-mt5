# USTECm (Nasdaq 100) M5 Zero-Lookahead + Purged Walk-Forward Research (2027-01-02 14:05)

- **Data:** Exness MT5 `USTECm` `50,000` M5 bars | Median Spread `1.12 pt` | P90 Spread `3.24 pt`
- **Train Window:** `2026-04-20` .. `2026-10-01` (`32,501` bars) -> **7-Day Purged Embargo** -> **OOS Window:** `2026-10-08` .. `2026-12-31` (`16,125` bars)
- **Execution:** Next-bar Open (`opens[t+1]`), Exact Per-Bar Exness Spread + `0.5 pt` Normal / `1.5 pt` Harsh extra slippage, SL-before-TP, Daily `-2R` Kill Switch, Zero Martingale
- **4-Gate Verdict:** `PF(Norm) >= 1.20` AND `Max DD <= 20R` AND `Tr/Yr >= 80` AND `Both BUY & SELL PF >= 1.00`

## 1. Train Scorecard (Strict Zero-Lookahead)
| Variant | Trades | Tr/Yr | WR % | Exp (R) | PF (Norm) | PF (Harsh) | Total R | Max DD | BUY (n/PF) | SELL (n/PF) | Train Gate |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| U1: Turbo Pullback (13-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 31 | 69 | 38.7% | +0.107R | **1.235** | 1.199 | +3.3R | 7.4R | 21/1.30 | 10/1.15 | **FAIL** |
| U2: Turbo Pullback (13-20 UTC | 1.2H1 SL | 2.0M15 Trail) | 32 | 71 | 56.2% | +0.123R | **1.281** | 1.244 | +3.9R | 8.3R | 22/1.46 | 10/1.05 | **FAIL** |
| U3: Turbo Pullback (13-20 UTC | Fixed 2.0R + BE +1.0R) | 33 | 73 | 57.6% | +0.184R | **1.431** | 1.411 | +6.1R | 7.3R | 23/1.75 | 10/1.00 | **FAIL** |
| U4: Turbo Rapid +Brk8 (12-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 57 | 127 | 40.4% | +0.194R | **1.403** | 1.363 | +11.1R | 10.0R | 39/1.81 | 18/0.75 | **FAIL** |
| U5: Full London+NY (07-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 61 | 135 | 37.7% | -0.016R | **0.969** | 0.938 | -1.0R | 15.1R | 44/0.93 | 17/1.05 | **FAIL** |

## 2. Locked One-Shot OOS Validation (Post 7-Day Embargo)
| Variant | Trades | Tr/Yr | WR % | Exp (R) | **OOS PF (Norm)** | OOS PF (Harsh) | Total R | Max DD | BUY (n/PF) | SELL (n/PF) | MC Prob(+) | MC 95% DD |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| U1: Turbo Pullback (13-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 11 | 48 | 45.5% | +0.188R | **1.367** | 1.342 | +2.1R | 3.6R | 2/99.99 | 9/1.18 | 64.0% | 6.7% |
| U2: Turbo Pullback (13-20 UTC | 1.2H1 SL | 2.0M15 Trail) | 12 | 52 | 50.0% | +0.315R | **1.835** | 1.789 | +3.8R | 3.1R | 2/99.99 | 10/1.53 | 76.4% | 5.3% |
| U3: Turbo Pullback (13-20 UTC | Fixed 2.0R + BE +1.0R) | 11 | 48 | 63.6% | +0.198R | **1.542** | 1.527 | +2.2R | 3.0R | 2/99.99 | 9/1.52 | 70.3% | 5.7% |
| U4: Turbo Rapid +Brk8 (12-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 28 | 122 | 57.1% | +0.594R | **2.619** | 2.728 | +16.6R | 2.7R | 3/99.99 | 25/2.48 | 97.5% | 6.3% |
| U5: Full London+NY (07-20 UTC | 1.2H1 SL | 3.0M15 Trail) | 23 | 100 | 52.2% | +0.863R | **3.201** | 2.371 | +19.9R | 3.8R | 3/1.63 | 20/3.40 | 96.8% | 6.6% |
