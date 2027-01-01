# AuraQuant SMC-AI Calibrated LightGBM + TreeSHAP Report (2027-01-01 20:51)

- **Pipeline:** Zero-Lookahead M5/M15/H1/D1 SMC (BOS/OB/Retest/Confirm/Live FVG) -> Chronological 60% Train / 48-bar Embargo / 20% Isotonic Calibration / 48-bar Embargo / 20% True OOS
- **Execution Rules Tested on OOS:** Real Exness Per-Bar Bid/Ask Spread + Extra Slippage, Hard SL + Hard TP (`R:R 1.80 >= 1.50`), `Spread/ATR <= 0.15`, `BE +1.0R`, `ATR Trail +1.2R (1.2x M15 ATR)`

| Asset | Train Bars | Cal Bars | OOS Bars | Brier BUY (Raw->Cal) | Brier SELL (Raw->Cal) | OOS Trades | WR % | Expectancy | **OOS PF** | Total R | Max DD (R) |
| --- | ---: | ---: | ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| XAUUSD | 16,161 | 5,339 | 5,339 | 0.2036 -> **0.2019** | 0.2349 -> **0.2336** | 12 | 75.0% | +0.3108R | **2.243** | +3.73R | 2.00R |
| BTCUSD | 24,313 | 8,057 | 8,057 | 0.2015 -> **0.1942** | 0.2256 -> **0.2258** | 4 | 100.0% | +1.1519R | **99.990** | +4.61R | 0.00R |
