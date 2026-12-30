# AuraQuant_GoldDobby_Scalper — 100% Real-Tick Audit Report

- **Audit Commit Scope:** `e6975fa` locked presets (Zero parameter tuning) on branch `exp/gold-dobby-audit`
- **Real Tick Source (Read-Only):** `Common\Files\aq_ticks\XAUUSDc_*.bin` (112,050,602 real Exness Bid/Ask ticks)
- **Warmup / Eval Window:** Warmup `2025-11` | Eval `2025-12-01 .. 2026-12-29` (12.94 months, 25,272 M15 bars)
- **H1 / H2 Split:** `H1 = 2025-12-01 .. 2026-06-15` | `H2 = 2026-06-16 .. 2026-12-29`
- **USD High-Impact News (±60m):** `aq_usd_high_news_2024_2026.csv` (1,276 events, `2024-06-03..2026-12-31`)
- **Pass Gate (All 4 Required):** `H1 PF >= 1.15`, `H2 PF >= 1.15`, `PF ex-Top2 >= 1.10`, `Max Equity DD <= 25%`

## 1. Core Performance & Pass-Gate Table (News=ON, Exact Real Bid/Ask + Delay)

| Strategy / Delay | Baskets (/mo) | WR% | Spread/AvgWin | Net USD | PF | PF ex-Top1 | PF ex-Top2 | H1 PF (n) | H2 PF (n) | BUY PF (n) | SELL PF (n) | Verdict |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| Mode 1: Relick Grid (4L) @100ms | 176 (13.6) | 92.0% | 10.4% ($0.59) | +168.97 | 1.23 | 1.20 | 1.18 | 1.42 (75) | 1.10 (101) | 1.16 (73) | 1.28 (103) | **FAIL** |
| Mode 1: Relick Grid (4L) @250ms | 175 (13.5) | 92.0% | 10.3% ($0.59) | +129.87 | 1.16 | 1.14 | 1.12 | 1.46 (75) | 1.00 (100) | 1.03 (73) | 1.30 (102) | **FAIL** |
| Mode 2: IG Burst 5x0.01 @100ms | 259 (20.0) | 51.0% | 2.4% ($1.27) | -942.36 | 0.88 | 0.85 | 0.83 | 0.63 (119) | 1.26 (140) | 0.75 (122) | 1.00 (137) | **FAIL** |
| Mode 2: IG Burst 5x0.01 @250ms | 259 (20.0) | 50.2% | 2.4% ($1.27) | -1200.69 | 0.85 | 0.82 | 0.80 | 0.61 (119) | 1.22 (140) | 0.75 (122) | 0.94 (137) | **FAIL** |
| Control: Single 1x0.05 @100ms | 260 (20.1) | 50.4% | 2.4% ($1.27) | -1028.19 | 0.87 | 0.84 | 0.82 | 0.64 (119) | 1.22 (141) | 0.73 (122) | 1.00 (138) | **FAIL** |
| Control: Single 1x0.05 @250ms | 260 (20.1) | 50.4% | 2.4% ($1.27) | -1046.07 | 0.87 | 0.84 | 0.82 | 0.63 (119) | 1.22 (141) | 0.74 (122) | 0.99 (138) | **FAIL** |

## 2. True Tick-by-Tick Floating Equity Drawdown & Hard SL Slippage Blow-Through

