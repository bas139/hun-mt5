# AuraQuant SMC-AI Calibrated LightGBM + TreeSHAP Report (2027-01-02 23:10)

- **Pipeline:** Zero-Lookahead M5/M15/H1/D1 SMC (BOS/OB/Retest/Confirm/Live FVG) -> Chronological 60% Train / 48-bar Embargo / 20% Isotonic Calibration / 48-bar Embargo / 20% True OOS
- **Execution Rules Tested on OOS:** Real Exness Per-Bar Bid/Ask Spread + Extra Slippage, Hard SL + Hard TP (`R:R 1.80 >= 1.50`), `Spread/ATR <= 0.15`, `BE +1.0R`, `ATR Trail +1.2R (1.2x M15 ATR)`

| Asset | Train Bars | Cal Bars | OOS Bars | Brier BUY (Raw->Cal) | Brier SELL (Raw->Cal) | OOS Trades | WR % | Expectancy | **OOS PF** | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSD | 28,036 | 9,297 | 9,298 | 0.2062 -> **0.2000** | 0.2275 -> **0.2223** | 29 | 55.2% | -0.0317R | **0.929** | -0.92R | 4.85R |
| BTCUSD | 41,706 | 13,854 | 13,855 | 0.1999 -> **0.1992** | 0.2085 -> **0.2079** | 3 | 100.0% | +1.3952R | **99.990** | +4.19R | 0.00R |
