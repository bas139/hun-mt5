# Multi-Asset Zero-Lookahead Walk-Forward Screening (2027-01-02 16:56)

- **Data:** Exness MT5 `50,000` M5 bars per asset | **Conservative `1.8x` Spread Multiplier** + Extra Slippage (guards against MT5 min-spread optimism)
- **Split:** Chronological 65% Train -> **7-Day Purged Embargo** -> ~33% Locked One-Shot OOS
- **Sizing:** `Rapid+` (`0.35/0.65/1.00%`, `Step 0.25 ATR`, `OpenRisk <= 4.0%`, No Averaging Down)
- **Strict 4-Gate (BOTH Train & OOS):** `PF(Harsh) >= 1.25`, `Max DD <= 22%`, `Tr/Yr >= 100`, `Both BUY & SELL PF >= 1.00` (on Train)

| Asset & Mode | Train Tr/Yr | Train PF (Harsh) | Train Ret% / DD% | Train B/S PF | **OOS Tr/Yr** | **OOS PF (Harsh)** | **OOS Ret% / DD%** | OOS B/S PF | **Verdict** |
| --- | ---: | ---: | --- | --- | ---: | ---: | --- | --- | --- |
| US30m Pull (13-20) | 147 | 0.62 (0.62) | -11.9% / 16.2% | 0.44/1.03 | **122** | **2.23 (2.19)** | **+12.7% / 3.1%** | 0.41/2.99 | **FAIL** |
| US30m Pull+Brk8 (12-20) | 198 | 0.67 (0.65) | -13.1% / 17.6% | 0.53/0.98 | **187** | **1.67 (1.64)** | **+12.0% / 6.7%** | 0.16/2.92 | **FAIL** |
| USOILm Pull (07-19) | 280 | 1.02 (0.93) | +0.5% / 14.0% | 0.80/1.31 | **252** | **1.15 (1.03)** | **+2.9% / 5.3%** | 1.55/0.91 | **FAIL** |
| USOILm Pull+Brk8 (07-19) | 349 | 1.16 (1.00) | +10.1% / 10.1% | 1.23/1.06 | **331** | **1.09 (1.05)** | **+2.1% / 7.7%** | 1.59/0.84 | **FAIL** |
| UKOILm Pull (07-19) | 111 | 0.48 (0.52) | -13.7% / 15.7% | 0.30/0.58 | **238** | **0.50 (0.40)** | **-10.9% / 12.3%** | 0.21/0.89 | **FAIL** |
| UKOILm Pull+Brk8 (07-19) | 135 | 0.26 (0.30) | -26.4% / 26.4% | 0.25/0.26 | **293** | **0.47 (0.41)** | **-14.6% / 15.3%** | 0.33/0.62 | **FAIL** |
| XAGUSDm Pull (07-17) | 24 | 0.79 (0.72) | -0.9% / 2.0% | 99.99/0.63 | **48** | **0.48 (0.36)** | **-1.6% / 2.2%** | 0.00/0.48 | **FAIL** |
| XAGUSDm Pull+Brk8 (07-17) | 36 | 0.68 (0.62) | -2.5% / 3.9% | 99.99/0.58 | **52** | **0.37 (0.28)** | **-2.6% / 3.2%** | 0.00/0.37 | **FAIL** |
| GBPUSDm Pull (07-17) | 11 | 0.07 (0.67) | -2.9% / 2.9% | 0.00/0.07 | **5** | **0.00 (0.00)** | **-0.3% / 0.3%** | 0.00/0.00 | **FAIL** |
| EURUSDm Pull (07-17) | 16 | 1.96 (1.64) | +2.9% / 2.3% | 0.00/1.96 | **14** | **25.11 (12.19)** | **+1.7% / 0.1%** | 0.00/25.11 | **FAIL** |

**Passing Candidates for Official Exness Real-Tick Audit:** `NONE`
