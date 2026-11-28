# Breakout Alerts and Notifications

## Confirmation rule

The indicator checks breakout conditions when a new chart candle opens, using the two most recently completed chart candles:

- Previous completed close: chart series index `[2]`.
- Most recently completed close: chart series index `[1]`.

For a level price `L`:

- **Bullish close breakout:** previous close is at or below `L`, and the latest completed close is above `L`.
- **Bearish close breakout:** previous close is at or above `L`, and the latest completed close is below `L`.
- Otherwise, no breakout is reported.

A wick crossing the level without the candle closing through it does not qualify.

## Period-specific controls

`EnableDailyAlerts`, `EnableWeeklyAlerts` and `EnableMonthlyAlerts` independently enable checks against the daily, weekly and monthly level sets.

The drawing inputs are separate: hiding a level set does not, in this source version, automatically disable its alert check. Use the relevant `Enable...Alerts` input to control alert evaluation.

## Boundary protection

The indicator skips a comparison if the two completed chart candles belong to different source periods (for example, they straddle a new week for a weekly check). This avoids treating a changed reference level as a price crossing.

## Notifications

When a breakout is detected, the source can:

1. Write a detailed record to the Experts log when `LogAllBreakouts=true`.
2. Display a compact chart message when `ShowBreakoutOnChart=true`.
3. Call MT5 `Alert()` with the symbol, level code, direction and level price.

The chart message uses the level code and the price held by that level, for example `MT5AlgoLab: PDH Breakout at 1.08500`. The message is coloured green for bullish and red for bearish. It remains on the chart for three completed chart candles and is then removed. Flash visibility is toggled once when a new chart candle is detected; it is not toggled on every tick or by a one-second timer. The flash cadence therefore follows the chart timeframe.

## Chart-message lifetime and flashing

- A newly detected breakout displays a compact message: `MT5AlgoLab: <LEVEL> Breakout at <PRICE>`.
- `<LEVEL>` is one of `PDH`, `PDL`, `PWH`, `PWL`, `PMH` or `PML`, according to the level crossed.
- The price shown is the value of that reference level, not the candle close.
- Bullish messages are green; bearish messages are red.
- The message is retained for the next three completed chart candles, then removed.
- Flash visibility is toggled once per newly opened chart candle. It is not updated on every tick. On an M5 chart, for example, each visibility change is tied to the opening of a new five-minute candle.
- If more than one level breaks on the same candle, the chart message follows the implementation's latest-message behaviour; detailed logging should be used to review all recorded events.

## Important testing note

MT5's Strategy Tester does not display the normal `Alert()` pop-up in the same way as a live terminal. Use visual testing to inspect chart messages and the Experts/Journal output to inspect logged events. The source deliberately does not replay old breakouts when the indicator is first attached: the first calculation establishes the current chart bar as the baseline.

## Suggested manual test cases

- Close crosses above PDH: expect a bullish PDH breakout.
- Close crosses below PDH: expect a bearish PDH breakout.
- Wick crosses PDH but close stays below: expect no breakout.
- Repeat the above for PDL, PWH, PWL, PMH and PML.
- Price stays beyond a level without a new crossing: expect no repeated crossing event on every tick.
- A new D1, W1 or MN1 period begins: verify that the corresponding boundary-cross comparison is skipped.
- Disable each `Enable...Alerts` input in turn and verify that its period's checks stop.
