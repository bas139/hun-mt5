# AuraQuant SMC-AI Calibrated LightGBM + TreeSHAP Report (2027-01-02 17:13)

- **Pipeline:** Zero-Lookahead M5/M15/H1/D1 SMC (BOS/OB/Retest/Confirm/Live FVG) -> Chronological 60% Train / 48-bar Embargo / 20% Isotonic Calibration / 48-bar Embargo / 20% True OOS
- **Execution Rules Tested on OOS:** Real Exness Per-Bar Bid/Ask Spread + Extra Slippage, Hard SL + Hard TP (`R:R 1.80 >= 1.50`), `Spread/ATR <= 0.15`, `BE +1.0R`, `ATR Trail +1.2R (1.2x M15 ATR)`

| Asset | Train Bars | Cal Bars | OOS Bars | Brier BUY (Raw->Cal) | Brier SELL (Raw->Cal) | OOS Trades | WR % | Expectancy | **OOS PF** | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSD | 28,036 | 9,297 | 9,298 | 0.2048 -> **0.1998** | 0.2270 -> **0.2228** | 118 | 48.3% | -0.0522R | **0.899** | -6.16R | 13.60R |
| BTCUSD | 41,706 | 13,854 | 13,855 | 0.2003 -> **0.2007** | 0.2091 -> **0.2085** | 28 | 42.9% | -0.0805R | **0.850** | -2.25R | 7.34R |
