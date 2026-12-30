# USTECc M5 ORB A/B Evaluation: Baseline vs +H1 Trend Filter (2026-12-30 23:15)

## 0. Live MT5 Specs (`#443101362`), Real-Tick Dataset & Zero-Lookahead A/B Rules

- **Live MT5 Symbol (`Exness-MT5Real44`, Standard Cent USC):** `USTECc` (`Cent\Indices\USTECc`, US Tech 100 Index, `trade_mode=4` FULL)
  - `Digits=2`, `Point=0.01`, `ContractSize=0.01`, `TickSize=0.01`, `TickValue=0.01 USC` -> **`1.00 USC / index pt / 1.00 lot`**, **`0.05 USC / index pt / 0.05 MinLot`**
  - `MinLot=0.05`, `LotStep=0.01`, `MaxLot=500.0`, `StopsLevel=0`, `SwapLong=-641.0 pts`, `SwapShort=0.0` (3-day rollover Fri; zero overnight swap due to Force Flat `15:45 ET`)
  - Margin @ `25,000` (`1:500` leverage): `2.50 USC` per `0.05 MinLot` (`50.0 USC` per `1.00 lot`)
  - Observed MT5 Active Hours (UTC): Sun `23:00–23:55`, Mon–Thu `00:00–21:55` & `23:00–23:55`, Fri `00:00–21:50` (daily maintenance break `22:00–23:00 UTC`)
- **Real-Tick Dataset (`Common\Files\aq_ticks_ustec\`):** `245,711,148` official Exness **`USTECm`** Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`, 14 months).
  - *Feed Parity Note:* Exness archive has `USTECc` from `2026-09` onward only (`2025-11..2026-08` = HTTP 404). Verified tick-for-tick on `2026-12` (`23.45M` ticks) that **`USTECm` and `USTECc` share the exact identical Standard bid/ask/spread feed** (`p50=0.90`, `mean=0.97`, `p90=1.12` index pts to `0.01` pt; whereas `USTEC` Pro is tighter at `0.63` pt and was NOT used).
  - Measured 13-Month Real-Tick Spread (`09:30–10:30 ET`, US Open): `min=0.90`, **`p50=1.12`**, `mean=1.39`, `p90=2.40`, `p99=3.60`, `max=4.50` index pts.
  - Market Scale (`2025.12–2026.12`): `OR(09:30–10:00 ET)` width median **`180.2` pts** (`p25=137.7`, `p75=241.2`, `p90=320.8`), `H1_ATR(14)` @ 10:00 ET median **`86.3` pts**, `M15_ATR(14)` @ 10:00 ET median **`56.4` pts**.
- **Strict Multi-Timeframe Zero-Lookahead Alignment (Asserted in Code):**
  - Every H1 (`t_h1 + 3600 <= t_m5_bar1 + 300`) and M15 (`t_m15 + 900 <= t_m5_bar1 + 300`) value uses strictly closed `shift 1` bars only (never running `shift 0`).
  - **A/B Comparison:** `Baseline` (no trend filter) vs **`+Trend`** (adds single closed-H1 condition: `BUY` requires `close_H1 > EMA50[1]` & `Slope_3 > 0`; `SELL` requires `close_H1 < EMA50[1]` & `Slope_3 < 0`, where `Slope_3 = (EMA50[1] - EMA50[4]) / H1_ATR14[1]`).
