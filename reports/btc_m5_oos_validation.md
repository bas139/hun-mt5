# BTCUSDm M5 Locked One-Shot OOS Validation (2027-01-01 19:57)

- **Locked Strategy:** `C4f: H4(20/50/100)+H1(20/50,ADX>=20) Active-Session M5 Pullback + 1.2H1 SL + 2.0H1 Trail`
- **OOS Window (post 7-day embargo):** `2026-09-08` .. `2026-12-31` (`33,118` M5 bars = `3.8` mo)
- **Execution:** Official Exness `BTCUSDm` Real Per-Bar Bid/Ask Spread + `$10` Normal / `$25` Harsh extra slippage

| Cost Regime | Trades | Tr/Yr | WR % | Expectancy | **PF** | Total R | Max DD (R) | BUY (n/PF) | SELL (n/PF) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Normal (Real Spread + $10) | 41 | 130 | 41.5% | +0.4274R | **1.830** | +17.52R | 6.26R | 7/4.65 | 34/1.53 |
| Harsh (Real Spread + $25) | 42 | 133 | 40.5% | +0.4200R | **1.808** | +17.64R | 6.27R | 7/4.62 | 35/1.52 |

- **OOS Bootstrap MC (3,000 runs @ 1.0% Risk/Trade):** Prob(Profit) = **90.3%**, Median Return = `+17.29%`, 5th Pct = `-3.40%`, Median MaxDD = `6.15%`, 95th Pct MaxDD = **11.87%**
