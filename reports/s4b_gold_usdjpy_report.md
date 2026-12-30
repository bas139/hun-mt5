# Suite 1 (Gold S4b) & Suite 2 (USDJPYc E1/E2) Real-Tick Report (2026-12-30 22:43)

## 0. Specs, Real-Tick Datasets & Locked Guardrails (Zero Parameter Tuning)

- **Suite 1 (`XAUUSDc_REAL`, read-only):** `112,050,602` official Exness Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`; note `2026-03` ends Mar 29 23:59). Pure validated **`S4b`** (`H1 EMA20/50`, `H1 ADX>=20`, M15 Pullback + Resumption `07:00–19:45 UTC`, `SL = clip(raw, 1.5..2.5×ATR14)`, OnNewBar Chandelier Trail `2.5×ATR14` after `+1.0R`, MaxHold `128` bars).
- **Suite 2 (`USDJPYc`, packed in `Common\Files\aq_ticks_usdjpyc\`):** `19,479,128` official Exness Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`; note `2026-03` ends Mar 29 23:59). Live MT5 specs (`#443101362`): `Digits=3`, `Point=0.001`, `Contract=1,000`, `TickVal=0.6162 USC @162.27` (`0.01 lot ≈ 0.062 USC/pip`, HMR `1:200` margin ≈ `5.0 USC`). Normal spread `07–20 UTC = 1.00p` constant; M15 `ATR14` median `8.89p`; H1 `ATR14` median `17.53p`; Asian Box `00–06 UTC` median `40.6p`.
- **USDJPYc Microstructure Guardrails (`1.00p` spread <= 5% SL):** `SL Floor = 20.0p` (`1.00/20.0 = 5.0%`), `SL Cap = 60.0p`, `MaxSpread = 1.50p` & `<= 6% SL`, Box `15–75p` & `0.6–2.5×H1 ATR`.
- **Strict 4-Gate Pass Criteria (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**.

## 1. Master Scorecard & 4-Gate Verdict (`2025.12.01–2026.12.29` | `10,000 USC`, Risk `0.50%`)

| Strategy & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | BUY / SELL PF | **Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| **Gold S4b (XAUUSDc)** (100ms) | 119 (9.2) | 38.7% | 8.2h / 3.7h | 0.97% (2.5%) | **1.276** | 1.093 / **0.980** | 1.314 | **1.082** | **1.484** | +740.0 | **4.93%** (493) | 0.87 / 1.77 | FAIL (H1<1.15, ex2<1.10) |
| **Gold S4b (XAUUSDc)** (250ms) | 119 (9.2) | 38.7% | 8.2h / 3.7h | 0.97% (2.5%) | **1.270** | 1.089 / **0.975** | 1.308 | **1.079** | **1.475** | +728.3 | **4.94%** (494) | 0.86 / 1.76 | FAIL (H1<1.15, ex2<1.10) |
| **USDJPYc E1 (S2c2 Port)** (100ms) | 118 (9.1) | 39.8% | 9.2h / 6.3h | 3.37% (8.5%) | **0.887** | 0.707 / **0.650** | 0.960 | **0.571** | **1.273** | -282.3 | **8.62%** (876) | 1.11 / 0.68 | FAIL (H1<1.15, ex2<1.10) |
| **USDJPYc E1 (S2c2 Port)** (250ms) | 118 (9.1) | 39.8% | 9.2h / 6.3h | 3.38% (8.5%) | **0.882** | 0.703 / **0.646** | 0.955 | **0.563** | **1.274** | -294.8 | **8.69%** (882) | 1.10 / 0.68 | FAIL (H1<1.15, ex2<1.10) |
| **USDJPYc E2 (S4b Port)** (100ms) | 130 (10.0) | 40.8% | 12.4h / 5.1h | 3.81% (9.4%) | **0.846** | 0.789 / **0.733** | 0.922 | **0.802** | **0.923** | -565.5 | **12.05%** (1271) | 1.00 / 0.55 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **USDJPYc E2 (S4b Port)** (250ms) | 130 (10.0) | 40.8% | 12.4h / 5.1h | 3.80% (9.3%) | **0.851** | 0.794 / **0.738** | 0.927 | **0.806** | **0.929** | -547.8 | **12.00%** (1265) | 1.00 / 0.55 | FAIL (H1<1.15, H2<1.15, ex2<1.10) |

**Overall Gate Summary:** **0/6 PASSED** — NONE met all 4 gates (`H1>=1.15`, `H2>=1.15`, `PF_ex2>=1.10`, `DD<=25%`).

## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown

| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) | Exit Mix |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Gold S4b (XAUUSDc) (100ms) | H1 (Dec–Jun15) | 65 (10.0) | 38.5% | 8.6h / 4.4h | 1.07% | **1.082** (0.967/0.856) | 1.114 | +113.8 | 4.93% | 39/0.89 | 26/1.40 | 54% Trail / 46% SL / 0% EOD/Time |
| Gold S4b (XAUUSDc) (100ms) | H2 (Jun16–Dec29) | 54 (8.3) | 38.9% | 7.8h / 3.3h | 0.90% | **1.484** (1.106/0.871) | 1.530 | +626.3 | 4.22% | 23/0.83 | 31/2.05 | 56% Trail / 44% SL / 0% EOD/Time |
| Gold S4b (XAUUSDc) (250ms) | H1 (Dec–Jun15) | 65 (10.0) | 38.5% | 8.6h / 4.4h | 1.07% | **1.079** (0.964/0.853) | 1.111 | +109.9 | 4.94% | 39/0.89 | 26/1.39 | 54% Trail / 46% SL / 0% EOD/Time |
| Gold S4b (XAUUSDc) (250ms) | H2 (Jun16–Dec29) | 54 (8.3) | 38.9% | 7.8h / 3.3h | 0.90% | **1.475** (1.099/0.865) | 1.520 | +618.4 | 4.25% | 23/0.82 | 31/2.04 | 56% Trail / 44% SL / 0% EOD/Time |
| USDJPYc E1 (S2c2 Port) (100ms) | H1 (Dec–Jun15) | 60 (9.2) | 35.0% | 7.6h / 5.5h | 4.14% | **0.571** (0.486/0.410) | 0.622 | -588.9 | 7.61% | 38/0.85 | 22/0.27 | 22% Trail / 42% SL / 37% EOD/Time |
| USDJPYc E1 (S2c2 Port) (100ms) | H2 (Jun16–Dec29) | 58 (8.9) | 44.8% | 10.9h / 7.7h | 2.96% | **1.273** (0.875/0.747) | 1.374 | +306.6 | 2.70% | 35/1.46 | 23/1.12 | 17% Trail / 33% SL / 50% EOD/Time |
| USDJPYc E1 (S2c2 Port) (250ms) | H1 (Dec–Jun15) | 60 (9.2) | 35.0% | 7.6h / 5.5h | 4.18% | **0.563** (0.479/0.402) | 0.614 | -601.6 | 7.68% | 38/0.85 | 22/0.26 | 22% Trail / 42% SL / 37% EOD/Time |
| USDJPYc E1 (S2c2 Port) (250ms) | H2 (Jun16–Dec29) | 58 (8.9) | 44.8% | 10.9h / 7.7h | 2.96% | **1.274** (0.876/0.747) | 1.374 | +306.8 | 2.69% | 35/1.46 | 23/1.12 | 17% Trail / 33% SL / 50% EOD/Time |
| USDJPYc E2 (S4b Port) (100ms) | H1 (Dec–Jun15) | 71 (10.9) | 36.6% | 10.8h / 5.2h | 3.15% | **0.802** (0.713/0.626) | 0.865 | -462.3 | 9.52% | 50/0.95 | 21/0.49 | 44% Trail / 56% SL / 0% EOD/Time |
| USDJPYc E2 (S4b Port) (100ms) | H2 (Jun16–Dec29) | 59 (9.1) | 45.8% | 14.4h / 4.5h | 4.80% | **0.923** (0.767/0.634) | 1.021 | -103.2 | 3.26% | 38/1.09 | 21/0.64 | 53% Trail / 46% SL / 2% EOD/Time |
| USDJPYc E2 (S4b Port) (250ms) | H1 (Dec–Jun15) | 71 (10.9) | 36.6% | 10.8h / 5.2h | 3.14% | **0.806** (0.717/0.629) | 0.869 | -452.0 | 9.46% | 50/0.96 | 21/0.49 | 44% Trail / 56% SL / 0% EOD/Time |
| USDJPYc E2 (S4b Port) (250ms) | H2 (Jun16–Dec29) | 59 (9.1) | 45.8% | 14.4h / 4.5h | 4.77% | **0.929** (0.773/0.637) | 1.027 | -95.8 | 3.26% | 38/1.09 | 21/0.64 | 53% Trail / 46% SL / 2% EOD/Time |

