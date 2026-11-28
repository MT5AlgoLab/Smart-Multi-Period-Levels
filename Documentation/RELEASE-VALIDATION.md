# Release Validation Checklist

Complete this checklist on the exact source build intended for release.

## Build

- [ ] `.mq5` compiles in MetaEditor with zero errors.
- [ ] No unexpected warnings remain.
- [ ] `.mq5` and `.mqh` versions are aligned.
- [ ] Installation succeeds from a clean MT5 data folder.

## Levels and display

- [ ] PDH/PDL match the previous completed D1 candle.
- [ ] PWH/PWL match the previous completed W1 candle.
- [ ] PMH/PML match the previous completed MN1 candle.
- [ ] Current-period drawing is correct.
- [ ] Historical mapping is correct.
- [ ] Each period's visibility and labels can be independently controlled.
- [ ] History-depth inputs behave as documented.
- [ ] Different chart timeframes have been checked.

## Breakout behaviour

- [ ] Bullish close-cross detection works for all six levels.
- [ ] Bearish close-cross detection works for all six levels.
- [ ] Wick-only crossings do not trigger.
- [ ] No repeated event occurs solely because price remains beyond a level.
- [ ] Daily, weekly and monthly alert switches work independently.
- [ ] D/W/M source-period boundary comparisons are skipped.
- [ ] Logging can be disabled independently of the chart message.
- [ ] Chart message can be disabled independently of logging.
- [ ] Message wording is `MT5AlgoLab: <LEVEL> Breakout at <PRICE>`, with the correct level code and reference-level price.
- [ ] Bullish and bearish messages use the intended colours.
- [ ] Flash visibility changes only once per newly opened chart candle, not on every tick.
- [ ] Message remains for three completed chart candles and is then removed.
- [ ] Multiple breakouts on one candle are all represented in the log, even if the chart displays only the latest message.
- [ ] Strategy Tester visual mode and Experts/Journal output have been inspected.

## Robustness

- [ ] Tested on more than one symbol, including a Forex pair and Gold if available.
- [ ] Tested on M5, M15, H1, H4 and D1 charts where relevant.
- [ ] Tested around broker daily, weekly and monthly boundaries.
- [ ] Tested with incomplete or limited history.
- [ ] Tested with multiple indicator instances on one chart.
- [ ] Deinitialisation removes only this instance's chart objects.

## Release materials

- [ ] Installation guide reviewed.
- [ ] Input reference matches the final source.
- [ ] Level-calculation and alert documentation match the final source.
- [ ] Genuine screenshots captured from the release build.
- [ ] Known limitations and risk notice included.
- [ ] Changelog updated.
- [ ] Git tag and GitHub release version match the compiled build.
