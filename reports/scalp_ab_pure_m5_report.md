# Pure-Rule M5 Scalp A/B Report — XAUUSDc_REAL (2026-12-30 22:13)

- **Dataset:** Exact Exness Real Ticks (`XAUUSDc_REAL`, `112,050,602` ticks incl. `2025-11` warmup; test window `2025.12.01 – 2026.12.29`, 13 months = `278` Mon–Fri trading days; note `2026-03` ends `2026-03-29 23:59`, missing Mar 30–31)
- **Capital & Sizing:** `10,000 USC`, `0.50%` risk/trade, `MaxLot = 10.00` (unconstrained parity test) + `0.01 lot` projection vs `1,031.86 USC` live Cent account
- **Pure Rules (Zero Extra Filters):**
  - **Mode A (Pure Micro-Breakout, Magic `202651`):** `07:00–16:00 UTC` (flat `16:55`), Donchian `12` M5 bars (60m) close breakout, `SL = clamp(1.5×ATR14, 5–15 USD)`, `TP = 1.75×SL`, Time-Stop `45 min` (`9` bars)
  - **Mode B (Pure Mean-Reversion, Magic `202652`):** `01:00–20:00 UTC` (flat `20:45`), `BB(20, 2.0)` outer close, hard `SL = clamp(1.5×ATR14, 5–15 USD)`, fixed TP at `BB_Mid` (`>= 5.0 USD`) + live Midline bar-close exit, Time-Stop `45 min` (`9` bars)
  - **Shared Guardrails:** `Spread <= 0.50 USD` AND `Spread <= 10% SL`, `MaxPositions = 1`, `Cooldown = 1` bar, Zero Martingale/Grid/ML

## 1. Full 13-Month A/B Scorecard (`2025.12.01 – 2026.12.29`)

| Strategy & Delay | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | Sp % GrossWin | **PF** | **PF ex-Top1** | **PF ex-Top2** | PF (0-Sp) | Net (USC) | **Max Eq DD** | BUY (n/PF) | SELL (n/PF) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Mode A: Pure Micro-Breakout (100ms) | 2094 | 7.53 | 39.9% | 27.1m / 26.0m | 2.80% | 7.03% | **0.818** | 0.815 | 0.813 | 0.871 | -5530.1 | **56.72%** (5799) | 1015/0.78 | 1079/0.85 |
| Mode A: Pure Micro-Breakout (250ms) | 2094 | 7.53 | 39.8% | 27.1m / 26.0m | 2.79% | 7.02% | **0.818** | 0.815 | 0.812 | 0.871 | -5527.7 | **56.67%** (5791) | 1015/0.78 | 1079/0.85 |
| Mode B: Pure Mean-Reversion (100ms) | 3397 | 12.22 | 44.3% | 28.0m / 22.8m | 3.09% | 6.96% | **0.922** | 0.914 | 0.908 | 0.986 | -4940.1 | **60.36%** (7293) | 1814/0.92 | 1583/0.93 |
| Mode B: Pure Mean-Reversion (250ms) | 3397 | 12.22 | 44.3% | 28.0m / 22.8m | 3.08% | 6.95% | **0.928** | 0.921 | 0.915 | 0.993 | -4642.9 | **58.33%** (7040) | 1814/0.92 | 1583/0.94 |

> Note: Mode B has 5 trades (`0.15%`) held across US holiday early closes (`Jan 19, Jun 19, Jul 3, Sep 7, Dec 24`), raising NY PM mean hold time while median hold remains `22.8m` (`p95 = 45.0m`). Mode A had `0` trades > `45.0m`.

## 2. Overfit Check: Half 1 (`2025.12.01–2026.06.15`) vs Half 2 (`2026.06.16–2026.12.29`)

| Strategy & Delay | Half | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | **PF** | PF ex-Top1 | PF ex-Top2 | Net (USC) | Max Eq DD |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Mode A: Pure Micro-Breakout (100ms) | Half 1 (Dec–Jun15) | 1039 | 7.53 | 37.6% | 25.8m / 23.9m | 2.48% | **0.767** | 0.763 | 0.758 | -4466.4 | 46.38% (4741) |
| Mode A: Pure Micro-Breakout (100ms) | Half 2 (Jun16–Dec29) | 1055 | 7.54 | 42.1% | 28.4m / 29.9m | 3.22% | **0.905** | 0.901 | 0.897 | -1063.7 | 13.16% (1348) |
| Mode A: Pure Micro-Breakout (250ms) | Half 1 (Dec–Jun15) | 1039 | 7.53 | 37.7% | 25.8m / 23.9m | 2.49% | **0.766** | 0.761 | 0.757 | -4502.8 | 46.72% (4774) |
| Mode A: Pure Micro-Breakout (250ms) | Half 2 (Jun16–Dec29) | 1055 | 7.54 | 41.8% | 28.4m / 29.9m | 3.19% | **0.908** | 0.904 | 0.900 | -1025.0 | 12.80% (1311) |
| Mode B: Pure Mean-Reversion (100ms) | Half 1 (Dec–Jun15) | 1745 | 12.64 | 45.3% | 24.1m / 21.6m | 2.85% | **0.975** | 0.962 | 0.953 | -978.9 | 26.05% (3148) |
| Mode B: Pure Mean-Reversion (100ms) | Half 2 (Jun16–Dec29) | 1652 | 11.80 | 43.2% | 32.1m / 23.9m | 3.58% | **0.835** | 0.831 | 0.828 | -3961.2 | 43.31% (4408) |
| Mode B: Pure Mean-Reversion (250ms) | Half 1 (Dec–Jun15) | 1745 | 12.64 | 45.2% | 24.1m / 21.6m | 2.84% | **0.979** | 0.967 | 0.957 | -812.4 | 24.65% (2976) |
| Mode B: Pure Mean-Reversion (250ms) | Half 2 (Jun16–Dec29) | 1652 | 11.80 | 43.3% | 32.1m / 23.9m | 3.55% | **0.847** | 0.843 | 0.840 | -3830.6 | 42.61% (4337) |