## 3. Real `0.01 lot` Risk vs `1,031.86 USC` & Overlap / Correlation with Live Gold S2c2 (`69` Live Trades)

| Strategy (`100ms`) | SL Min/p50/p90/Max | Risk @ `0.01 lot` (p50 / p90 / Max USC & %) | Same-Day w/ Gold S2c2 | Time Overlap (Same-Dir) | Max Combined SL @0.01 (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| **Gold S4b (XAUUSDc)** | 7.5 / **15.5** / 25.3 / 43.2 USD | **15.48** (1.50%) / 25.29 (2.45%) / 43.23 USC (4.19%) | 27d (26.7% / 39.1% S2) | 14 (11.8% / Same 11.8%) | **47.0 USC (4.55%)** | 8d | **+0.063** / +0.266 |
| **USDJPYc E1 (S2c2 Port)** | 20.0 / **34.7** / 41.2 / 60.0 pips | **2.17** (0.21%) / 2.65 (0.26%) / 3.86 USC (0.37%) | 31d (26.3% / 44.9% S2) | 23 (19.5% / Same 3.4%) | **32.9 USC (3.19%)** | 10d | **+0.019** / +0.096 |
| **USDJPYc E2 (S4b Port)** | 20.0 / **20.0** / 25.6 / 58.1 pips | **1.27** (0.12%) / 1.64 (0.16%) / 3.79 USC (0.37%) | 26d (22.6% / 37.7% S2) | 19 (14.6% / Same 5.4%) | **31.1 USC (3.02%)** | 10d | **-0.020** / +0.002 |
