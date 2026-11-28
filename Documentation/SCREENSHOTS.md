# Release Screenshot Checklist

Capture genuine screenshots from the compiled indicator in MetaTrader 5. Do not create illustrative screenshots that could be mistaken for actual terminal output.

Recommended images:

1. **Daily levels:** chart showing PDH and PDL with labels and prices.
2. **Weekly levels:** chart showing PWH and PWL clearly distinguished from daily levels.
3. **Monthly levels:** chart showing PMH and PML.
4. **All periods together:** a chart with all six level types enabled and a readable colour scheme.
5. **Inputs – Daily/Weekly/Monthly:** screenshots of the three input groups.
6. **Inputs – Notifications/Display:** screenshot showing logging, chart-message and display settings.
7. **Breakout message:** visual Strategy Tester or live chart showing the compact `MT5AlgoLab: <LEVEL> Breakout at <PRICE>` message.
8. **Message lifetime/flashing:** capture or record the message's candle-synchronised flashing and removal after three completed candles.
9. **Experts log:** log entry for a detected breakout, with account identifiers and other private information hidden.

Suggested filenames:

```text
Screenshots/daily-levels.png
Screenshots/weekly-levels.png
Screenshots/monthly-levels.png
Screenshots/all-levels.png
Screenshots/inputs-periods.png
Screenshots/inputs-notifications.png
Screenshots/breakout-message.png
Screenshots/breakout-message-lifetime.png
Screenshots/breakout-log.png
```

Before publishing, verify that the screenshot's indicator version matches the source files in the release package.