## 3. Mode B Sub-Session Breakdown (`100ms` & `250ms` — Apples-to-Apples vs Mode A `07–16 UTC`)

| Mode B Run | Sub-Session (UTC) | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | **PF** | PF ex-Top1 | PF ex-Top2 | PF (0-Sp) | Net (USC) | Max Eq DD |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Mode B (100ms) | Asia (01:00–06:59) | 1109 | 3.99 | 43.6% | 25.2m / 24.5m | 3.29% | **0.864** | 0.846 | 0.834 | 0.926 | -2918.1 | 34.74% |
| Mode B (100ms) | London/NY (07:00–15:59) | 1678 | 6.04 | 44.9% | 23.5m / 20.4m | 2.85% | **0.972** | 0.956 | 0.948 | 1.034 | -900.6 | 21.07% |
| Mode B (100ms) | NY PM (16:00–19:59) | 610 | 2.19 | 44.1% | 45.6m / 28.1m | 3.43% | **0.894** | 0.879 | 0.868 | 0.962 | -1121.4 | 21.45% |
| Mode B (250ms) | Asia (01:00–06:59) | 1109 | 3.99 | 43.7% | 25.2m / 24.5m | 3.30% | **0.867** | 0.849 | 0.837 | 0.930 | -2904.4 | 34.90% |
| Mode B (250ms) | London/NY (07:00–15:59) | 1678 | 6.04 | 44.8% | 23.5m / 20.4m | 2.84% | **0.977** | 0.961 | 0.954 | 1.040 | -740.2 | 20.41% |
| Mode B (250ms) | NY PM (16:00–19:59) | 610 | 2.19 | 43.9% | 45.6m / 28.1m | 3.41% | **0.907** | 0.892 | 0.881 | 0.976 | -998.3 | 21.11% |

## 4. Real `0.01 lot` SL vs `1,031.86 USC` Capital & S2c2 Overlap (`S2c2 Live-Filtered = 69 trades` / Raw `91 trades`)

| Strategy & Delay | SL Min / p50 / p90 / Max (USD = USC @0.01) | Risk % of 1,031.86 USC (p50 / p90 / Max) | Overlap Live S2c2 (Same-Dir) | Max Combined SL Live @0.01 (% of 1,031) | Overlap Raw S2c2 | Avg Slip (USD) | Rejected (Sp/TP/Delay) |
| --- | --- | --- | ---: | ---: | ---: | ---: | --- |
| Mode A: Pure Micro-Breakout (100ms) | 5.00 / **7.86** / 15.00 / 15.00 | **0.76%** / 1.45% / 1.45% | 202 (9.6% / Same 7.2%) | **46.7 USC (4.52%)** | 11.2% | +0.0112 | 0 / 0 / 0 |
| Mode A: Pure Micro-Breakout (250ms) | 5.00 / **7.86** / 15.00 / 15.00 | **0.76%** / 1.45% / 1.45% | 202 (9.6% / Same 7.2%) | **46.7 USC (4.52%)** | 11.2% | +0.0264 | 0 / 0 / 0 |
| Mode B: Pure Mean-Reversion (100ms) | 5.00 / **7.81** / 14.74 / 15.00 | **0.76%** / 1.43% / 1.45% | 209 (6.2% / Same 1.4%) | **46.7 USC (4.52%)** | 8.2% | -0.0078 | 7 / 459 / 0 |
| Mode B: Pure Mean-Reversion (250ms) | 5.00 / **7.81** / 14.74 / 15.00 | **0.76%** / 1.43% / 1.45% | 209 (6.2% / Same 1.4%) | **46.7 USC (4.52%)** | 8.2% | -0.0301 | 7 / 459 / 0 |

## 5. Exit Reason Breakdown (`100ms` Runs)

| Strategy | Exit Reason | Count | % of Trades | Net PnL (USC) | Avg PnL (USC) |
| --- | --- | ---: | ---: | ---: | ---: |
| Mode A: Pure Micro-Breakout | `SL` | 1008 | 48.1% | -28113.2 | -27.89 |
| Mode A: Pure Micro-Breakout | `TIME_STOP` | 702 | 33.5% | +4560.4 | +6.50 |
| Mode A: Pure Micro-Breakout | `TP` | 384 | 18.3% | +18022.7 | +46.93 |
| Mode B: Pure Mean-Reversion | `MIDLINE_CLOSE` | 275 | 8.1% | +13707.2 | +49.84 |
| Mode B: Pure Mean-Reversion | `SESSION_FLAT` | 3 | 0.1% | -11.4 | -3.81 |
| Mode B: Pure Mean-Reversion | `SL` | 1543 | 45.4% | -59328.5 | -38.45 |
| Mode B: Pure Mean-Reversion | `TIME_STOP` | 911 | 26.8% | +8823.9 | +9.69 |
| Mode B: Pure Mean-Reversion | `TP` | 665 | 19.6% | +31868.7 | +47.92 |
