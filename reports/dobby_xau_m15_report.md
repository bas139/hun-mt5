# Relick "Dobby" Strategy — 14-Month Real-Tick Audit & Ablation (2026-12-30 23:26)

- **Source Video:** ["ผมปล่อยให้ Claude เทรดแทนผม 30 วัน มันจะทำกำไรได้มั้ย?" (Relick)](https://youtu.be/gliGJxErts4)
- **Dataset:** `112,050,602` 100% Real Exness `XAUUSDc` Bid/Ask ticks (`2025-11-02` .. `2026-12-29`, `27,091` M15 bars)
- **Volatility Context:** Gold price `$3436–$5586`, M15 ATR(14) median = `$8.58`, 90th pct = `$15.95`
- **Account Baseline (matching video):** `$200.00 USD` starting equity, `0.01 -> 0.02 -> 0.04 -> 0.08` lot (4-level 2x Martingale, Standard XAUUSD 100 oz/lot), Broker Stop-Out `20%` (`$40`).
- **Train / Blind OOS Split:** Train = `2025-11..2026-05` (7 mo) | Blind OOS = `2026-06..2026-12` (7 mo)

## 1. Relick's 4-Patch Ablation Study (Exact Video Rules: RSI 30/70, Fixed $4 Step, TP $3/$1.5)

> **Verification of Relick's SL Hypothesis (15:18 in video) on 7-month Train:** Out of `81` baskets that reached `-$55` floating loss, **`58` (71.6%)** went straight to `-$80` SL while only `23` (28.4%) recovered to TP.

### Train Split (`2025-11 .. 2026-05`, 7 months)
| Variant | Baskets | WR % | SL Hits | PF | Net USD | Max DD ($ / %) | Status |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| V0: RSI(30/70) + Grid $4 + SL $80          | 1157 |  95.0% |  58 |  0.58 | -2002.18 | $2406.3 ( 452%) | BLOWN |
| V1: + Patch A (Tighter SL $55)             | 1161 |  93.0% |  81 |  0.58 | -1949.95 | $2220.7 ( 557%) | BLOWN |
| V2: + Patch B (1 SL/Day Breaker)           |  722 |  93.2% |  49 |  0.59 | -1162.50 | $1355.1 ( 359%) | BLOWN |
| V3: + Patch C (Skip Monday)                |  562 |  93.2% |  38 |  0.59 |  -927.24 | $1071.2 ( 325%) | BLOWN |
| V4: + Patch D (USD News +-60m)             |  499 |  92.6% |  37 |  0.53 | -1020.19 | $1150.1 ( 365%) | BLOWN |
| V5: + Patch E (Thai Daytime 08-18)         |  255 |  94.1% |  15 |  0.68 |  -275.35 | $ 417.1 ( 126%) | BLOWN |

## 2. Candidate Variants — Train (`2025-11..2026-05`) vs Blind OOS (`2026-06..2026-12`)

### A. Train (`2025-11 .. 2026-05`)
| Strategy Candidate | Baskets | WR % | SL Hits | PF | Net USD | Max DD ($ / %) | Status |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| Dobby-Video-V4 (RSI30/70, Step$4, SL$55)   |  499 |  92.6% |  37 |  0.53 | -1020.19 | $1150.1 ( 365%) | BLOWN |
| Dobby-WideStep (RSI25/75, Step$6, SL$80)   |  246 |  93.9% |  15 |  0.62 |  -459.08 | $ 700.3 ( 235%) | BLOWN |
| Dobby-ATR-0.6 (RSI25/75, SL$80, ADX<35)    |   51 |  94.1% |   3 |  0.68 |   -77.36 | $ 201.1 (  97%) | BLOWN |
| Dobby-CrossBack (RSI25/75, Step$5, SL$65)  |   95 |  90.5% |   9 |  0.46 |  -322.81 | $ 422.0 ( 146%) | BLOWN |
| Dobby-CrossBack-ATR (RSI28/72, 0.5xATR, SL$65) |  166 |  92.8% |  12 |  0.63 |  -293.81 | $ 471.9 ( 165%) | BLOWN |
| Dobby-Soft1.5x (RSI25/75, Step$5, SL$55, L4) |  232 |  90.9% |  21 |  0.51 |  -604.01 | $ 687.9 ( 298%) | BLOWN |
| Dobby-CrossBack-Soft (RSI25/75, 1.5x, ADX<35) |   14 |  92.9% |   1 |  0.83 |    -9.39 | $  83.0 (  40%) | SURV |
| Dobby-Extreme (RSI20/80, Step$5, SL$65)    |   99 |  90.9% |   9 |  0.51 |  -288.34 | $ 439.2 ( 188%) | BLOWN |
| Control-NoMartingale (RSI30/70, L1, TP$4/SL$4) |  805 |  44.6% | 446 |  0.80 |  -371.97 | $ 400.5 ( 182%) | BLOWN |
| Control-NoMartingale (H1-Trend+RSI35/65, L1) |  435 |  50.3% | 216 |  0.98 |   -40.55 | $ 261.3 (  76%) | SURV |
| Dobby-H1Trend-V1 (RSI35/65, Step$8, SL$120) |  338 |  95.6% |  15 |  0.90 |  -180.30 | $ 728.3 ( 119%) | BLOWN |
| Dobby-H1Trend-Soft (RSI35/65, 1.5x, Step$8, SL$70) |  292 |  92.5% |  22 |  0.87 |  -204.97 | $ 703.6 ( 127%) | BLOWN |
| Dobby-H1Trend-3L (RSI35/65, 2x L3, Step$8, SL$65) |  295 |  90.8% |  27 |  0.77 |  -417.97 | $ 681.1 ( 175%) | BLOWN |
| Dobby-AsianRange (00-07UTC, RSI30/70, Step$6, SL$70) |  152 |  88.8% |  17 |  0.38 |  -753.50 | $ 861.9 ( 289%) | BLOWN |
| Dobby-Asian-H1Trend (00-11UTC, RSI35/65, L3, SL$65) |  159 |  89.3% |  17 |  0.63 |  -410.61 | $ 480.2 ( 188%) | BLOWN |
| Dobby-H1Trend-ATR (RSI35/65, 1.0xATR, L3, SL$75) |  292 |  92.8% |  21 |  1.02 |   +35.16 | $ 375.7 ( 103%) | BLOWN |

### B. Blind OOS (`2026-06 .. 2026-12`)
| Strategy Candidate | Baskets | WR % | SL Hits | PF | Net USD | Max DD ($ / %) | Status |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | :---: |
| Dobby-Video-V4 (RSI30/70, Step$4, SL$55)   |  591 |  94.9% |  30 |  0.83 |  -291.25 | $ 563.5 ( 128%) | BLOWN |
| Dobby-WideStep (RSI25/75, Step$6, SL$80)   |  264 |  95.5% |  12 |  0.85 |  -143.29 | $ 402.2 (  96%) | BLOWN |
| Dobby-ATR-0.6 (RSI25/75, SL$80, ADX<35)    |   48 |  91.7% |   4 |  0.47 |  -169.79 | $ 227.1 (  91%) | BLOWN |
| Dobby-CrossBack (RSI25/75, Step$5, SL$65)  |  133 |  92.5% |  10 |  0.60 |  -262.35 | $ 407.0 ( 138%) | BLOWN |
| Dobby-CrossBack-ATR (RSI28/72, 0.5xATR, SL$65) |  193 |  94.3% |  11 |  0.80 |  -143.24 | $ 307.0 ( 115%) | BLOWN |
| Dobby-Soft1.5x (RSI25/75, Step$5, SL$55, L4) |  255 |  92.9% |  18 |  0.68 |  -322.00 | $ 388.9 ( 146%) | BLOWN |
| Dobby-CrossBack-Soft (RSI25/75, 1.5x, ADX<35) |   19 |  89.5% |   2 |  0.54 |   -50.80 | $ 115.8 (  46%) | SURV |
| Dobby-Extreme (RSI20/80, Step$5, SL$65)    |   91 |  96.7% |   3 |  1.42 |   +81.63 | $ 101.4 (  32%) | SURV |
| Control-NoMartingale (RSI30/70, L1, TP$4/SL$4) |  928 |  43.1% | 528 |  0.76 |  -513.64 | $ 521.1 ( 261%) | BLOWN |
| Control-NoMartingale (H1-Trend+RSI35/65, L1) |  356 |  47.5% | 187 |  0.90 |  -144.83 | $ 248.0 (  94%) | BLOWN |
| Dobby-H1Trend-V1 (RSI35/65, Step$8, SL$120) |  275 |  95.6% |  12 |  0.89 |  -164.42 | $ 469.8 ( 192%) | BLOWN |
| Dobby-H1Trend-Soft (RSI35/65, 1.5x, Step$8, SL$70) |  245 |  91.8% |  20 |  0.78 |  -303.87 | $ 395.4 ( 198%) | BLOWN |
| Dobby-H1Trend-3L (RSI35/65, 2x L3, Step$8, SL$65) |  267 |  93.6% |  17 |  1.10 |  +112.64 | $ 182.2 (  68%) | SURV |
| Dobby-AsianRange (00-07UTC, RSI30/70, Step$6, SL$70) |  203 |  92.6% |  15 |  0.58 |  -454.10 | $ 546.7 ( 236%) | BLOWN |
| Dobby-Asian-H1Trend (00-11UTC, RSI35/65, L3, SL$65) |  156 |  93.6% |  10 |  1.08 |   +51.95 | $ 227.1 (  57%) | SURV |
| Dobby-H1Trend-ATR (RSI35/65, 1.0xATR, L3, SL$75) |  268 |  92.9% |  19 |  0.84 |  -230.00 | $ 302.7 ( 149%) | BLOWN |

## 3. Rolling 30-Day "$200 Challenge" Audit (Full 14 Months: `2025-11 .. 2026-12`)

Simulates starting the exact `$200` 30-day challenge on **every calendar day** over the 14-month dataset (so we see luck vs true statistical expectancy):

| Strategy | 30d Windows | % Profitable | % Blow-Up (<=20%) | Median 30d PnL | 10th Pct | 90th Pct | Best 30d | Worst 30d |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Dobby-Video-V4 (RSI30/70, Step$4, SL$55)   |  391 |  20.7% |  40.9% |  -105.02 |  -160.00 |   +91.72 |  +204.54 |  -160.00 |
| Dobby-WideStep (RSI25/75, Step$6, SL$80)   |  391 |  44.2% |  24.3% |   -30.05 |  -160.00 |   +91.63 |  +166.37 |  -160.00 |
| Dobby-ATR-0.6 (RSI25/75, SL$80, ADX<35)    |  358 |  67.6% |   3.4% |   +10.27 |   -67.15 |   +38.34 |   +50.89 |  -160.00 |
| Dobby-CrossBack (RSI25/75, Step$5, SL$65)  |  391 |  44.5% |  19.9% |   -14.02 |  -160.00 |   +52.60 |   +75.25 |  -160.00 |
| Dobby-CrossBack-ATR (RSI28/72, 0.5xATR, SL$65) |  391 |  43.2% |  24.8% |   -22.74 |  -160.00 |   +81.16 |   +94.10 |  -160.00 |
| Dobby-Soft1.5x (RSI25/75, Step$5, SL$55, L4) |  391 |  25.6% |  22.3% |   -46.14 |  -160.00 |   +37.00 |  +100.33 |  -160.00 |
| Dobby-CrossBack-Soft (RSI25/75, 1.5x, ADX<35) |  290 |  84.5% |   0.0% |    +8.08 |   -44.91 |   +14.40 |   +24.56 |   -96.27 |
| Dobby-Extreme (RSI20/80, Step$5, SL$65)    |  387 |  59.2% |   5.9% |   +13.30 |   -82.80 |   +48.15 |   +80.61 |  -160.00 |
| Dobby-H1Trend-V1 (RSI35/65, Step$8, SL$120) |  391 |  37.6% |  47.1% |   -90.99 |  -160.00 |  +184.42 |  +295.54 |  -160.00 |
| Dobby-H1Trend-Soft (RSI35/65, 1.5x, Step$8, SL$70) |  391 |  35.3% |  33.2% |   -48.85 |  -160.00 |  +130.68 |  +235.55 |  -160.00 |
| Dobby-H1Trend-3L (RSI35/65, 2x L3, Step$8, SL$65) |  391 |  49.1% |  22.5% |    -2.56 |  -160.00 |  +140.50 |  +229.75 |  -160.00 |
| Dobby-AsianRange (00-07UTC, RSI30/70, Step$6, SL$70) |  385 |  13.8% |  27.0% |   -80.44 |  -160.00 |    +6.89 |   +90.10 |  -160.00 |
| Dobby-Asian-H1Trend (00-11UTC, RSI35/65, L3, SL$65) |  391 |  35.0% |   6.9% |   -34.62 |  -118.00 |   +80.88 |  +141.32 |  -160.00 |
| Dobby-H1Trend-ATR (RSI35/65, 1.0xATR, L3, SL$75) |  391 |  48.6% |  24.0% |    -7.77 |  -160.00 |  +132.98 |  +349.10 |  -160.00 |
