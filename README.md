# MT5 Algo Lab – Smart Multi-Period Levels

**Build. Test. Analyse. Improve.**

Smart Multi-Period Levels is a MetaTrader 5 custom indicator that plots the previous completed Daily, Weekly and Monthly highs and lows on the active chart.

## Levels

| Code | Meaning | Source |
|---|---|---|
| PDH | Previous Day High | High of the previous completed D1 candle |
| PDL | Previous Day Low | Low of the previous completed D1 candle |
| PWH | Previous Week High | High of the previous completed W1 candle |
| PWL | Previous Week Low | Low of the previous completed W1 candle |
| PMH | Previous Month High | High of the previous completed MN1 candle |
| PML | Previous Month Low | Low of the previous completed MN1 candle |

The indicator is a levels and notification tool. It does not generate trade entries, manage positions, or provide investment advice.

## Features

- Daily, weekly and monthly previous-period high/low levels.
- Current-period and historical level segments.
- Optional labels containing the level code and price.
- Independently configurable display and breakout-alert settings for each period.
- Close-confirmed breakout detection; wick-only touches do not qualify.
- Optional detailed breakout logging to the MT5 Experts/Journal log.
- Optional compact on-chart breakout message using the crossed level code and its price.
- Bullish/bearish message colouring, candle-synchronised flashing and automatic removal after three completed chart candles.
- Per-instance chart-object naming and cleanup.

## Installation

1. In MetaTrader 5, select **File → Open Data Folder**.
2. Copy `MAL_SmartPDHPDL.mq5` into `MQL5/Indicators/`.
3. Copy `MAL_SmartPDHPDL.mqh` into `MQL5/Include/MT5AlgoLab/Indicators/`. Create the folders if they do not exist.
4. Open `MAL_SmartPDHPDL.mq5` in MetaEditor.
5. Press **F7** and confirm that compilation completes with zero errors.
6. In MT5, refresh **Navigator → Indicators**, or restart the terminal.
7. Attach **MAL_SmartPDHPDL** to a chart and configure its Inputs.

The include directive expects this exact relative location:

```text
MQL5/Include/MT5AlgoLab/Indicators/MAL_SmartPDHPDL.mqh
```

## Quick start

For a standard setup, leave all three level groups enabled, show the current period and historical levels, and enable the alert categories you want. Adjust the history counts to control how many completed display periods are drawn.

See [Installation Guide](Documentation/INSTALLATION.md), [Input Reference](Documentation/INPUT-REFERENCE.md), [Level Calculations](Documentation/LEVEL-CALCULATIONS.md), [Breakout Alerts](Documentation/BREAKOUT-ALERTS.md), and [Troubleshooting](Documentation/TROUBLESHOOTING.md).

## Screenshots

Release screenshots should be captured from the compiled indicator in MT5. See the capture checklist in [`Documentation/SCREENSHOTS.md`](Documentation/SCREENSHOTS.md). Do not use illustrative mock-ups as evidence of a tested build.

## Version and release status

The documented indicator version is **1.02**. The candle-synchronised message flashing behaviour has been implemented and confirmed by the project owner. The release validation checklist still needs to be completed against the exact source build intended for publication; this documentation does not certify testing across every MT5 build, broker feed, symbol or timeframe.

## Licence

See the repository's `LICENSE` file for the applicable licence terms.

## Risk notice

This indicator displays historical price levels and optional notifications. It does not predict price direction or guarantee that a level will hold or break. Trading leveraged products involves substantial risk. Users are responsible for validating the tool on their broker's data and making their own trading decisions.
