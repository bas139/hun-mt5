# Core Strategy Research Report — Strictly TRAIN ONLY <= 2025-11-29 (2026-12-30 20:13)

- **Window:** `XAUUSDc M15` `2024-06-05` .. `2025-11-28` (`34,749` bars = `17.8` mo / `1.48` yr) — **ZERO Embargo (`2025-11-30`) & ZERO OOS (`>= 2025-12-01`) TOUCHED**
- **Execution Model:** Next-bar Open (`opens[t+1]`), Strict Non-Overlapping (1 Active Trade), Conservative Intrabar (SL before TP), Live Spread `0.20 USD` + Slippage `0.20` (`0.40 USD` Normal) / `+0.40` (`0.60 USD` Harsh)
- **Selection Gates (Pure Rules, Pre-ML):** `PF >= 1.20` AND `Max DD <= 20R` AND `Trades/Yr >= 100` AND `Both BUY & SELL PF >= 1.00`

## 1. Head-to-Head Comparison & 4-Gate Scorecard (Normal `0.40` | Harsh `0.60 USD`)
| Strategy | Trades | **Tr/Yr** | WR % | Expectancy | **PF (Norm)** | PF (Harsh) | Total R | **Max DD** | BUY (n/PF) | SELL (n/PF) | **4-Gate Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| S2c1: Asian Box ORB (Uncapped -> EOD Flat Only) | 168 | **113** | 42.3% | +0.1481R | **1.293** | 1.263 | +24.88R | **11.06R** | 113/1.24 | 55/1.41 | **PASS (4/4)** |
| S2c2: Asian Box ORB (Uncapped -> Trail 2.5 ATR + EOD) | 168 | **113** | 44.6% | +0.1263R | **1.292** | 1.244 | +21.21R | **10.95R** | 113/1.22 | 55/1.44 | **PASS (4/4)** |
| S4a: Single-HTF H1 EMA Pullback + Fixed TP 2.0R | 190 | **128** | 41.6% | +0.2418R | **1.416** | 1.385 | +45.94R | **9.00R** | 135/1.64 | 55/0.97 | **FAIL: 1-SideOnly** |
| S4b: Single-HTF H1 EMA Pullback + Trail 2.5 ATR | 199 | **134** | 43.2% | +0.2912R | **1.602** | 1.528 | +57.95R | **7.90R** | 143/1.80 | 56/1.14 | **PASS (4/4)** |
| S5a: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 2.0R | 589 | **397** | 30.7% | -0.0904R | **0.869** | 0.807 | -53.25R | **86.39R** | 264/1.02 | 325/0.76 | **FAIL: PF<1.20, DD>20R, 1-SideOnly** |
| S5b: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 1.5R | 625 | **422** | 36.2% | -0.1001R | **0.843** | 0.783 | -62.57R | **86.71R** | 277/0.98 | 348/0.74 | **FAIL: PF<1.20, DD>20R, 1-SideOnly** |
| S6a: Volatility Squeeze Breakout + Trail 2.5 ATR | 104 | **70** | 35.6% | +0.0372R | **1.066** | 1.042 | +3.87R | **18.11R** | 66/0.82 | 38/1.52 | **FAIL: PF<1.20, Tr/Yr<100, 1-SideOnly** |
| S6b: Volatility Squeeze Breakout + Fixed TP 2.0R | 106 | **72** | 36.8% | +0.1038R | **1.164** | 1.164 | +11.00R | **11.00R** | 66/1.00 | 40/1.48 | **FAIL: PF<1.20, Tr/Yr<100** |

## 2. True Bootstrap Monte Carlo (3,000 runs, replace=True, 0.50% Risk/Trade, Normal Cost 0.40 USD)
| Strategy | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| S2c1: Asian Box ORB (Uncapped -> EOD Flat Only) | 168 | **85.7%** | +10.80% | -5.58% | 6.80% | **12.83%** |
| S2c2: Asian Box ORB (Uncapped -> Trail 2.5 ATR + EOD) | 168 | **84.2%** | +8.91% | -4.72% | 5.76% | **10.68%** |
| S4a: Single-HTF H1 EMA Pullback + Fixed TP 2.0R | 190 | **98.0%** | +22.77% | +3.71% | 5.79% | **10.55%** |
| S4b: Single-HTF H1 EMA Pullback + Trail 2.5 ATR | 199 | **99.3%** | +29.33% | +6.67% | 5.71% | **10.05%** |
| S5a: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 2.0R | 589 | **1.9%** | -29.20% | -45.76% | 33.61% | **47.87%** |
| S5b: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 1.5R | 625 | **0.6%** | -31.65% | -46.43% | 34.92% | **48.07%** |
| S6a: Volatility Squeeze Breakout + Trail 2.5 ATR | 104 | **50.8%** | +0.22% | -12.16% | 7.94% | **15.02%** |
| S6b: Volatility Squeeze Breakout + Fixed TP 2.0R | 106 | **68.9%** | +4.23% | -7.51% | 6.19% | **12.23%** |

