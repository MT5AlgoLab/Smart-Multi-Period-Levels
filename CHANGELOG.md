# Changelog

All notable changes to MT5 Algo Lab – Smart Multi-Period Levels are documented here.

## [1.02] - Release candidate

### Added
- Daily, weekly and monthly previous-period high/low levels.
- Optional detailed breakout logging.
- Optional compact on-chart breakout message.
- Bullish/bearish message colouring.
- Candle-synchronised message flashing: visibility toggles only when a new chart candle is detected, not on every tick.
- Automatic removal of the chart message after three completed chart candles.

### Behaviour
- Breakouts are confirmed by completed chart-candle closes.
- Wick-only touches do not qualify.
- The chart message uses the crossed level code (`PDH`, `PDL`, `PWH`, `PWL`, `PMH` or `PML`) and the corresponding reference-level price.

### Release status
- Candle-synchronised flashing has been implemented and confirmed by the project owner.
- Complete the release validation checklist against the exact release source before publishing the formal GitHub release.
