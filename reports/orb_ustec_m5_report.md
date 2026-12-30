# USTECc M5 ORB Baseline — Real-Tick Report (2026-12-30 23:07)

## 0. Live MT5 Specs (`#443101362`), Real-Tick Dataset & Locked Baseline

- **Live MT5 Symbol (`Exness-MT5Real44`, Standard Cent USC):** `USTECc` (`Cent\Indices\USTECc`, US Tech 100 Index, `trade_mode=4` FULL)
  - `Digits=2`, `Point=0.01`, `ContractSize=0.01`, `TickSize=0.01`, `TickValue=0.01 USC` -> **`1.00 USC / index pt / 1.00 lot`**, **`0.05 USC / index pt / 0.05 MinLot`**
  - `MinLot=0.05`, `LotStep=0.01`, `MaxLot=500.0`, `StopsLevel=0`, `SwapLong=-641.0 pts`, `SwapShort=0.0` (3-day rollover Fri; zero overnight swap due to Force Flat `15:45 ET`)
  - Margin @ `25,000` (`1:500` leverage): `2.50 USC` per `0.05 MinLot` (`50.0 USC` per `1.00 lot`)
  - Observed MT5 Active Hours (UTC): Sun `23:00–23:55`, Mon–Thu `00:00–21:55` & `23:00–23:55`, Fri `00:00–21:50` (daily maintenance break `22:00–23:00 UTC`)
- **Real-Tick Dataset (`Common\Files\aq_ticks_ustec\`):** `245,711,148` official Exness **`USTECm`** Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`, 14 months; note `2026-03` ends Mar 29 23:59 UTC as in Exness archive).
  - *Feed Parity Note:* Exness archive has `USTECc` from `2026-09` onward only (`2025-11..2026-08` = HTTP 404). Verified tick-for-tick on `2026-12` (`23.45M` ticks) that **`USTECm` and `USTECc` share the exact identical Standard bid/ask/spread feed** (`p50=0.90`, `mean=0.97`, `p90=1.12` index pts to `0.01` pt; whereas `USTEC` Pro is tighter at `0.63` pt and was NOT used).
  - Measured 13-Month Real-Tick Spread (`09:30–10:30 ET`, US Open): `min=0.90`, **`p50=1.12`**, `mean=1.39`, `p90=2.40`, `p99=3.60`, `max=4.50` index pts.
  - Market Scale (`2025.12–2026.12`): `OR(09:30–10:00 ET)` width median **`180.2` pts** (`p25=137.7`, `p75=241.2`, `p90=320.8`), `H1_ATR(14)` @ 10:00 ET median **`86.3` pts**, `M15_ATR(14)` @ 10:00 ET median **`56.4` pts**.