## 3. Chronological 3-Block Stability Inside Train (<= 2025-11-30)
### S2c1: Asian Box ORB (Uncapped -> EOD Flat Only)
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 59 | 45.8% | +0.0334R | **1.070** | +1.97R | 7.40R |
| Block 2 (2024-12-02..2025-06-01) | 49 | 38.8% | +0.1138R | **1.211** | +5.58R | 9.94R |
| Block 3 (2025-06-01..2025-11-28) | 60 | 41.7% | +0.2889R | **1.567** | +17.33R | 7.26R |

### S2c2: Asian Box ORB (Uncapped -> Trail 2.5 ATR + EOD)
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 59 | 52.5% | +0.0837R | **1.214** | +4.94R | 6.15R |
| Block 2 (2024-12-02..2025-06-01) | 49 | 38.8% | +0.1669R | **1.368** | +8.18R | 9.12R |
| Block 3 (2025-06-01..2025-11-28) | 60 | 41.7% | +0.1349R | **1.296** | +8.10R | 7.63R |

### S4a: Single-HTF H1 EMA Pullback + Fixed TP 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 62 | 35.5% | +0.0645R | **1.100** | +4.00R | 8.00R |
| Block 2 (2024-12-02..2025-06-01) | 65 | 50.8% | +0.5313R | **2.097** | +34.53R | 4.00R |
| Block 3 (2025-06-01..2025-11-28) | 63 | 38.1% | +0.1176R | **1.190** | +7.41R | 9.00R |

### S4b: Single-HTF H1 EMA Pullback + Trail 2.5 ATR
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 68 | 35.3% | +0.1517R | **1.289** | +10.32R | 7.90R |
| Block 2 (2024-12-02..2025-06-01) | 67 | 50.8% | +0.5635R | **2.299** | +37.75R | 4.00R |
| Block 3 (2025-06-01..2025-11-28) | 64 | 43.8% | +0.1543R | **1.313** | +9.87R | 5.51R |

### S5a: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 201 | 31.8% | -0.0604R | **0.911** | -12.15R | 28.15R |
| Block 2 (2024-12-02..2025-06-01) | 198 | 26.8% | -0.2003R | **0.726** | -39.66R | 45.66R |
| Block 3 (2025-06-01..2025-11-28) | 190 | 33.7% | -0.0076R | **0.988** | -1.44R | 33.58R |

### S5b: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 1.5R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 210 | 37.1% | -0.0810R | **0.871** | -17.01R | 26.01R |
| Block 2 (2024-12-02..2025-06-01) | 209 | 29.7% | -0.2584R | **0.633** | -54.00R | 60.00R |
| Block 3 (2025-06-01..2025-11-28) | 206 | 41.8% | +0.0410R | **1.071** | +8.45R | 21.20R |

### S6a: Volatility Squeeze Breakout + Trail 2.5 ATR
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 17 | 23.5% | -0.5612R | **0.106** | -9.54R | 9.54R |
| Block 2 (2024-12-02..2025-06-01) | 46 | 37.0% | +0.2401R | **1.410** | +11.04R | 9.59R |
| Block 3 (2025-06-01..2025-11-28) | 41 | 39.0% | +0.0576R | **1.114** | +2.36R | 4.00R |

### S6b: Volatility Squeeze Breakout + Fixed TP 2.0R
| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Block 1 (2024-06-05..2024-12-02) | 17 | 29.4% | -0.1176R | **0.833** | -2.00R | 5.00R |
| Block 2 (2024-12-02..2025-06-01) | 48 | 39.6% | +0.1875R | **1.310** | +9.00R | 10.00R |
| Block 3 (2025-06-01..2025-11-28) | 41 | 36.6% | +0.0976R | **1.154** | +4.00R | 6.00R |
