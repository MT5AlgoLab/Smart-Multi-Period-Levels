//+------------------------------------------------------------------+
//| MT5 Algo Lab - Smart Multi-Period Levels                         |
//| PDH/PDL + PWH/PWL + PMH/PML                                      |
//|                                                                  |
//| PURPOSE                                                          |
//| Draws previous completed daily, weekly and monthly highs/lows.   |
//|                                                                  |
//| RESPONSIBILITIES                                                 |
//| - Declares user-configurable indicator inputs.                   |
//| - Validates inputs and configures the reusable logic class.      |
//| - Handles MT5 indicator lifecycle and new-chart-bar events.      |
//| - Delegates drawing and breakout checks to the .mqh class.       |
//|                                                                  |
//| NOTE                                                             |
//| Core calculations and chart-object operations live in            |
//| MAL_SmartPDHPDL.mqh. This file owns MT5 event handlers only.     |
//+------------------------------------------------------------------+
#property copyright "MT5 Algo Lab"
#property version   "1.02"
#property description "Previous completed daily, weekly and monthly highs/lows."
#property description "Optional labels and candle-close breakout alerts."
#property indicator_chart_window
#property indicator_plots 0

#include <MT5AlgoLab/Indicators/MAL_SmartPDHPDL.mqh>

//+------------------------------------------------------------------+
//| USER INPUTS                                                      |
//| Each period can be enabled, labelled and alerted independently. |
//+------------------------------------------------------------------+
input group "=== DAILY LEVELS ==="
input bool            ShowDailyLevels    = true;
input int             DailyHistory       = 30;
input bool            ShowDailyLabels    = true;
input bool            EnableDailyAlerts  = true;
input color           PDHColor           = clrWhite;
input color           PDLColor           = clrLimeGreen;

input group "=== WEEKLY LEVELS ==="
input bool            ShowWeeklyLevels   = true;
input int             WeeklyHistory      = 12;
input bool            ShowWeeklyLabels   = true;
input bool            EnableWeeklyAlerts = true;
input color           PWHColor           = clrDodgerBlue;
input color           PWLColor           = clrOrange;

input group "=== MONTHLY LEVELS ==="
input bool            ShowMonthlyLevels  = true;
input int             MonthlyHistory     = 12;
input bool            ShowMonthlyLabels  = true;
input bool            EnableMonthlyAlerts= true;
input color           PMHColor           = clrMagenta;
input color           PMLColor           = clrDeepSkyBlue;

input group "=== BREAKOUT NOTIFICATIONS ==="
input bool            LogAllBreakouts       = true;  // Log confirmed breakouts in Experts/Journal
input bool            ShowBreakoutOnChart   = true;  // Display breakout messages on the chart

input group "=== DISPLAY ==="
input bool            ShowCurrentPeriod  = true;
input bool            ShowHistorical     = true;
input ENUM_LINE_STYLE LevelLineStyle     = STYLE_SOLID;
input int             LevelLineWidth     = 2;
input string          ObjectPrefix       = "MAL_SmartLevels_";
input string          InstanceID          = "1";

// The class instance owns level drawing and breakout-check logic.
CMALSmartPDHPDL g_levels;

// Tracks the current chart bar so work runs once per newly opened bar.
datetime g_last_bar_time=0;

//+------------------------------------------------------------------+
//| OnInit                                                           |
//| Validate inputs, configure the logic class and draw initial      |
//| levels. Initialisation deliberately does not replay old alerts.  |
//+------------------------------------------------------------------+
int OnInit()
  {
   if(DailyHistory<0 || WeeklyHistory<0 || MonthlyHistory<0 ||
      LevelLineWidth<1 || LevelLineWidth>5 || StringLen(ObjectPrefix)==0 || StringLen(InstanceID)==0)
      return INIT_PARAMETERS_INCORRECT;

   string instance_prefix=ObjectPrefix+IntegerToString((long)ChartID())+"_"+InstanceID+"_";
   g_levels.Configure(_Symbol,(ENUM_TIMEFRAMES)_Period,instance_prefix,
                      DailyHistory,WeeklyHistory,MonthlyHistory,
                      ShowDailyLevels,ShowWeeklyLevels,ShowMonthlyLevels,
                      ShowCurrentPeriod,ShowHistorical,
                      ShowDailyLabels,ShowWeeklyLabels,ShowMonthlyLabels,
                      PDHColor,PDLColor,PWHColor,PWLColor,PMHColor,PMLColor,
                      LevelLineStyle,LevelLineWidth,
                      EnableDailyAlerts,EnableWeeklyAlerts,EnableMonthlyAlerts,
                      LogAllBreakouts,ShowBreakoutOnChart);

   IndicatorSetString(INDICATOR_SHORTNAME,"MAL Smart Multi-Period Levels");
   g_levels.DeleteOwnedObjects();
   g_levels.Refresh();
   return INIT_SUCCEEDED;
  }

//+------------------------------------------------------------------+
//| OnCalculate                                                      |
//| Called by MT5 as price data changes. Breakouts are checked only  |
//| after a new chart bar opens, using the just-closed candle.        |
//+------------------------------------------------------------------+
int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
  {
   if(rates_total<3) return 0;
   ArraySetAsSeries(time,true);
   ArraySetAsSeries(close,true);

   if(g_last_bar_time==0)
     {
      // Do not generate historical alert backlogs when first attached.
      g_last_bar_time=time[0];
      return rates_total;
     }
   if(time[0]!=g_last_bar_time)
  {
   g_last_bar_time=time[0];

   // Age the existing message and toggle its visibility once per candle.
   g_levels.AdvanceBreakoutMessage();
   g_levels.ToggleBreakoutMessage();

   // Check breakouts using the newly closed candle.
   g_levels.CheckClosedBarBreakouts(time,close,rates_total);

   g_levels.Refresh();
  }
   return rates_total;
  }


//+------------------------------------------------------------------+
//| OnDeinit                                                         |
//| Remove only objects owned by this indicator instance.           |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
   g_levels.DeleteOwnedObjects();
   ChartRedraw(0);
  }
//+------------------------------------------------------------------+
