# MT5 Algo Lab — Smart Multi-Period Levels

**Build. Test. Analyse. Improve.**

A professional MetaTrader 5 indicator that automatically plots previous Daily, Weekly and Monthly highs and lows, with configurable historical levels and candle-close breakout notifications.

---

## Product Overview

**Smart Multi-Period Levels** (`MAL_SmartPDHPDL`) helps traders monitor important price levels across multiple timeframes from a single chart.

The indicator automatically identifies the highs and lows of previously completed Daily, Weekly and Monthly candles, plots them on the active chart, and optionally detects confirmed price breakouts.

It is designed as a focused market-analysis tool, with configurable display options, historical levels, breakout logging and on-chart notifications.

## Indicator Preview

![Smart Multi-Period Levels — XAUUSD chart](Screenshots/01-indicator-overview.png)

*XAUUSD H1 chart showing historical Daily, Weekly and Monthly price levels.*

## Available Levels

| Code | Meaning | Calculation Source |
|---|---|---|
| PDH | Previous Day High | High of previous completed D1 candle |
| PDL | Previous Day Low | Low of previous completed D1 candle |
| PWH | Previous Week High | High of previous completed W1 candle |
| PWL | Previous Week Low | Low of previous completed W1 candle |
| PMH | Previous Month High | High of previous completed MN1 candle |
| PML | Previous Month Low | Low of previous completed MN1 candle |

## Key Features

### Multi-Period Price Levels
- Daily, Weekly and Monthly previous-period highs and lows.
- Configurable historical level display.
- Current-period and historical level segments.
- Independent visibility settings for each period.

### Customisation
- Show or hide individual level groups.
- Configure historical depth independently.
- Enable or disable level labels.
- Customise colours for all six level types.
- Configure line style and width.
- Support multiple indicator instances through instance-specific object naming.

### Breakout Detection
- Candle-close confirmed breakout detection.
- Wick-only touches do not qualify as confirmed breakouts.
- Independent breakout-alert settings for Daily, Weekly and Monthly levels.
- Optional detailed breakout logging in the MT5 Experts/Journal log.

### On-Chart Notifications
- Optional compact breakout messages.
- Messages display the crossed level code and its price.
- Bullish and bearish message colouring.
- Candle-synchronised flashing.
- Automatic removal after three completed chart candles.

The indicator is a levels and notification tool. It does not generate trade entries, manage positions or provide investment advice.

## Screenshots

### 1. Indicator Overview

![Indicator overview](Screenshots/01-indicator-overview.png)

### 2. Daily, Weekly and Monthly Settings

![Level configuration settings — first part](Screenshots/02-input-settings-levels-a.png)

![Level configuration settings — continuation](Screenshots/02-input-settings-levels-b.png)

### 3. Breakout Notification

![Breakout notification on chart](Screenshots/04-breakout-notification.png)

### 4. Breakout Logging

![Confirmed breakout events in Experts log](Screenshots/05-breakout-experts-log.png)

*Additional screenshots demonstrating notification flashing behaviour may be added in a future documentation update.*

## Installation

### Requirements
- MetaTrader 5 terminal.
- MetaEditor.
- The indicator source files included in this repository.

### Installation Steps

1. Open MetaTrader 5.
2. Select **File → Open Data Folder**.
3. Navigate to `MQL5/Indicators/`.
4. Copy `MAL_SmartPDHPDL.mq5` into this folder.
5. Navigate to `MQL5/Include/`.
6. Create the following folders if they do not exist:

   `MT5AlgoLab/Indicators/`

7. Copy `MAL_SmartPDHPDL.mqh` into that folder.
8. Open `MAL_SmartPDHPDL.mq5` in MetaEditor.
9. Press **F7** to compile.
10. Refresh **Navigator → Indicators** in MT5, or restart the terminal.
11. Attach **MAL_SmartPDHPDL** to your preferred chart.

The expected include-file location is:

```text
MQL5/Include/MT5AlgoLab/Indicators/MAL_SmartPDHPDL.mqh
```

### Repository Structure

```text
Smart-Multi-Period-Levels/
│
├── Indicators/
│   └── MAL_SmartPDHPDL.mq5
│
├── Include/
│   └── MT5AlgoLab/
│       └── Indicators/
│           └── MAL_SmartPDHPDL.mqh
│
├── Documentation/
│
├── Screenshots/
│
├── CHANGELOG.md
├── LICENSE
└── README.md
```

## Configuration

The indicator provides separate configuration sections for Daily, Weekly and Monthly levels.

Users can configure:

- Level visibility.
- Historical depth.
- Label visibility.
- Breakout alerts.
- Individual level colours.
- Current-period and historical display.
- Line style and width.
- Breakout logging.
- On-chart breakout notifications.

For the complete list of parameters, see the [Input Reference](Documentation/INPUT-REFERENCE.md).

## Breakout Logic

Breakouts are confirmed using completed chart-candle closes rather than wick-only price movements.

The indicator supports:

- Bullish and bearish breakout detection.
- Independent Daily, Weekly and Monthly alert controls.
- Detailed breakout event logging.
- Optional on-chart notifications.
- Candle-synchronised message flashing.
- Automatic message removal after three completed chart candles.

For further details, see [Breakout Alerts](Documentation/BREAKOUT-ALERTS.md).

## Documentation

| Document | Description |
|---|---|
| [Installation Guide](Documentation/INSTALLATION.md) | Installation and setup |
| [Input Reference](Documentation/INPUT-REFERENCE.md) | Complete indicator settings |
| [Level Calculations](Documentation/LEVEL-CALCULATIONS.md) | Daily, Weekly and Monthly calculations |
| [Breakout Alerts](Documentation/BREAKOUT-ALERTS.md) | Breakout detection and notifications |
| [Troubleshooting](Documentation/TROUBLESHOOTING.md) | Common issues and solutions |
| [Release Validation](Documentation/RELEASE-VALIDATION.md) | Release testing checklist |
| [Screenshot Guide](Documentation/SCREENSHOTS.md) | Screenshot capture guidance |

## Version and Release Status

**Indicator Version: 1.02**

The source has been compiled successfully in MetaEditor and the indicator has been attached to an MT5 chart.

The candle-synchronised notification behaviour has been implemented and confirmed by the project owner.

The formal release-validation checklist remains to be completed against the exact source build intended for publication. Testing across every broker, symbol, timeframe and MT5 build is not implied.

## Licence

See the repository's [LICENSE](LICENSE) file for applicable licence terms.

## Risk Disclaimer

Smart Multi-Period Levels is a technical analysis utility. It displays historical price levels and optional notifications.

It does not predict future prices, guarantee support or resistance, or guarantee profitable trading outcomes.

Trading leveraged financial products involves substantial risk. Users are responsible for validating the indicator against their broker's data and making their own trading decisions.

---

**MT5 Algo Lab**

*Build. Test. Analyse. Improve.*