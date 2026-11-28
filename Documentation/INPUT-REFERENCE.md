# Input Parameter Reference

Input names below match the documented v1.02 source snapshot.

## Daily Levels

| Input | Default | Description |
|---|---:|---|
| `ShowDailyLevels` | `true` | Enables drawing the daily level set. |
| `DailyHistory` | `30` | Number of previous daily display periods requested for historical drawing. |
| `ShowDailyLabels` | `true` | Shows PDH/PDL text labels with their prices. |
| `EnableDailyAlerts` | `true` | Enables close-confirmed breakout checks against daily levels. |
| `PDHColor` | `clrWhite` | Colour of Previous Day High. |
| `PDLColor` | `clrLimeGreen` | Colour of Previous Day Low. |

## Weekly Levels

| Input | Default | Description |
|---|---:|---|
| `ShowWeeklyLevels` | `true` | Enables drawing the weekly level set. |
| `WeeklyHistory` | `12` | Number of previous weekly display periods requested for historical drawing. |
| `ShowWeeklyLabels` | `true` | Shows PWH/PWL text labels with their prices. |
| `EnableWeeklyAlerts` | `true` | Enables close-confirmed breakout checks against weekly levels. |
| `PWHColor` | `clrDodgerBlue` | Colour of Previous Week High. |
| `PWLColor` | `clrOrange` | Colour of Previous Week Low. |

## Monthly Levels

| Input | Default | Description |
|---|---:|---|
| `ShowMonthlyLevels` | `true` | Enables drawing the monthly level set. |
| `MonthlyHistory` | `12` | Number of previous monthly display periods requested for historical drawing. |
| `ShowMonthlyLabels` | `true` | Shows PMH/PML text labels with their prices. |
| `EnableMonthlyAlerts` | `true` | Enables close-confirmed breakout checks against monthly levels. |
| `PMHColor` | `clrMagenta` | Colour of Previous Month High. |
| `PMLColor` | `clrDeepSkyBlue` | Colour of Previous Month Low. |

## Breakout Notifications

| Input | Default | Description |
|---|---:|---|
| `LogAllBreakouts` | `true` | Writes confirmed breakout details to the MT5 log. |
| `ShowBreakoutOnChart` | `true` | Enables the compact on-chart breakout message. |

## Display

| Input | Default | Description |
|---|---:|---|
| `ShowCurrentPeriod` | `true` | Draws the current display period using the previous completed source-period candle. |
| `ShowHistorical` | `true` | Draws historical display-period level segments. |
| `LevelLineStyle` | `STYLE_SOLID` | Line style used for level segments. |
| `LevelLineWidth` | `2` | Line width; accepted range is 1–5. |
| `ObjectPrefix` | `MAL_SmartLevels_` | Base prefix used to identify objects owned by the indicator. |
| `InstanceID` | `1` | User-defined instance suffix to distinguish instances on the same chart. |

## Important distinctions

- `ShowDailyLevels`, `ShowWeeklyLevels` and `ShowMonthlyLevels` control drawing. The corresponding `Enable...Alerts` inputs independently control breakout checks.
- `ShowCurrentPeriod` and `ShowHistorical` are shared display controls.
- `DailyHistory`, `WeeklyHistory` and `MonthlyHistory` control how many historical periods are requested; actual availability depends on loaded broker history.
- `LogAllBreakouts` controls detailed log output. `ShowBreakoutOnChart` controls the chart message. The source also calls MT5 `Alert()` for a detected breakout; there is no separate popup-alert input in this source snapshot.
