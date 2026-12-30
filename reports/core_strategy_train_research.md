# Core Strategy Research Report — Strictly TRAIN ONLY (2026-12-30 20:06)

- **Window:** `XAUUSDc M15` `2024-06-05` .. `2025-11-30` (`34,753` bars ≈ `17.9` months) — **ZERO OOS (`>= 2025-12-01`) TOUCHED**
- **Execution Model:** Next-bar Open (`opens[t+1]`), Strict 1 Active Trade, Conservative Intrabar (SL before TP), Spread+Slippage = `0.40 USD` (Normal) / `0.60 USD` (Harsh)
- **Design:** Pure Rule-Based (NO ML, NO Gemini, 100% MT5-parity indicators, textbook defaults — NO parameter grid-search)

## 1. Head-to-Head Comparison (Normal Cost = `0.40 USD` | Harsh Cost = `0.60 USD`)
| Strategy | Trades | WR % | AvgWin | AvgLoss | Expectancy | **PF (0.40)** | **PF (0.60)** | Total R | **Max DD (R)** | BUY (n / PF) | SELL (n / PF) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR) | 345 | 40.0% | +1.54R | -0.90R | **+0.0766R** | **1.142** | 1.098 | +26.44R | **23.48R** | 226 / 1.28 | 119 / 0.91 |
| S1b: Donchian-20 Breakout + Fixed TP 2.0R | 366 | 34.1% | +1.99R | -1.00R | **+0.0230R** | **1.035** | 1.035 | +8.41R | **24.00R** | 236 / 1.31 | 130 / 0.63 |
| S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat | 168 | 43.5% | +1.24R | -0.87R | **+0.0446R** | **1.090** | 1.064 | +7.49R | **13.64R** | 113 / 1.06 | 55 / 1.15 |
| S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat | 168 | 52.4% | +0.90R | -0.87R | **+0.0540R** | **1.130** | 1.094 | +9.07R | **10.01R** | 113 / 1.13 | 55 / 1.13 |
| S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R | 124 | 40.3% | +1.95R | -1.00R | **+0.1906R** | **1.319** | 1.302 | +23.64R | **8.00R** | 99 / 1.56 | 25 / 0.63 |
| S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R | 129 | 55.0% | +1.18R | -1.00R | **+0.1977R** | **1.440** | 1.390 | +25.50R | **7.90R** | 104 / 1.71 | 25 / 0.60 |

## 2. True Bootstrap Monte Carlo (3,000 runs, replace=True, 0.50% Risk/Trade, Normal Cost 0.40 USD)
| Strategy | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR) | 345 | **71.8%** | +9.62% | -13.74% | 11.78% | **21.73%** |
| S1b: Donchian-20 Breakout + Fixed TP 2.0R | 366 | **48.7%** | -0.33% | -19.77% | 13.95% | **25.52%** |
| S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat | 168 | **60.4%** | +1.98% | -10.10% | 7.16% | **13.62%** |
| S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat | 168 | **65.6%** | +2.75% | -8.64% | 6.33% | **12.35%** |
| S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R | 124 | **89.0%** | +10.81% | -3.15% | 5.53% | **10.35%** |
| S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R | 129 | **94.7%** | +12.02% | -0.26% | 4.52% | **8.39%** |

## 3. Chronological 3-Block Stability Inside Train (<= 2025-11-30)
### S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR)
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 115 | 39.1% | -0.0020R | **0.997** | -0.22R | 17.14R |
| Block 2 (2024-12-03..2025-06-02) | 122 | 36.1% | +0.1436R | **1.256** | +17.52R | 23.48R |
| Block 3 (2025-06-02..2025-11-30) | 108 | 45.4% | +0.0847R | **1.173** | +9.14R | 12.20R |

### S1b: Donchian-20 Breakout + Fixed TP 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 121 | 33.1% | -0.0012R | **0.998** | -0.14R | 16.14R |
| Block 2 (2024-12-03..2025-06-02) | 133 | 32.3% | -0.0301R | **0.956** | -4.00R | 24.00R |
| Block 3 (2025-06-02..2025-11-30) | 112 | 37.5% | +0.1121R | **1.179** | +12.56R | 9.00R |

### S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 59 | 49.1% | +0.0208R | **1.047** | +1.23R | 4.40R |
| Block 2 (2024-12-03..2025-06-02) | 49 | 38.8% | -0.0155R | **0.971** | -0.76R | 12.59R |
| Block 3 (2025-06-02..2025-11-30) | 60 | 41.7% | +0.1170R | **1.230** | +7.02R | 7.26R |

### S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 59 | 54.2% | +0.0192R | **1.049** | +1.13R | 4.91R |
| Block 2 (2024-12-03..2025-06-02) | 49 | 51.0% | +0.0645R | **1.155** | +3.16R | 8.37R |
| Block 3 (2025-06-02..2025-11-30) | 60 | 51.7% | +0.0797R | **1.182** | +4.78R | 6.82R |

### S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 42 | 28.6% | -0.1429R | **0.800** | -6.00R | 8.00R |
| Block 2 (2024-12-03..2025-06-02) | 39 | 48.7% | +0.4194R | **1.818** | +16.36R | 4.00R |
| Block 3 (2025-06-02..2025-11-30) | 43 | 44.2% | +0.3089R | **1.553** | +13.28R | 6.00R |

### S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-03) | 45 | 51.1% | -0.0733R | **0.850** | -3.30R | 7.90R |
| Block 2 (2024-12-03..2025-06-02) | 41 | 63.4% | +0.4268R | **2.167** | +17.50R | 3.00R |
| Block 3 (2025-06-02..2025-11-30) | 43 | 51.2% | +0.2628R | **1.538** | +11.30R | 5.00R |
