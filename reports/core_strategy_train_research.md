# Core Strategy Research Report — Strictly TRAIN ONLY <= 2025-11-29 (2026-12-30 20:10)

- **Window:** `XAUUSDc M15` `2024-06-05` .. `2025-11-28` (`34,749` bars = `17.8` mo / `1.48` yr) — **ZERO Embargo (`2025-11-30`) & ZERO OOS (`>= 2025-12-01`) TOUCHED**
- **Execution Model:** Next-bar Open (`opens[t+1]`), Strict Non-Overlapping (1 Active Trade), Conservative Intrabar (SL before TP), Live Spread `0.20 USD` + Slippage `0.20` (`0.40 USD` Normal) / `+0.40` (`0.60 USD` Harsh)
- **Selection Gates (Pure Rules, Pre-ML):** `PF >= 1.20` AND `Max DD <= 20R` AND `Trades/Yr >= 100` AND `Both BUY & SELL PF >= 1.00`

## 1. Head-to-Head Comparison & 4-Gate Scorecard (Normal `0.40` | Harsh `0.60 USD`)
| Strategy | Trades | **Tr/Yr** | WR % | Expectancy | **PF (Norm)** | PF (Harsh) | Total R | **Max DD** | BUY (n/PF) | SELL (n/PF) | **4-Gate Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR) | 345 | **233** | 40.0% | +0.0761R | **1.141** | 1.096 | +26.24R | **23.48R** | 226/1.28 | 119/0.91 | **FAIL: PF<1.20, DD>20R, 1-SideOnly** |
| S1b: Donchian-20 Breakout + Fixed TP 2.0R | 366 | **247** | 34.1% | +0.0226R | **1.034** | 1.034 | +8.26R | **24.00R** | 236/1.31 | 130/0.63 | **FAIL: PF<1.20, DD>20R, 1-SideOnly** |
| S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat | 168 | **113** | 43.5% | +0.0453R | **1.092** | 1.066 | +7.61R | **13.64R** | 113/1.07 | 55/1.15 | **FAIL: PF<1.20** |
| S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat | 168 | **113** | 52.4% | +0.0547R | **1.132** | 1.096 | +9.19R | **10.01R** | 113/1.13 | 55/1.13 | **FAIL: PF<1.20** |
| S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R | 124 | **84** | 40.3% | +0.1906R | **1.319** | 1.302 | +23.64R | **8.00R** | 99/1.56 | 25/0.63 | **FAIL: Tr/Yr<100, 1-SideOnly** |
| S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R | 129 | **87** | 55.0% | +0.1977R | **1.440** | 1.390 | +25.50R | **7.90R** | 104/1.71 | 25/0.60 | **FAIL: Tr/Yr<100, 1-SideOnly** |

## 2. True Bootstrap Monte Carlo (3,000 runs, replace=True, 0.50% Risk/Trade, Normal Cost 0.40 USD)
| Strategy | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR) | 345 | **71.6%** | +9.52% | -13.83% | 11.81% | **21.73%** |
| S1b: Donchian-20 Breakout + Fixed TP 2.0R | 366 | **48.5%** | -0.42% | -19.84% | 13.96% | **25.52%** |
| S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat | 168 | **60.5%** | +2.04% | -10.09% | 7.12% | **13.57%** |
| S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat | 168 | **65.8%** | +2.84% | -8.64% | 6.31% | **12.29%** |
| S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R | 124 | **89.0%** | +10.81% | -3.15% | 5.53% | **10.35%** |
| S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R | 129 | **94.7%** | +12.02% | -0.26% | 4.52% | **8.39%** |

## 3. Chronological 3-Block Stability Inside Train (<= 2025-11-30)
### S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR)
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 115 | 39.1% | -0.0020R | **0.997** | -0.22R | 17.14R |
| Block 2 (2024-12-02..2025-06-01) | 121 | 35.5% | +0.1219R | **1.215** | +14.75R | 23.48R |
| Block 3 (2025-06-01..2025-11-28) | 109 | 45.9% | +0.1075R | **1.222** | +11.72R | 12.20R |

### S1b: Donchian-20 Breakout + Fixed TP 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 121 | 33.1% | -0.0012R | **0.998** | -0.14R | 16.14R |
| Block 2 (2024-12-02..2025-06-01) | 132 | 31.8% | -0.0455R | **0.933** | -6.00R | 24.00R |
| Block 3 (2025-06-01..2025-11-28) | 113 | 38.0% | +0.1274R | **1.206** | +14.40R | 9.00R |

### S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 59 | 49.1% | +0.0208R | **1.047** | +1.23R | 4.40R |
| Block 2 (2024-12-02..2025-06-01) | 49 | 38.8% | -0.0155R | **0.971** | -0.76R | 12.59R |
| Block 3 (2025-06-01..2025-11-28) | 60 | 41.7% | +0.1190R | **1.234** | +7.14R | 7.26R |

### S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 59 | 54.2% | +0.0192R | **1.049** | +1.13R | 4.91R |
| Block 2 (2024-12-02..2025-06-01) | 49 | 51.0% | +0.0645R | **1.155** | +3.16R | 8.37R |
| Block 3 (2025-06-01..2025-11-28) | 60 | 51.7% | +0.0817R | **1.187** | +4.90R | 6.82R |

### S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 42 | 28.6% | -0.1429R | **0.800** | -6.00R | 8.00R |
| Block 2 (2024-12-02..2025-06-01) | 39 | 48.7% | +0.4194R | **1.818** | +16.36R | 4.00R |
| Block 3 (2025-06-01..2025-11-28) | 43 | 44.2% | +0.3089R | **1.553** | +13.28R | 6.00R |

### S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 45 | 51.1% | -0.0733R | **0.850** | -3.30R | 7.90R |
| Block 2 (2024-12-02..2025-06-01) | 41 | 63.4% | +0.4268R | **2.167** | +17.50R | 3.00R |
| Block 3 (2025-06-01..2025-11-28) | 43 | 51.2% | +0.2628R | **1.538** | +11.30R | 5.00R |
