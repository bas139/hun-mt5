# BTCUSDm M5 (H1–H4 HTF) Research Report — Strictly TRAIN ONLY <= 2026-08-31 (2027-01-01 19:57)

- **Window:** Official Exness `BTCUSDm` Real Ticks -> M5 `2025-11-01` .. `2026-08-31` (`86,893` M5 bars = `10.0` mo / `0.83` yr)
- **Leakage Guard:** Embargo (`2026-09-01..2026-09-07`) & OOS (`2026-09-08..2026-12-31`) strictly excluded!
- **Real Exness Spread (Train):** Median `$14.00` | P75 `$18.00` | P90 `$18.00` | P95 `$18.00` | Max `$27.00`
- **Execution:** Next-bar Open (`opens[t+1]`), Exact Per-Bar Bid/Ask Spread + `$10` Normal / `$25` Harsh extra slippage, SL-before-TP conservative intrabar, Daily `-2R` Kill Switch
- **4-Gate Criteria:** `PF (Norm) >= 1.20` AND `Max DD <= 20R` AND `Trades/Yr >= 80` AND `Both BUY & SELL PF >= 1.00`

## 1. Head-to-Head Scorecard (Real Spread + $10 Normal | +$25 Harsh)
| Key | Strategy | Trades | **Tr/Yr** | WR % | Expectancy | **PF (Norm)** | PF (Harsh) | Total R | **Max DD** | BUY (n/PF) | SELL (n/PF) | **Verdict** |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| B1a | B1a: Dual-HTF (H4+H1) EMA Pullback + Fixed 2.0R | 297 | **357** | 32.3% | -0.0478R | **0.929** | 0.848 | -14.20R | **22.20R** | 124/0.62 | 173/1.20 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B1b | B1b: Dual-HTF (H4+H1) EMA Pullback + Trail 2.5 ATR | 314 | **377** | 33.1% | +0.0056R | **1.010** | 0.888 | +1.77R | **50.81R** | 129/0.80 | 185/1.18 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B1c | B1c: H1-Only EMA Pullback + Trail 2.5 ATR | 458 | **550** | 32.5% | -0.0559R | **0.905** | 0.813 | -25.61R | **62.61R** | 212/0.68 | 246/1.13 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B2a | B2a: Dual-HTF (H4+H1) M5 Sweep Reclaim + Fixed 2.0R | 489 | **588** | 26.4% | -0.2216R | **0.694** | 0.679 | -108.38R | **122.38R** | 237/0.62 | 252/0.77 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B2b | B2b: Dual-HTF (H4+H1) M5 Sweep Reclaim + Trail 2.5 ATR | 534 | **642** | 29.2% | -0.1650R | **0.739** | 0.670 | -88.13R | **92.78R** | 265/0.70 | 269/0.78 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B2c | B2c: H1-Only M5 Sweep Reclaim + Trail 2.5 ATR | 724 | **870** | 30.0% | -0.1341R | **0.786** | 0.691 | -97.10R | **103.41R** | 391/0.81 | 333/0.76 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B3a | B3a: Dual-HTF (H4+H1) Squeeze Breakout + Trail 2.5 ATR | 360 | **433** | 23.9% | -0.2077R | **0.675** | 0.606 | -74.75R | **92.15R** | 167/0.61 | 193/0.74 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B3b | B3b: Dual-HTF (H4+H1) Squeeze Breakout + Fixed 2.0R | 348 | **418** | 27.3% | -0.1810R | **0.751** | 0.662 | -63.00R | **75.00R** | 159/0.52 | 189/0.98 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B4a | B4a: Dual-HTF (H4+H1) Donchian-20 Momentum + Trail 2.5 ATR | 427 | **513** | 32.1% | -0.0845R | **0.860** | 0.815 | -36.08R | **72.53R** | 184/0.78 | 243/0.92 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B4b | B4b: Dual-HTF (H4+H1) Donchian-20 Momentum + Fixed 2.5R | 415 | **499** | 27.5% | -0.0497R | **0.931** | 0.899 | -20.61R | **65.31R** | 176/0.74 | 239/1.09 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| B4c | B4c: H1-Only Donchian-20 Momentum + Trail 2.5 ATR | 604 | **726** | 31.3% | -0.0948R | **0.841** | 0.776 | -57.27R | **95.51R** | 280/0.73 | 324/0.94 | FAIL: PF<1.20, DD>20R, 1-SideOnly |
| C4f | C4f: H4(20/50/100)+H1(20/50,ADX>=20) Active-Session M5 Pullback + 1.2H1 SL + 2.0H1 Trail | 95 | **114** | 32.6% | +0.2657R | **1.458** | 1.441 | +25.24R | **9.87R** | 36/0.62 | 59/2.08 | FAIL: 1-SideOnly |
| C3i | C3i: H4(20/50/200)+H1(20/50,ADX>=18) Active-Session M5 H1-Donch20 + 1.5H1 SL + 2.0H1 Trail | 66 | **79** | 37.9% | +0.1050R | **1.200** | 1.189 | +6.93R | **14.42R** | 21/1.38 | 45/1.14 | FAIL: Tr/Yr<80 |

