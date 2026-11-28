# Troubleshooting

## Weekly or monthly levels are missing

- Confirm `ShowWeeklyLevels` and/or `ShowMonthlyLevels` is enabled.
- Confirm `ShowCurrentPeriod` and/or `ShowHistorical` is enabled for the display you expect.
- Check that the broker's W1 and MN1 history is available. Open the relevant chart/timeframe or allow MT5 to download history, then refresh the indicator.
- Check the chart's price scale and the selected colours; a level may be outside the visible range or difficult to distinguish.
- Confirm the updated `.mqh` is in `MQL5/Include/MT5AlgoLab/Indicators/` and the `.mq5` file was recompiled.

## Inputs do not show the expected defaults

MT5 chart instances and Strategy Tester runs can retain previously saved input values. Reset the Inputs/parameters to defaults when you need to test the defaults declared in the source, then rerun the test.

## Indicator does not appear in Navigator

- Confirm the `.mq5` file is in `MQL5/Indicators/`.
- Compile it in MetaEditor with F7.
- Check the Errors tab for compilation failures.
- Refresh Navigator or restart MT5.

## Include file cannot be found

Check the exact include path and file name:

```text
MQL5/Include/MT5AlgoLab/Indicators/MAL_SmartPDHPDL.mqh
```

The spelling and folder structure must match the `#include` statement.

## No breakout alert appears

- Confirm the relevant `EnableDailyAlerts`, `EnableWeeklyAlerts` or `EnableMonthlyAlerts` input is enabled.
- Remember that the alert is close-confirmed. A wick or intrabar move alone is not sufficient.
- A crossing must occur between two completed chart candles; attaching the indicator does not replay historical crossings.
- Check the Experts/Journal log if `LogAllBreakouts` is enabled.
- Check that the two compared candles are within the same source D1/W1/MN1 period. Comparisons spanning a source-period boundary are intentionally skipped.
- In Strategy Tester, inspect visual chart output and logs rather than expecting a normal desktop Alert pop-up.

## Duplicate or overlapping objects

Each instance builds its object prefix from `ObjectPrefix`, the chart ID and `InstanceID`. Use a distinct `InstanceID` if you need to distinguish multiple copies on the same chart. Avoid manually reusing the same object prefix and instance configuration for unrelated custom objects.

## Breakout message flashing and lifetime

The intended current behaviour is candle-synchronised:

- Flash visibility changes only when a new chart candle is detected.
- It does not toggle on every tick and does not use a one-second timer for the flash.
- The message remains for three completed chart candles, then is removed.
- Flash speed depends on the chart timeframe. On M1 it can change once per minute; on M15 it can change once per 15-minute candle.

If the message changes on every tick, confirm that the compiled `.ex5` was rebuilt from the latest `.mq5` and that the old indicator instance was removed and reattached. Also check that the latest `OnCalculate()` path calls the message toggle only inside the new-candle condition, and that no `OnTimer()` callback is still toggling it.