- **Live Gold S2c2 Reference (`XAUUSDc_REAL`, read-only `112,050,602` ticks):** `69` trades passing real-equity SL cap (`<= 32.25 USD` @ `1,031.86 USC`).
- **Strict 4-Gate Pass Criteria (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**.

## 1. Master A/B Scorecard & 4-Gate Verdict (`2025.12.01–2026.12.29` | `10,000 USC`, Risk `0.50%`, Magic `202661`)

| Variant, Exit & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | BUY / SELL PF | **Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| **Baseline — O1 (RR 2.0:1)** (100ms) | 139 (10.7) | 43.9% | 3.84h / 4.67h | 1.58% (3.6%) | **0.811** | 0.772 / **0.733** | 0.837 | **0.963** | **0.703** | -490.4 | **9.31%** (952) | 0.72 / 0.91 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **Baseline — O1 (RR 2.0:1)** (250ms) | 139 (10.7) | 42.4% | 3.84h / 4.67h | 1.53% (3.6%) | **0.805** | 0.766 / **0.728** | 0.832 | **0.959** | **0.698** | -503.9 | **9.41%** (961) | 0.71 / 0.91 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **Baseline — O2 (Trail 2.5x M15 ATR)** (100ms) | 139 (10.7) | 45.3% | 3.80h / 4.67h | 1.76% (3.9%) | **0.781** | 0.738 / **0.698** | 0.808 | **0.954** | **0.662** | -545.8 | **8.29%** (841) | 0.71 / 0.86 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **Baseline — O2 (Trail 2.5x M15 ATR)** (250ms) | 139 (10.7) | 43.9% | 3.80h / 4.67h | 1.71% (3.9%) | **0.776** | 0.733 / **0.693** | 0.803 | **0.948** | **0.657** | -558.0 | **8.37%** (849) | 0.70 / 0.86 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **+Trend — O1 (RR 2.0:1)** (100ms) | 95 (7.3) | 49.5% | 3.94h / 4.58h | 1.62% (3.3%) | **0.949** | 0.887 / **0.827** | 0.980 | **1.000** | **0.900** | -80.5 | **5.86%** (595) | 0.83 / 1.11 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **+Trend — O1 (RR 2.0:1)** (250ms) | 95 (7.3) | 48.4% | 3.94h / 4.58h | 1.60% (3.3%) | **0.941** | 0.879 / **0.819** | 0.972 | **0.993** | **0.891** | -93.8 | **5.95%** (604) | 0.81 / 1.11 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **+Trend — O2 (Trail 2.5x M15 ATR)** (100ms) | 95 (7.3) | 50.5% | 3.84h / 4.42h | 1.78% (3.5%) | **0.912** | 0.850 / **0.796** | 0.943 | **0.995** | **0.836** | -135.9 | **5.25%** (529) | 0.77 / 1.08 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **+Trend — O2 (Trail 2.5x M15 ATR)** (250ms) | 95 (7.3) | 49.5% | 3.84h / 4.42h | 1.75% (3.5%) | **0.905** | 0.844 / **0.789** | 0.936 | **0.988** | **0.831** | -146.3 | **5.33%** (537) | 0.76 / 1.08 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |

**Overall Gate Summary:** **0/8 PASSED** — NONE met all 4 gates.

## 2. Detailed Half 1 (`2025.12.01–2026.06.15`) vs Half 2 (`2026.06.16–2026.12.29`)

| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) | Exit Mix |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Baseline — O1 (RR 2.0:1) (100ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 3.83h / 4.75h | 1.95% | **0.963** (0.869/0.776) | 1.003 | -39.0 | 2.99% (306) | 34/1.18 | 25/0.70 | 5% TP / 29% SL / 66% EOD |
| Baseline — O1 (RR 2.0:1) (100ms) | H2 (Jun16–Dec29) | 80 (12.3) | 41.2% | 3.85h / 4.59h | 1.28% | **0.703** (0.638/0.577) | 0.721 | -451.4 | 8.00% (809) | 41/0.40 | 39/1.06 | 5% TP / 29% SL / 66% EOD |
| Baseline — O1 (RR 2.0:1) (250ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 3.83h / 4.75h | 1.96% | **0.959** (0.864/0.771) | 0.998 | -44.1 | 3.01% (307) | 34/1.17 | 25/0.71 | 5% TP / 29% SL / 66% EOD |
| Baseline — O1 (RR 2.0:1) (250ms) | H2 (Jun16–Dec29) | 80 (12.3) | 38.8% | 3.85h / 4.59h | 1.20% | **0.698** (0.634/0.572) | 0.716 | -459.8 | 8.07% (817) | 41/0.40 | 39/1.06 | 5% TP / 29% SL / 66% EOD |
| Baseline — O2 (Trail 2.5x M15 ATR) (100ms) | H1 (Dec–Jun15) | 59 (9.1) | 49.2% | 3.76h / 4.75h | 2.14% | **0.954** (0.856/0.763) | 0.995 | -46.9 | 2.48% (251) | 34/1.16 | 25/0.73 | 5% Trail / 27% SL / 68% EOD |
| Baseline — O2 (Trail 2.5x M15 ATR) (100ms) | H2 (Jun16–Dec29) | 80 (12.3) | 42.5% | 3.83h / 4.42h | 1.44% | **0.662** (0.589/0.525) | 0.680 | -498.9 | 7.68% (778) | 41/0.41 | 39/0.95 | 8% Trail / 28% SL / 65% EOD |
| Baseline — O2 (Trail 2.5x M15 ATR) (250ms) | H1 (Dec–Jun15) | 59 (9.1) | 49.2% | 3.76h / 4.75h | 2.15% | **0.948** (0.850/0.758) | 0.989 | -52.6 | 2.50% (253) | 34/1.14 | 25/0.74 | 5% Trail / 27% SL / 68% EOD |
| Baseline — O2 (Trail 2.5x M15 ATR) (250ms) | H2 (Jun16–Dec29) | 80 (12.3) | 40.0% | 3.83h / 4.42h | 1.36% | **0.657** (0.585/0.520) | 0.675 | -505.3 | 7.72% (782) | 41/0.40 | 39/0.95 | 8% Trail / 28% SL / 65% EOD |
| +Trend — O1 (RR 2.0:1) (100ms) | H1 (Dec–Jun15) | 40 (6.2) | 52.5% | 3.66h / 4.67h | 1.88% | **1.000** (0.874/0.767) | 1.037 | +0.1 | 1.94% (197) | 24/1.18 | 16/0.76 | 2% TP / 30% SL / 68% EOD |
| +Trend — O1 (RR 2.0:1) (100ms) | H2 (Jun16–Dec29) | 55 (8.5) | 47.3% | 4.13h / 4.58h | 1.39% | **0.900** (0.783/0.668) | 0.926 | -80.6 | 4.56% (457) | 28/0.49 | 27/1.46 | 4% TP / 18% SL / 78% EOD |
| +Trend — O1 (RR 2.0:1) (250ms) | H1 (Dec–Jun15) | 40 (6.2) | 52.5% | 3.66h / 4.67h | 1.90% | **0.993** (0.866/0.759) | 1.029 | -5.4 | 1.96% (199) | 24/1.17 | 16/0.76 | 2% TP / 30% SL / 68% EOD |
| +Trend — O1 (RR 2.0:1) (250ms) | H2 (Jun16–Dec29) | 55 (8.5) | 45.5% | 4.13h / 4.58h | 1.35% | **0.891** (0.774/0.659) | 0.916 | -88.3 | 4.63% (464) | 28/0.48 | 27/1.45 | 4% TP / 18% SL / 78% EOD |
| +Trend — O2 (Trail 2.5x M15 ATR) (100ms) | H1 (Dec–Jun15) | 40 (6.2) | 55.0% | 3.53h / 4.17h | 2.11% | **0.995** (0.881/0.782) | 1.034 | -3.4 | 1.92% (193) | 24/1.17 | 16/0.80 | 10% Trail / 28% SL / 62% EOD |
| +Trend — O2 (Trail 2.5x M15 ATR) (100ms) | H2 (Jun16–Dec29) | 55 (8.5) | 47.3% | 4.07h / 4.50h | 1.50% | **0.836** (0.719/0.632) | 0.861 | -132.5 | 4.54% (455) | 28/0.45 | 27/1.37 | 7% Trail / 18% SL / 75% EOD |
| +Trend — O2 (Trail 2.5x M15 ATR) (250ms) | H1 (Dec–Jun15) | 40 (6.2) | 55.0% | 3.53h / 4.17h | 2.13% | **0.988** (0.873/0.774) | 1.026 | -9.1 | 1.92% (193) | 24/1.15 | 16/0.80 | 10% Trail / 28% SL / 62% EOD |
| +Trend — O2 (Trail 2.5x M15 ATR) (250ms) | H2 (Jun16–Dec29) | 55 (8.5) | 45.5% | 4.07h / 4.50h | 1.45% | **0.831** (0.714/0.626) | 0.855 | -137.2 | 4.60% (460) | 28/0.44 | 27/1.36 | 7% Trail / 18% SL / 75% EOD |

## 3. Real `0.05 MinLot` Risk vs `1,031.86 USC` (~10.31 USD) & Overlap/Correlation with Live Gold S2c2 (`69` Trades)

| Strategy (`100ms`) | SL Min/p50/p90/Max (pts) | Risk @ `0.05 lot` (p50 / p90 / Max USC & %) | Trades >2.5% / >3.125% Eq | Same-Day w/ S2c2 | Time Overlap (Same-Dir) | Max Combined SL @MinLot (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Baseline — O1 (RR 2.0:1)** | 53.0 / **183.0** / 332.9 / 603.8 | **9.15** (0.89%) / 16.65 (1.61%) / 30.19 (2.93%) | 3 / 0 | 39d (28.1% / 56.5% S2) | 17 (12.2% / Same 7.2%) | **61.8 USC (5.99%)** | 9d | **+0.140** / +0.280 |
| **Baseline — O2 (Trail 2.5x M15 ATR)** | 53.0 / **183.0** / 332.9 / 603.8 | **9.15** (0.89%) / 16.65 (1.61%) / 30.19 (2.93%) | 3 / 0 | 39d (28.1% / 56.5% S2) | 17 (12.2% / Same 7.2%) | **61.8 USC (5.99%)** | 9d | **+0.176** / +0.333 |
| **+Trend — O1 (RR 2.0:1)** | 70.7 / **183.4** / 371.8 / 849.5 | **9.17** (0.89%) / 18.59 (1.80%) / 42.48 (4.12%) | 3 / 1 | 29d (30.5% / 42.0% S2) | 14 (14.7% / Same 11.6%) | **61.8 USC (5.99%)** | 6d | **+0.161** / +0.357 |
| **+Trend — O2 (Trail 2.5x M15 ATR)** | 70.7 / **183.4** / 371.8 / 849.5 | **9.17** (0.89%) / 18.59 (1.80%) / 42.48 (4.12%) | 3 / 1 | 29d (30.5% / 42.0% S2) | 14 (14.7% / Same 11.6%) | **61.8 USC (5.99%)** | 6d | **+0.171** / +0.351 |

## 4. Breakout Bar `BodyRatio` & Causal Market Structure Analysis (`100ms`, Closed Swings `L=2, R=2`)

### 4.1 Breakout Bar `BodyRatio = |Close - Open| / (High - Low)` (Mean / Median)

| Variant & Exit (`100ms`) | All Trades (Mean / Med) | Winners (Mean / Med) | Losers (Mean / Med) | `BodyRatio >= 0.60` (n / WR / PF / Net) | `BodyRatio < 0.60` (n / WR / PF / Net) |
| --- | ---: | ---: | ---: | ---: | ---: |
| **Baseline — O1 (RR 2.0:1)** | 0.635 / 0.674 | 0.677 / 0.726 | 0.602 / 0.607 | 89 / 54% / 1.30 / +389 | 50 / 26% / 0.31 / -879 |
| **Baseline — O2 (Trail 2.5x M15 ATR)** | 0.635 / 0.674 | 0.678 / 0.726 | 0.599 / 0.607 | 89 / 55% / 1.27 / +339 | 50 / 28% / 0.28 / -885 |
| **+Trend — O1 (RR 2.0:1)** | 0.613 / 0.674 | 0.656 / 0.725 | 0.571 / 0.586 | 57 / 60% / 1.56 / +411 | 38 / 34% / 0.43 / -491 |
| **+Trend — O2 (Trail 2.5x M15 ATR)** | 0.613 / 0.674 | 0.662 / 0.726 | 0.563 / 0.585 | 57 / 61% / 1.60 / +410 | 38 / 34% / 0.36 / -546 |

### 4.2 Closed-Swing Market Structure Breakdown (`n / WR / PF / Net USC`)

*Strictly causal pivot confirmation (`L=2, R=2`): pivot at `p` is used ONLY after bar `p+2` has closed before `bar0` open. Format per cell: `n / WR% / PF / Net USC`.*

| Variant & Exit (`100ms`) | TF | `HH/HL` (Uptrend) | `LH/LL` (Downtrend) | `Sideways` (Mixed) | **With-Struct** | **Counter-Struct** | **Sideways** |
| --- | :---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **Baseline — O1 (RR 2.0:1)** | H1 (L2/R2) | 40 / 32% / 0.47 / -558 | 45 / 56% / 1.49 / +268 | 54 / 43% / 0.80 / -201 | 44 / 43% / 0.62 / -355 | 41 / 46% / 1.10 / +65 | 54 / 43% / 0.80 / -201 |
| **Baseline — O1 (RR 2.0:1)** | M15 (L2/R2) | 38 / 53% / 1.10 / +66 | 44 / 30% / 0.36 / -654 | 57 / 49% / 1.11 / +97 | 40 / 32% / 0.44 / -514 | 42 / 48% / 0.91 / -73 | 57 / 49% / 1.11 / +97 |
| **Baseline — O2 (Trail 2.5x M15 ATR)** | H1 (L2/R2) | 40 / 38% / 0.48 / -491 | 45 / 56% / 1.32 / +176 | 54 / 43% / 0.77 / -231 | 44 / 48% / 0.70 / -254 | 41 / 46% / 0.91 / -61 | 54 / 43% / 0.77 / -231 |
| **Baseline — O2 (Trail 2.5x M15 ATR)** | M15 (L2/R2) | 38 / 53% / 1.07 / +51 | 44 / 32% / 0.32 / -662 | 57 / 51% / 1.08 / +65 | 40 / 32% / 0.38 / -573 | 42 / 50% / 0.95 / -38 | 57 / 51% / 1.08 / +65 |
| **+Trend — O1 (RR 2.0:1)** | H1 (L2/R2) | 26 / 42% / 0.45 / -339 | 27 / 52% / 1.19 / +73 | 42 / 52% / 1.32 / +186 | 40 / 45% / 0.64 / -306 | 13 / 54% / 1.24 / +39 | 42 / 52% / 1.32 / +186 |
| **+Trend — O1 (RR 2.0:1)** | M15 (L2/R2) | 27 / 67% / 1.86 / +302 | 26 / 31% / 0.37 / -391 | 42 / 50% / 1.01 / +9 | 32 / 41% / 0.65 / -233 | 21 / 62% / 1.48 / +144 | 42 / 50% / 1.01 / +9 |
| **+Trend — O2 (Trail 2.5x M15 ATR)** | H1 (L2/R2) | 26 / 46% / 0.51 / -276 | 27 / 52% / 0.95 / -18 | 42 / 52% / 1.27 / +158 | 40 / 48% / 0.67 / -258 | 13 / 54% / 0.79 / -36 | 42 / 52% / 1.27 / +158 |
| **+Trend — O2 (Trail 2.5x M15 ATR)** | M15 (L2/R2) | 27 / 67% / 1.82 / +287 | 26 / 31% / 0.36 / -396 | 42 / 52% / 0.95 / -28 | 32 / 41% / 0.65 / -236 | 21 / 62% / 1.42 / +127 | 42 / 52% / 0.95 / -28 |

## 5. Diagnostics: US DST Split, Filter Counters & Execution Quality (`100ms` vs `250ms`)

| Variant, Exit & Delay | EST (n / PF / Net) | EDT (n / PF / Net) | Avg Slip (pts) | OR6 Days | Narrow / Wide Skip | Trend Reject | Spread / Delay / Overshoot Reject |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| Baseline — O1 (RR 2.0:1) (100ms) | 33 / 1.17 / +86 | 106 / 0.72 / -577 | +0.075 | 276 | 0 / 164 | 0 | 0 / 0 / 0 |
| Baseline — O1 (RR 2.0:1) (250ms) | 33 / 1.17 / +85 | 106 / 0.72 / -589 | +0.245 | 276 | 0 / 164 | 0 | 0 / 0 / 0 |
| Baseline — O2 (Trail 2.5x M15 ATR) (100ms) | 33 / 0.99 / -4 | 106 / 0.73 / -542 | +0.075 | 276 | 0 / 164 | 0 | 0 / 0 / 0 |
| Baseline — O2 (Trail 2.5x M15 ATR) (250ms) | 33 / 0.99 / -5 | 106 / 0.72 / -553 | +0.245 | 276 | 0 / 164 | 0 | 0 / 0 / 0 |
| +Trend — O1 (RR 2.0:1) (100ms) | 22 / 1.44 / +118 | 73 / 0.85 / -199 | +0.005 | 276 | 0 / 164 | 611 | 0 / 0 / 0 |
| +Trend — O1 (RR 2.0:1) (250ms) | 22 / 1.43 / +118 | 73 / 0.84 / -212 | +0.369 | 276 | 0 / 164 | 611 | 0 / 0 / 0 |
| +Trend — O2 (Trail 2.5x M15 ATR) (100ms) | 22 / 1.33 / +88 | 73 / 0.82 / -224 | +0.005 | 276 | 0 / 164 | 611 | 0 / 0 / 0 |
| +Trend — O2 (Trail 2.5x M15 ATR) (250ms) | 22 / 1.32 / +88 | 73 / 0.82 / -234 | +0.369 | 276 | 0 / 164 | 611 | 0 / 0 / 0 |

## 6. Key A/B & Structural Takeaways

1. **A/B Impact of H1 Trend Filter (`close_H1` vs `EMA50[1]` & `Slope_3` on strictly closed H1 `shift 1`):**
   - Clearly improved every single metric over Baseline (`O1 100ms`: `n=139 -> 95`, `WR 43.9% -> 49.5%`, `PF 0.811 -> 0.949`, `DD 9.31% -> 5.86%`, `Net -490.4 -> -80.5 USC`; `O2 100ms`: `PF 0.781 -> 0.912`, `DD 8.29% -> 5.25%`).
   - Still **FAIL (0/8 passed)**: `H1 PF = 1.000`, `H2 PF = 0.900`, `PF ex2 = 0.827`, and `PF (0-Sp) = 0.980` remain below break-even and well short of the 4 gates (`>= 1.15 / >= 1.15 / >= 1.10 / <= 25%`).
2. **Where Losses Cluster — Breakout Candle Quality (`BodyRatio`):**
   - Strongest separation in the entire dataset: Losers have substantially smaller breakout candle bodies (`0.563–0.602` mean) than Winners (`0.656–0.678` mean).
   - Weak/wicky breakout bars (`BodyRatio < 0.60`) destroyed performance across all variants (`Baseline O1`: `50` trades, `WR 26%`, `PF 0.31`, `-879 USC`; `+Trend O1`: `38` trades, `WR 34%`, `PF 0.43`, `-491 USC`), whereas strong-body breakouts (`BodyRatio >= 0.60`) posted positive PF (`1.27–1.30` Baseline, `1.56–1.60` `+Trend`, diagnostic only — not yet validated for H1/H2 stability).
3. **Where Losses Cluster — Market Structure (`HH/HL` vs `LH/LL` vs `Sideways`, Closed Swings `L=2, R=2`):**
   - **Not concentrated in H1 Sideways after `+Trend`:** On closed H1 swings under `+Trend`, `Sideways` actually outperformed (`42` trades, `PF 1.32`, `+186 USC` on `O1`; `PF 1.27`, `+158 USC` on `O2`) and `LH/LL` was slightly positive (`PF 1.19` on `O1`).
   - **Losses concentrated in extended With-Structure breakouts (bull-trap / late-chase):**
     - On **H1 swings**, **`HH/HL` (already-trending up)** was the single worst bucket in both Baseline (`40` trades, `PF 0.47`, `-558 USC`) and `+Trend` (`26` trades, `PF 0.45`, `-339 USC`), dragging `With-Struct` down to `PF 0.62–0.67`.
     - On **M15 swings**, **`LH/LL` (already extended down)** was the single worst bucket (`44` trades, `PF 0.36`, `-654 USC` Baseline; `26` trades, `PF 0.37`, `-391 USC` `+Trend`), dragging M15 `With-Struct` down to `PF 0.44–0.65`.
   - **Takeaway:** Chasing late/wicky breakouts (`BodyRatio < 0.60`) on top of an already-extended H1 `HH/HL` or M15 `LH/LL` leg accounts for the bulk of USTECc M5 ORB losses, rather than Sideways chop alone.