## 2. True Bootstrap Monte Carlo (3,000 runs, 1.0% Risk/Trade, Real Spread + $10)
| Key | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| B1a | 297 | **22.0%** | -16.67% | -44.18% | 29.72% | **48.85%** |
| B1b | 314 | **45.5%** | -2.95% | -40.64% | 28.26% | **47.76%** |
| B1c | 458 | **18.2%** | -26.42% | -57.02% | 41.25% | **61.25%** |
| B2a | 489 | **0.0%** | -67.79% | -79.69% | 69.75% | **80.46%** |
| B2b | 534 | **0.9%** | -61.88% | -78.57% | 66.17% | **80.18%** |
| B2c | 724 | **1.0%** | -66.43% | -82.84% | 71.01% | **84.30%** |
| B3a | 360 | **0.4%** | -54.63% | -70.77% | 58.42% | **72.28%** |
| B3b | 348 | **0.6%** | -48.39% | -66.02% | 52.33% | **67.61%** |
| B4a | 427 | **8.5%** | -33.79% | -59.86% | 44.05% | **62.74%** |
| B4b | 415 | **18.9%** | -23.70% | -54.11% | 38.58% | **58.83%** |
| B4c | 604 | **4.5%** | -46.86% | -70.95% | 55.27% | **73.62%** |
| C4f | 95 | **89.1%** | +26.47% | -6.46% | 11.00% | **20.65%** |
| C3i | 66 | **67.1%** | +5.82% | -13.82% | 9.73% | **18.98%** |

## 3. Chronological 3-Block Stability Inside Train (PF >= 1.05 candidates)
### C4f: H4(20/50/100)+H1(20/50,ADX>=20) Active-Session M5 Pullback + 1.2H1 SL + 2.0H1 Trail
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2025-11-01..2026-02-10) | 30 | 36.7% | +0.4898R | **1.817** | +14.69R | 9.87R |
| Block 2 (2026-02-10..2026-05-22) | 32 | 28.1% | -0.2017R | **0.651** | -6.46R | 9.68R |
| Block 3 (2026-05-22..2026-08-31) | 33 | 33.3% | +0.5154R | **1.916** | +17.01R | 8.33R |

### C3i: H4(20/50/200)+H1(20/50,ADX>=18) Active-Session M5 H1-Donch20 + 1.5H1 SL + 2.0H1 Trail
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2025-11-01..2026-02-10) | 19 | 47.4% | +0.4360R | **1.964** | +8.28R | 4.00R |
| Block 2 (2026-02-10..2026-05-22) | 27 | 22.2% | -0.5341R | **0.218** | -14.42R | 14.42R |
| Block 3 (2026-05-22..2026-08-31) | 20 | 50.0% | +0.6534R | **2.699** | +13.07R | 3.94R |