- **Live Gold S2c2 Reference (`XAUUSDc_REAL`, read-only `112,050,602` ticks):** `69` trades passing real-equity SL cap (`<= 32.25 USD` @ `1,031.86 USC`).
- **Strict 4-Gate Pass Criteria (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**.

## 1. Master Scorecard & 4-Gate Verdict (`2025.12.01–2026.12.29` | `10,000 USC`, Risk `0.50%`, Magic `202661`)

| Strategy & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | BUY / SELL PF | **Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| **O1 (Fixed RR 2.0:1)** (100ms) | 139 (10.7) | 43.9% | 3.84h / 4.67h | 1.58% (3.6%) | **0.811** | 0.772 / **0.733** | 0.837 | **0.963** | **0.703** | -490.4 | **9.31%** (952) | 0.72 / 0.91 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **O1 (Fixed RR 2.0:1)** (250ms) | 139 (10.7) | 42.4% | 3.84h / 4.67h | 1.53% (3.6%) | **0.805** | 0.766 / **0.728** | 0.832 | **0.959** | **0.698** | -503.9 | **9.41%** (961) | 0.71 / 0.91 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **O2 (Trail 2.5x M15 ATR, +1R)** (100ms) | 139 (10.7) | 45.3% | 3.80h / 4.67h | 1.76% (3.9%) | **0.781** | 0.738 / **0.698** | 0.808 | **0.954** | **0.662** | -545.8 | **8.29%** (841) | 0.71 / 0.86 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **O2 (Trail 2.5x M15 ATR, +1R)** (250ms) | 139 (10.7) | 43.9% | 3.80h / 4.67h | 1.71% (3.9%) | **0.776** | 0.733 / **0.693** | 0.803 | **0.948** | **0.657** | -558.0 | **8.37%** (849) | 0.70 / 0.86 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |

**Overall Gate Summary:** **0/4 PASSED** — NONE met all 4 gates.

## 2. Detailed Half 1 (`2025.12.01–2026.06.15`) vs Half 2 (`2026.06.16–2026.12.29`)

| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) | Exit Mix |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| O1 (Fixed RR 2.0:1) (100ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 3.83h / 4.75h | 1.95% | **0.963** (0.869/0.776) | 1.003 | -39.0 | 2.99% (306) | 34/1.18 | 25/0.70 | 5% TP / 29% SL / 66% EOD |
| O1 (Fixed RR 2.0:1) (100ms) | H2 (Jun16–Dec29) | 80 (12.3) | 41.2% | 3.85h / 4.59h | 1.28% | **0.703** (0.638/0.577) | 0.721 | -451.4 | 8.00% (809) | 41/0.40 | 39/1.06 | 5% TP / 29% SL / 66% EOD |
| O1 (Fixed RR 2.0:1) (250ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 3.83h / 4.75h | 1.96% | **0.959** (0.864/0.771) | 0.998 | -44.1 | 3.01% (307) | 34/1.17 | 25/0.71 | 5% TP / 29% SL / 66% EOD |
| O1 (Fixed RR 2.0:1) (250ms) | H2 (Jun16–Dec29) | 80 (12.3) | 38.8% | 3.85h / 4.59h | 1.20% | **0.698** (0.634/0.572) | 0.716 | -459.8 | 8.07% (817) | 41/0.40 | 39/1.06 | 5% TP / 29% SL / 66% EOD |
| O2 (Trail 2.5x M15 ATR, +1R) (100ms) | H1 (Dec–Jun15) | 59 (9.1) | 49.2% | 3.76h / 4.75h | 2.14% | **0.954** (0.856/0.763) | 0.995 | -46.9 | 2.48% (251) | 34/1.16 | 25/0.73 | 5% Trail / 27% SL / 68% EOD |
| O2 (Trail 2.5x M15 ATR, +1R) (100ms) | H2 (Jun16–Dec29) | 80 (12.3) | 42.5% | 3.83h / 4.42h | 1.44% | **0.662** (0.589/0.525) | 0.680 | -498.9 | 7.68% (778) | 41/0.41 | 39/0.95 | 8% Trail / 28% SL / 65% EOD |
| O2 (Trail 2.5x M15 ATR, +1R) (250ms) | H1 (Dec–Jun15) | 59 (9.1) | 49.2% | 3.76h / 4.75h | 2.15% | **0.948** (0.850/0.758) | 0.989 | -52.6 | 2.50% (253) | 34/1.14 | 25/0.74 | 5% Trail / 27% SL / 68% EOD |
| O2 (Trail 2.5x M15 ATR, +1R) (250ms) | H2 (Jun16–Dec29) | 80 (12.3) | 40.0% | 3.83h / 4.42h | 1.36% | **0.657** (0.585/0.520) | 0.675 | -505.3 | 7.72% (782) | 41/0.40 | 39/0.95 | 8% Trail / 28% SL / 65% EOD |

## 3. Real `0.05 MinLot` Risk vs `1,031.86 USC` (~10.31 USD) & Overlap/Correlation with Live Gold S2c2 (`69` Trades)

| Strategy (`100ms`) | SL Min/p50/p90/Max (pts) | Risk @ `0.05 lot` (p50 / p90 / Max USC & %) | Trades >2.5% / >3.125% Eq | Same-Day w/ S2c2 | Time Overlap (Same-Dir) | Max Combined SL @MinLot (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **O1 (Fixed RR 2.0:1)** | 53.0 / **183.0** / 332.9 / 603.8 | **9.15** (0.89%) / 16.65 (1.61%) / 30.19 (2.93%) | 3 / 0 | 39d (28.1% / 56.5% S2) | 17 (12.2% / Same 7.2%) | **61.8 USC (5.99%)** | 9d | **+0.140** / +0.280 |
| **O2 (Trail 2.5x M15 ATR, +1R)** | 53.0 / **183.0** / 332.9 / 603.8 | **9.15** (0.89%) / 16.65 (1.61%) / 30.19 (2.93%) | 3 / 0 | 39d (28.1% / 56.5% S2) | 17 (12.2% / Same 7.2%) | **61.8 USC (5.99%)** | 9d | **+0.176** / +0.333 |

## 4. Diagnostics: US DST Split, Filter Counters & Execution Quality (`100ms` vs `250ms`)

| Strategy & Delay | EST (n / PF / Net) | EDT (n / PF / Net) | Avg Slip (pts) | OR6 Days | Narrow / Wide Skip | Spread Reject | Delay InvalidStops | Overshoot Reject |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| O1 (Fixed RR 2.0:1) (100ms) | 33 / 1.17 / +86 | 106 / 0.72 / -577 | +0.075 | 276 | 0 / 164 | 0 | 0 | 0 |
| O1 (Fixed RR 2.0:1) (250ms) | 33 / 1.17 / +85 | 106 / 0.72 / -589 | +0.245 | 276 | 0 / 164 | 0 | 0 | 0 |
| O2 (Trail 2.5x M15 ATR, +1R) (100ms) | 33 / 0.99 / -4 | 106 / 0.73 / -542 | +0.075 | 276 | 0 / 164 | 0 | 0 | 0 |
| O2 (Trail 2.5x M15 ATR, +1R) (250ms) | 33 / 0.99 / -5 | 106 / 0.72 / -553 | +0.245 | 276 | 0 / 164 | 0 | 0 | 0 |

## 5. Sanity Checks & Structural Root-Cause Analysis

- **O2 Immediate Trail Sanity Check (`trail_start_r = 0.0R`, 100ms, no tuning):** `n=139`, `WR=42.4%`, `PF=0.846` (`ex2=0.751`, `0-Sp=0.877`), `H1=1.056`, `H2=0.703`, `Max Eq DD=6.96%`, `Net=-344.8 USC` (Exit mix: `36% Trail / 12% SL / 53% EOD`) -> **still FAIL (3/4 gates missed)**.
- **Not a Spread Problem:** Unlike EURUSDc M5 (where spread killed positive gross edge), USTECc spread (`p50=1.12 pts`, `mean=1.39 pts` during US Open) consumes only **`1.5–1.8%` of AvgWin** (`3.6–3.9%` of GrossWin). The strategy loses **before spread** (`PF 0-Sp = 0.803–0.837`).
- **Structural Mismatch #1 (OR Width vs Intraday Follow-Through):** The 30-min US cash open (`09:30–10:00 ET`) already expands to a median **`180.2 pts`** (`SL p50 = 183.0 pts`), leaving little intraday room before `15:45 ET`: only **`5%`** of `O1` trades reach `2.0R` TP (`~366 pts`), **`5–8%`** of `O2` trades trigger `+1.0R` trail, while **`65–68%`** drift to EOD and **`27–29%`** whip back across the full range to hit `-1.0R` SL.
- **Structural Mismatch #2 (`OR_W` vs `H1_ATR(14)` Filter):** Overnight/Asian/European hours keep `H1_ATR(14)` at `86.3 pts` median while `OR_W` median is `180.2 pts` (`~2.09× H1_ATR`), causing `164/276` days (`59%`) to be skipped as `> 2.0× H1_ATR` (notably biasing trades toward quieter/choppier open days).
- **Structural Mismatch #3 (H2 Collapse & Long-Side Breakdown):** `BUY` collapsed in H2 (`PF 0.40–0.41` across 41 trades), dragging H2 PF to `0.657–0.703`.
- **Positive Infrastructure Finding:** `USTECc` on `#443101362` has excellent Cent account microstructure (`0.05 MinLot = 0.05 USC/pt`, margin `2.50 USC`, real spread `< 2%` of AvgWin, `0` overshoot rejects vs `1,031.86 USC` at p50 risk `0.89%`, low daily R correlation `+0.140..+0.176` with Gold S2c2) — the **instrument** is very viable on Standard Cent, only this naive 30-min M5 ORB baseline lacks gross edge.


