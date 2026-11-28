# Level Calculations

## Core rule

Every level is derived from the high or low of the **immediately preceding completed source-timeframe candle**. The currently forming source candle is never used as the reference candle.

| Level | Calculation |
|---|---|
| PDH | High of D1 shift 1 |
| PDL | Low of D1 shift 1 |
| PWH | High of W1 shift 1 |
| PWL | Low of W1 shift 1 |
| PMH | High of MN1 shift 1 |
| PML | Low of MN1 shift 1 |

## Current-period example

During the current trading day, PDH and PDL are taken from the previous completed daily candle. When a new broker-defined daily candle begins, the reference shifts to the candle that has just completed.

The same rule applies to weeks and months using the broker's W1 and MN1 candle boundaries.

## Historical display

For a historical display period at source shift `N`, the indicator uses source shift `N+1` for the level values. In other words, the historical period is drawn using the high and low of the period immediately before it.

Historical segments are placed over chart-timeframe candles contained in the relevant display period. Current-period segments extend from the first available chart candle in that source period toward the current time.

## Broker time and period boundaries

Daily, weekly and monthly candles are defined by the broker's server-time history. Brokers can have different daily close times, weekly openings, holiday handling and monthly candle boundaries. Therefore, the displayed levels may differ between brokers even for the same symbol.

## No trading signal implied

A level is a reference price, not a prediction or guaranteed support/resistance area. The indicator does not determine position size, stop loss, take profit or trade direction.