| Strategy / Delay | Max Eq DD ($) | DD% on $200 | DD% on $500 | DD% on $1,000 | SL Hits | Avg SL Loss | Avg/Max SL Overshoot | Worst Loss (Actual) | Delay Slip Total |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Mode 1: Relick Grid (4L) @100ms | $248.03 | 50.5% | 31.3% | 19.2% | 13 | $-57.20 | +$2.20 / +$12.63 | $-67.63 | $+4.06 |
| Mode 1: Relick Grid (4L) @250ms | $235.00 | 48.8% | 29.4% | 18.1% | 14 | $-56.55 | +$1.55 / +$11.31 | $-66.31 | $-14.18 |
| Mode 2: IG Burst 5x0.01 @100ms | $2140.45 | 810.5% [BLOWN] | 379.5% [BLOWN] | 201.2% [BLOWN] | 127 | $-62.63 | +$0.49 / +$13.83 | $-310.43 | $+122.17 |
| Mode 2: IG Burst 5x0.01 @250ms | $2303.02 | 872.4% [BLOWN] | 408.3% [BLOWN] | 216.4% [BLOWN] | 129 | $-62.53 | +$0.57 / +$36.16 | $-319.20 | $+143.51 |
| Control: Single 1x0.05 @100ms | $2144.21 | 804.9% [BLOWN] | 378.6% [BLOWN] | 201.1% [BLOWN] | 129 | $-62.73 | +$0.67 / +$15.39 | $-305.30 | $+89.09 |
| Control: Single 1x0.05 @250ms | $2160.39 | 817.2% [BLOWN] | 382.8% [BLOWN] | 203.0% [BLOWN] | 129 | $-62.53 | +$0.52 / +$12.96 | $-307.06 | $+144.06 |

## 3. Mode 2 Head-to-Head: `5 x 0.01` Sequential Burst vs `1 x 0.05` Single Order

| Delay | Comparison | Net USD | Diff (Burst - Single) | Total Spread | Delay Slip Cost | Worst Loss | PF |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 100ms | Burst `5 x 0.01` | -942.36 | +85.83 | $329.00 | $+122.17 | $-310.43 | 0.88 |
| 100ms | Single `1 x 0.05` | -1028.19 | — | $330.01 | $+89.09 | $-305.30 | 0.87 |
| 250ms | Burst `5 x 0.01` | -1200.69 | -154.62 | $328.78 | $+143.51 | $-319.20 | 0.85 |
| 250ms | Single `1 x 0.05` | -1046.07 | — | $329.39 | $+144.06 | $-307.06 | 0.87 |

## 4. Diagnostics: Martingale Level Distribution, Worst SL Anatomy & News=OFF Check

- **Mode 1: Relick Grid (4L) @100ms:** Level exits `{2: 57, 1: 97, 3: 22}` | Worst Loss `$-67.63` (nominal SL `-$55.00`, overshoot `+$12.63`, exit spread `$0.500`) on `2026-02-24 13:48 UTC` at Level/Orders `2` (`0.03 lot`), intra-tick worst float `$-67.63`.
- **Mode 1: Relick Grid (4L) @250ms:** Level exits `{2: 59, 1: 95, 3: 21}` | Worst Loss `$-66.31` (nominal SL `-$55.00`, overshoot `+$11.31`, exit spread `$0.500`) on `2026-02-24 13:48 UTC` at Level/Orders `2` (`0.03 lot`), intra-tick worst float `$-66.31`.
- **Mode 2: IG Burst 5x0.01 @100ms:** Level exits `{5: 259}` | Worst Loss `$-310.43` (nominal SL `-$304.50`, overshoot `+$5.93`, exit spread `$0.160`) on `2026-01-29 15:30 UTC` at Level/Orders `5` (`0.05 lot`), intra-tick worst float `$-310.43`.
- **Mode 2: IG Burst 5x0.01 @250ms:** Level exits `{5: 259}` | Worst Loss `$-319.20` (nominal SL `-$304.50`, overshoot `+$14.70`, exit spread `$0.160`) on `2026-01-29 15:30 UTC` at Level/Orders `5` (`0.05 lot`), intra-tick worst float `$-319.20`.

### Sensitivity Check (News=OFF @100ms — matching MT5 Strategy Tester without Calendar API)

| Strategy (News=OFF @100ms) | Baskets (/mo) | WR% | Net USD | PF | PF ex-Top2 | H1 PF | H2 PF | Max Eq DD ($) | DD% ($200/$500/$1k) | Worst Loss | Verdict |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| Mode 1: Relick Grid (News=OFF) @100ms | 199 (15.4) | 91.5% | +152.66 | 1.17 | 1.13 | 1.74 | 0.90 | $281.53 | 53% / 34% / 21% | $-67.63 | **FAIL** |
| Mode 2: IG Burst 5x0.01 (News=OFF) @100ms | 311 (24.0) | 52.1% | +79.99 | 1.01 | 0.95 | 0.77 | 1.34 | $1992.33 | 335% / 213% / 139% | $-142.61 | **FAIL** |
