# EURUSDc M15 Breakout / Trend + Uncapped Trail Report: E1 vs E2 (2026-12-30 22:36)

## 0. Setup & Locked Guardrails (Zero Parameter Tuning)

- **Dataset:** `14,150,747` official Exness `EURUSDc` Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29` = 13 full months; Delay `100ms` & `250ms`)
- **Capital & Sizing:** `10,000 USC`, `0.50%` risk/trade, Non-Martingale 1 position max, `EURUSDc` `0.01 lot = 0.10 USC/pip`
- **Microstructure Guardrails (`0.80p` normal spread <= 5% SL):** `SL Floor = 16.0 pips` (`0.80 / 16.0 = 5.0%`), `SL Cap = 35.0 pips`, `MaxSpread = 1.20 pips` & `<= 6% SL`
- **Strategies Tested:**
  - **E1 (S2c2 Port):** Asian Box `00:00–06:00 UTC` (`0.6–2.5 × H1 ATR` & `10–35p`), Breakout `07:00–15:45 UTC` aligned w/ causal `H1 EMA20/50`, max 1 trade/day, Chandelier Trail `2.5×M15 ATR14` (after `+1.0R`), EOD Flat `20:45 UTC`
  - **E2 (S4b Port):** Causal `H1 EMA20/50` + `H1 ADX14 >= 20`, M15 `EMA20-50` Pullback & Resumption Close (`07:00–19:45 UTC`), Chandelier Trail `2.5×M15 ATR14` (after `+1.0R`), Uncapped TP, MaxHold `128` bars (`32h`)
- **Strict Pass Gate (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**

## 1. Master Scorecard & Gate Verdict (`2025.12.01–2026.12.29`)

| Strategy & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | Exit Mix | **Verdict** |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |
| **E1 (S2c2 Port)** (100ms) | 185 (14.2) | 47.0% | 6.7h / 5.3h | 4.97% (10.6%) | **0.852** | 0.796 / **0.751** | 0.939 | **1.000** | **0.707** | -626.6 | **13.24%** (1419) | 29% Trail / 43% SL / 29% EOD/Time | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **E1 (S2c2 Port)** (250ms) | 185 (14.2) | 47.0% | 6.7h / 5.3h | 4.96% (10.6%) | **0.855** | 0.799 / **0.754** | 0.942 | **1.003** | **0.710** | -613.3 | **13.19%** (1414) | 29% Trail / 43% SL / 29% EOD/Time | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **E2 (S4b Port)** (100ms) | 116 (8.9) | 46.6% | 9.5h / 5.2h | 4.45% (9.6%) | **1.000** | 0.927 / **0.866** | 1.100 | **1.068** | **0.931** | -0.6 | **6.86%** (707) | 52% Trail / 47% SL / 1% EOD/Time | FAIL (H1<1.15, H2<1.15, ex2<1.10) |
| **E2 (S4b Port)** (250ms) | 116 (8.9) | 46.6% | 9.6h / 5.2h | 4.43% (9.5%) | **1.002** | 0.929 / **0.869** | 1.103 | **1.064** | **0.939** | +5.8 | **6.80%** (701) | 52% Trail / 47% SL / 1% EOD/Time | FAIL (H1<1.15, H2<1.15, ex2<1.10) |

**Overall Gate Summary:** **0/4 PASSED** — NONE met all 4 gates (`H1>=1.15`, `H2>=1.15`, `PF_ex2>=1.10`, `DD<=25%`).

## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown

| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| E1 (S2c2) (100ms) | H1 (Dec–Jun15) | 93 (14.3) | 48.4% | 8.0h / 6.0h | 4.51% | **1.000** (0.887/0.798) | 1.098 | -0.5 | 6.74% | 46/1.10 | 47/0.90 |
| E1 (S2c2) (100ms) | H2 (Jun16–Dec29) | 92 (14.2) | 45.7% | 5.3h / 4.7h | 5.61% | **0.707** (0.618/0.563) | 0.784 | -626.1 | 8.21% | 29/0.66 | 63/0.73 |
| E1 (S2c2) (250ms) | H1 (Dec–Jun15) | 93 (14.3) | 48.4% | 8.0h / 6.0h | 4.51% | **1.003** (0.890/0.801) | 1.101 | +6.3 | 6.71% | 46/1.10 | 47/0.90 |
| E1 (S2c2) (250ms) | H2 (Jun16–Dec29) | 92 (14.2) | 45.7% | 5.3h / 4.7h | 5.60% | **0.710** (0.620/0.565) | 0.787 | -619.5 | 8.18% | 29/0.66 | 63/0.73 |
| E2 (S4b) (100ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 9.4h / 4.7h | 4.21% | **1.068** (0.948/0.853) | 1.171 | +97.0 | 3.18% | 20/0.25 | 39/2.17 |
| E2 (S4b) (100ms) | H2 (Jun16–Dec29) | 57 (8.8) | 45.6% | 9.6h / 5.7h | 4.72% | **0.931** (0.783/0.672) | 1.029 | -97.6 | 5.16% | 19/0.47 | 38/1.26 |
| E2 (S4b) (250ms) | H1 (Dec–Jun15) | 59 (9.1) | 47.5% | 9.4h / 4.7h | 4.21% | **1.064** (0.945/0.850) | 1.167 | +92.2 | 3.22% | 20/0.25 | 39/2.16 |
| E2 (S4b) (250ms) | H2 (Jun16–Dec29) | 57 (8.8) | 45.6% | 9.7h / 5.7h | 4.68% | **0.939** (0.791/0.679) | 1.037 | -86.4 | 5.04% | 19/0.47 | 38/1.27 |

## 3. Real `0.01 lot` Risk vs `1,031.86 USC` & Correlation / Overlap with Live Gold S2c2 (`69` Live Trades)

| Strategy (`100ms`) | SL Min/p50/p90/Max (pips) | Risk @ `0.01 lot` (p50 / Max USC & %) | Lot @ 0.50% Risk | Same-Day w/ Gold S2c2 | Time Overlap w/ S2c2 | Max Combined SL @0.01 (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **E1 (S2c2 Port)** | 16.0 / **17.7** / 25.0 / 30.4 | **1.77** (0.17%) / 3.04 USC (0.29%) | 0.02 lot | 42d (22.7% EUR / 60.9% S2) | 27 (14.6%) | **33.3 USC (3.23%)** | 12d | **-0.056** / -0.165 |
| **E2 (S4b Port)** | 16.0 / **16.0** / 19.9 / 35.0 | **1.60** (0.16%) / 3.50 USC (0.34%) | 0.03 lot | 22d (21.8% EUR / 31.9% S2) | 15 (12.9%) | **31.5 USC (3.05%)** | 4d | **-0.012** / -0.111 |
