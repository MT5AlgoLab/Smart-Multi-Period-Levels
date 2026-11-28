# Installation Guide

## Requirements

- MetaTrader 5 desktop terminal.
- MetaEditor installed with the terminal.
- The two source files supplied with the indicator.

## Install the source files

1. Open MT5.
2. Select **File → Open Data Folder**.
3. Open the `MQL5` folder.
4. Place `MAL_SmartPDHPDL.mq5` in `MQL5/Indicators/`.
5. Create `MQL5/Include/MT5AlgoLab/Indicators/` if necessary.
6. Place `MAL_SmartPDHPDL.mqh` in that Include folder.

Expected layout:

```text
MQL5/
├── Indicators/
│   └── MAL_SmartPDHPDL.mq5
└── Include/
    └── MT5AlgoLab/
        └── Indicators/
            └── MAL_SmartPDHPDL.mqh
```

## Compile

1. Open `MAL_SmartPDHPDL.mq5` in MetaEditor.
2. Press **F7**.
3. Review the Errors tab. Resolve any errors before attaching the indicator.
4. Return to MT5 and refresh the Indicators list in Navigator.

## Attach and configure

1. Open the desired symbol and timeframe chart.
2. Drag **MAL_SmartPDHPDL** from Navigator onto the chart.
3. Open the **Inputs** tab.
4. Configure level visibility, history depth, labels, alert categories and notification options.
5. Click OK.

## Updating

1. Back up the currently installed `.mq5` and `.mqh` files.
2. Replace both files with the matching versions from the same release package.
3. Compile the `.mq5` file again using F7.
4. Remove the old indicator instance from the chart and attach the newly compiled version.
5. Review the Inputs tab. Strategy Tester and chart instances may retain previously selected parameter values; reset the Inputs to source defaults when you specifically want to test the new defaults.

## Remove

Remove the indicator from the chart, then delete its `.mq5` and `.mqh` source files if no other indicator depends on them. The indicator removes chart objects belonging to its own instance during deinitialisation. Keep a backup if you have customised the source.
