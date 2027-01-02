# Lever 2: USTECm (Nasdaq 100) 14-Month Real-Tick Research (2027-01-02 14:36)

- **Data:** Official Exness Real Ticks (`ustec_m5_exness.csv`, `81,126` M5 bars) | Median Spread `2.142` | P90 Spread `2.400`
- **Split:** Train `<= 2026-08-31` -> **7-Day Embargo** (`2026-09-01..2026-09-07`) -> Locked OOS `>= 2026-09-08`
- **Costs:** Exact Per-Bar Real Bid/Ask Spread + `0.5` Normal / `1.5` Harsh extra slippage | Safe Pyramiding Armor
- **4-Gate:** `PF >= 1.25`, `Max DD <= 25%`, `Tr/Yr >= 100`, `Both BUY & SELL PF >= 1.00`

## 1. TRAIN (2025-11 .. 2026-08)
| Variant | Tr | Tr/Yr | WR% | Exp(R) | **PF(Norm)** | PF(Harsh) | **Ret%** | **MaxDD%** | Calmar | BUY(n/PF) | SELL(n/PF) | Gate |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| U1: USTEC Pullback (13-20 UTC | 3.0M15 Trail) | 104 | 126 | 34.6% | -0.014R | **0.923** | 0.911 | **-6.3%** | **21.6%** | -0.35 | 53/1.15 | 51/0.77 | **FAIL** |
| U2: USTEC Pullback (13-20 UTC | 2.0M15 Trail) | 106 | 128 | 47.2% | +0.062R | **1.060** | 1.045 | **+2.7%** | **16.3%** | 0.20 | 53/1.36 | 53/0.85 | **FAIL** |
| U3: USTEC Pullback (13-20 UTC | Fix 2.0R + BE) | 106 | 128 | 50.0% | +0.074R | **1.082** | 1.070 | **+4.1%** | **16.9%** | 0.29 | 53/1.32 | 53/0.91 | **FAIL** |
| U4: USTEC Pull+Brk8(ADX>=25) (12-20 | 2.5M15) | 147 | 178 | 43.5% | +0.078R | **1.059** | 1.037 | **+3.3%** | **25.3%** | 0.16 | 75/1.32 | 72/0.86 | **FAIL** |
| U5: USTEC Wide (07-20 UTC | 2.5M15 Trail) | 194 | 235 | 47.4% | +0.165R | **1.260** | 1.255 | **+30.4%** | **30.1%** | 1.22 | 106/1.38 | 88/1.14 | **FAIL** |

## 2. LOCKED ONE-SHOT OOS (2026-09-08 .. 2026-12-31)
| Variant | Tr | Tr/Yr | WR% | Exp(R) | **PF(Norm)** | PF(Harsh) | **Ret%** | **MaxDD%** | Calmar | BUY(n/PF) | SELL(n/PF) | Gate |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| U1: USTEC Pullback (13-20 UTC | 3.0M15 Trail) | 28 | 91 | 46.4% | +0.177R | **0.993** | 0.971 | **-0.4%** | **7.2%** | -0.20 | 8/0.35 | 20/1.23 | **FAIL** |
| U2: USTEC Pullback (13-20 UTC | 2.0M15 Trail) | 28 | 91 | 42.9% | +0.116R | **0.992** | 0.970 | **-0.4%** | **6.8%** | -0.21 | 8/0.66 | 20/1.12 | **FAIL** |
| U3: USTEC Pullback (13-20 UTC | Fix 2.0R + BE) | 28 | 91 | 50.0% | -0.060R | **0.729** | 0.720 | **-4.8%** | **8.0%** | -1.93 | 8/0.05 | 20/1.01 | **FAIL** |
| U4: USTEC Pull+Brk8(ADX>=25) (12-20 | 2.5M15) | 39 | 126 | 46.2% | +0.085R | **1.118** | 1.087 | **+2.3%** | **6.6%** | 1.13 | 11/0.96 | 28/1.16 | **FAIL** |
| U5: USTEC Wide (07-20 UTC | 2.5M15 Trail) | 56 | 181 | 44.6% | +0.044R | **0.941** | 0.764 | **-2.6%** | **10.6%** | -0.80 | 17/0.97 | 39/0.93 | **FAIL** |
