#ifndef MAL_SMART_PDH_PDL_MQH
#define MAL_SMART_PDH_PDL_MQH

//+------------------------------------------------------------------+
//| MT5 Algo Lab - Smart Multi-Period Levels                         |
//| File: MAL_SmartPDHPDL.mqh                                        |
//| Version: 1.02                                                    |
//|                                                                  |
//| PURPOSE                                                          |
//| Reusable logic for previous completed Daily, Weekly and Monthly  |
//| high/low levels, chart labels and candle-close breakout alerts.  |
//|                                                                  |
//| PERIOD DEFINITIONS                                               |
//| PDH/PDL = previous completed D1 candle high/low.                 |
//| PWH/PWL = previous completed W1 candle high/low.                 |
//| PMH/PML = previous completed MN1 candle high/low.                |
//|                                                                  |
//| DESIGN                                                           |
//| This include contains no OnInit/OnCalculate/OnDeinit handlers.    |
//| The .mq5 file owns MT5 events and passes configuration/data here.|
//|                                                                  |
//| BEHAVIOUR                                                        |
//| - Historical display periods use the immediately prior period.  |
//| - Current period uses the previous completed source-period bar.  |
//| - Alerts compare completed chart candles only (close confirmed). |
//| - Crosses across D/W/M reference-period boundaries are skipped.  |
//+------------------------------------------------------------------+

// Encapsulates configuration, drawing and alert logic for one instance.
class CMALSmartPDHPDL
  {
private:
   //--- Instance configuration and user-selected display/alert options
private:
   string            m_symbol;
   ENUM_TIMEFRAMES   m_chart_period;
   string            m_prefix;
   int               m_daily_history;
   int               m_weekly_history;
   int               m_monthly_history;
   bool              m_show_daily;
   bool              m_show_weekly;
   bool              m_show_monthly;
   bool              m_show_today;
   bool              m_show_history;
   bool              m_daily_labels;
   bool              m_weekly_labels;
   bool              m_monthly_labels;
   color             m_pdh_color;
   color             m_pdl_color;
   color             m_pwh_color;
   color             m_pwl_color;
   color             m_pmh_color;
   color             m_pml_color;
   ENUM_LINE_STYLE   m_line_style;
   int               m_line_width;
   bool              m_alert_daily;
   bool              m_alert_weekly;
   bool              m_alert_monthly;
   bool              m_log_breakouts;
   bool              m_show_breakout_message;
   string            m_breakout_message;
   int               m_message_candles_remaining;
   bool              m_message_visible;

   // Convert a period start time into a stable date-based object-name suffix.
   string DateKey(const datetime value)
     {
      MqlDateTime dt;
      TimeToStruct(value,dt);
      return StringFormat("%04d%02d%02d",dt.year,dt.mon,dt.day);
     }

   // Find the first and last chart-timeframe candles inside a display period.
   // The resulting times define the horizontal segment for historical levels.
   bool GetDisplayBounds(const datetime period_start,
                         const datetime next_period_start,
                         datetime &first_candle,
                         datetime &segment_end)
     {
      MqlRates rates[];
      ArraySetAsSeries(rates,false);
      int copied=CopyRates(m_symbol,m_chart_period,period_start,next_period_start-1,rates);
      if(copied<=0)
         return false;
      first_candle=rates[0].time;
      int seconds=PeriodSeconds(m_chart_period);
      if(seconds<=0) seconds=60;
      segment_end=rates[copied-1].time+seconds;
      if(segment_end>next_period_start) segment_end=next_period_start;
      return(first_candle>0 && segment_end>first_candle);
     }

   // Create or update a horizontal trend object for one price level.
   // Object names are prefixed so cleanup affects only this instance.
   bool DrawLine(const string name,const datetime start_time,const datetime end_time,
                 const double price,const color line_color)
     {
      if(start_time<=0 || end_time<=start_time || !MathIsValidNumber(price) || price<=0.0)
         return false;
      if(ObjectFind(0,name)<0)
        {
         if(!ObjectCreate(0,name,OBJ_TREND,0,start_time,price,end_time,price))
           {
            PrintFormat("[MT5 Algo Lab] Could not create %s. Error=%d",name,GetLastError());
            return false;
           }
        }
      else
        {
         ObjectMove(0,name,0,start_time,price);
         ObjectMove(0,name,1,end_time,price);
        }
      ObjectSetInteger(0,name,OBJPROP_COLOR,line_color);
      ObjectSetInteger(0,name,OBJPROP_STYLE,m_line_style);
      ObjectSetInteger(0,name,OBJPROP_WIDTH,m_line_width);
      ObjectSetInteger(0,name,OBJPROP_RAY_LEFT,false);
      ObjectSetInteger(0,name,OBJPROP_RAY_RIGHT,false);
      ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
      ObjectSetInteger(0,name,OBJPROP_SELECTED,false);
      ObjectSetInteger(0,name,OBJPROP_HIDDEN,true);
      ObjectSetInteger(0,name,OBJPROP_BACK,true);
      return true;
     }

   // Place a text label at the right-hand end of its corresponding level.
   // The displayed text includes the level code and formatted price.
   void DrawLabel(const string name,const datetime at_time,const double price,
                  const string caption,const color text_color)
     {
      if(at_time<=0 || !MathIsValidNumber(price) || price<=0.0) return;
      if(ObjectFind(0,name)<0)
        {
         if(!ObjectCreate(0,name,OBJ_TEXT,0,at_time,price)) return;
        }
      else ObjectMove(0,name,0,at_time,price);
      int digits=(int)SymbolInfoInteger(m_symbol,SYMBOL_DIGITS);
      ObjectSetString(0,name,OBJPROP_TEXT,caption+"  "+DoubleToString(price,digits));
      ObjectSetString(0,name,OBJPROP_FONT,"Arial");
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,8);
      ObjectSetInteger(0,name,OBJPROP_COLOR,text_color);
      ObjectSetInteger(0,name,OBJPROP_ANCHOR,ANCHOR_LEFT);
      ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
      ObjectSetInteger(0,name,OBJPROP_SELECTED,false);
      ObjectSetInteger(0,name,OBJPROP_HIDDEN,true);
      ObjectSetInteger(0,name,OBJPROP_BACK,false);
     }

   // Draw all enabled levels for one source timeframe (D1, W1 or MN1).
   // For each historical display period, source_shift = display_shift + 1
   // selects the immediately preceding, already-completed source candle.
   void DrawPeriod(const ENUM_TIMEFRAMES source_period,const string period_code,
                   const int history_count,const bool enabled,const bool labels_enabled,
                   const color high_color,const color low_color)
     {
      if(!enabled) return;
      int available=Bars(m_symbol,source_period);
      if(available<2) return;
      datetime current_start=iTime(m_symbol,source_period,0);
      if(current_start<=0) return;

      if(m_show_history)
        {
         int max_shift=MathMin(MathMax(0,history_count),available-2);
         for(int display_shift=1;display_shift<=max_shift;display_shift++)
           {
            datetime display_start=iTime(m_symbol,source_period,display_shift);
            datetime next_start=iTime(m_symbol,source_period,display_shift-1);
            int source_shift=display_shift+1;
            if(display_start<=0 || next_start<=display_start) continue;
            double previous_high=iHigh(m_symbol,source_period,source_shift);
            double previous_low=iLow(m_symbol,source_period,source_shift);
            if(previous_high<=0.0 || previous_low<=0.0) continue;
            datetime first_candle=0,segment_end=0;
            if(!GetDisplayBounds(display_start,next_start,first_candle,segment_end)) continue;
            string key=DateKey(display_start);
            string high_name=m_prefix+period_code+"H_"+key;
            string low_name=m_prefix+period_code+"L_"+key;
            DrawLine(high_name,first_candle,segment_end,previous_high,high_color);
            DrawLine(low_name,first_candle,segment_end,previous_low,low_color);
            if(labels_enabled)
              {
               DrawLabel(high_name+"_LABEL",segment_end,previous_high,period_code+"H",high_color);
               DrawLabel(low_name+"_LABEL",segment_end,previous_low,period_code+"L",low_color);
              }
           }
        }

      if(m_show_today)
        {
         double previous_high=iHigh(m_symbol,source_period,1);
         double previous_low=iLow(m_symbol,source_period,1);
         if(previous_high<=0.0 || previous_low<=0.0) return;
         datetime now_time=TimeCurrent();
         MqlRates current_rates[];
         ArraySetAsSeries(current_rates,false);
         int copied=CopyRates(m_symbol,m_chart_period,current_start,now_time,current_rates);
         datetime first_candle=current_start;
         if(copied>0) first_candle=current_rates[0].time;
         int seconds=PeriodSeconds(m_chart_period);
         if(seconds<=0) seconds=60;
         datetime segment_end=now_time;
         if(segment_end<=first_candle) segment_end=first_candle+seconds;
         string key=DateKey(current_start);
         string high_name=m_prefix+period_code+"H_"+key;
         string low_name=m_prefix+period_code+"L_"+key;
         DrawLine(high_name,first_candle,segment_end,previous_high,high_color);
         DrawLine(low_name,first_candle,segment_end,previous_low,low_color);
         if(labels_enabled)
           {
            DrawLabel(high_name+"_LABEL",segment_end,previous_high,period_code+"H",high_color);
            DrawLabel(low_name+"_LABEL",segment_end,previous_low,period_code+"L",low_color);
           }
        }
     }

   // Show a concise breakout message in the chart's upper-left corner.
   // The message flashes and remains visible for the next three chart candles.
   void UpdateBreakoutMessage(const string message,const bool bullish)
     {
      if(!m_show_breakout_message) return;

      m_breakout_message=message;
      m_message_candles_remaining=3;
      m_message_visible=true;

      string object_name=m_prefix+"BREAKOUT_STATUS";
      if(ObjectFind(0,object_name)<0)
        {
         if(!ObjectCreate(0,object_name,OBJ_LABEL,0,0,0))
           {
            PrintFormat("[MT5 Algo Lab] Could not create breakout message label. Error=%d",GetLastError());
            return;
           }
        }
      ObjectSetInteger(0,object_name,OBJPROP_CORNER,CORNER_LEFT_UPPER);
      ObjectSetInteger(0,object_name,OBJPROP_XDISTANCE,12);
      ObjectSetInteger(0,object_name,OBJPROP_YDISTANCE,24);
      ObjectSetInteger(0,object_name,OBJPROP_ANCHOR,ANCHOR_LEFT_UPPER);
      ObjectSetInteger(0,object_name,OBJPROP_FONTSIZE,10);
      ObjectSetString(0,object_name,OBJPROP_FONT,"Arial");
      ObjectSetString(0,object_name,OBJPROP_TEXT,"MT5AlgoLab: "+m_breakout_message);
      ObjectSetInteger(0,object_name,OBJPROP_COLOR,bullish ? clrLimeGreen : clrTomato);
      ObjectSetInteger(0,object_name,OBJPROP_BACK,false);
      ObjectSetInteger(0,object_name,OBJPROP_SELECTABLE,false);
      ObjectSetInteger(0,object_name,OBJPROP_SELECTED,false);
      ObjectSetInteger(0,object_name,OBJPROP_HIDDEN,true);
      ObjectSetInteger(0,object_name,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
      ObjectSetInteger(0,object_name,OBJPROP_HIDDEN,true);
      ChartRedraw(0);
     }

public:
   // It must be public because the wrapper owns the MT5 event handlers.
   void ToggleBreakoutMessage(void)
     {
      if(!m_show_breakout_message || m_message_candles_remaining<=0) return;
      string object_name=m_prefix+"BREAKOUT_STATUS";
      if(ObjectFind(0,object_name)<0) return;
      m_message_visible=!m_message_visible;
      ObjectSetInteger(0,object_name,OBJPROP_TIMEFRAMES,
                       m_message_visible ? OBJ_ALL_PERIODS : OBJ_NO_PERIODS);
      ChartRedraw(0);
     }

public:
   // Age the message once per newly opened chart candle. Remove it after
   // three complete candles have followed the breakout candle.
   void AdvanceBreakoutMessage(void)
     {
      if(m_message_candles_remaining<=0) return;
      m_message_candles_remaining--;
      if(m_message_candles_remaining>0) return;
      ObjectDelete(0,m_prefix+"BREAKOUT_STATUS");
      m_breakout_message="";
      m_message_visible=false;
      ChartRedraw(0);
     }

   // Detect only confirmed crossings between consecutive completed closes.
   // Wick touches and intrabar crossings do not qualify.
   void CheckCross(const string level_name,const double level,
                   const double previous_close,const double current_close)
     {
      int digits=(int)SymbolInfoInteger(m_symbol,SYMBOL_DIGITS);
      string direction="";
      bool bullish=false;
      if(previous_close<=level && current_close>level)
        { direction="BULLISH"; bullish=true; }
      else if(previous_close>=level && current_close<level)
        { direction="BEARISH"; bullish=false; }
      else return;

      string price_text=DoubleToString(level,digits);
      string message=StringFormat("%s Breakout at %s",level_name,price_text);
      if(m_log_breakouts)
         PrintFormat("[MT5 Algo Lab] %s %s | Symbol: %s | Close: %s | Chart TF: %s | Candle: %s",
                     level_name,direction,m_symbol,DoubleToString(current_close,digits),
                     EnumToString(m_chart_period),
                     TimeToString(iTime(m_symbol,m_chart_period,1),TIME_DATE|TIME_MINUTES));

      UpdateBreakoutMessage(message,bullish);
      string alert_direction=(bullish ? "bullish" : "bearish");
      Alert(m_symbol," ",level_name," ",alert_direction,
            " close breakout at ",price_text);
     }

   // Resolve the previous completed D/W/M level relevant to the closed
   // chart candle. Skip the comparison if the two chart candles straddle
   // a source-period boundary, because the reference level has changed.
   void CheckOnePeriod(const ENUM_TIMEFRAMES source_period,const string period_code,
                       const datetime closed_bar_time,const datetime prior_bar_time,
                       const double closed_price,const double prior_close)
     {
      int display_shift=iBarShift(m_symbol,source_period,closed_bar_time,false);
      if(display_shift<0) return;
      // Do not compare across a D/W/M boundary: reference levels may have changed.
      int prior_shift=iBarShift(m_symbol,source_period,prior_bar_time,false);
      if(prior_shift!=display_shift) return;
      int source_shift=display_shift+1;
      double period_high=iHigh(m_symbol,source_period,source_shift);
      double period_low=iLow(m_symbol,source_period,source_shift);
      if(period_high<=0.0 || period_low<=0.0) return;
      CheckCross(period_code+"H",period_high,prior_close,closed_price);
      CheckCross(period_code+"L",period_low,prior_close,closed_price);
     }

public:
   // Initialise safe defaults. The .mq5 inputs normally replace these
   // values immediately through Configure() during OnInit().
                     CMALSmartPDHPDL(void)
     {
      m_symbol=_Symbol; m_chart_period=(ENUM_TIMEFRAMES)_Period; m_prefix="MAL_";
      m_daily_history=30; m_weekly_history=12; m_monthly_history=12;
      m_show_daily=true; m_show_weekly=true; m_show_monthly=true;
      m_show_today=true; m_show_history=true;
      m_daily_labels=true; m_weekly_labels=true; m_monthly_labels=true;
      m_pdh_color=clrWhite; m_pdl_color=clrLimeGreen;
      m_pwh_color=clrDodgerBlue; m_pwl_color=clrOrange;
      m_pmh_color=clrMagenta; m_pml_color=clrDeepSkyBlue;
      m_line_style=STYLE_SOLID; m_line_width=2;
      m_alert_daily=true; m_alert_weekly=true; m_alert_monthly=true;
      m_log_breakouts=true; m_show_breakout_message=true;
      m_breakout_message="";
      m_message_candles_remaining=0;
      m_message_visible=false;
     }

   // Copy all user inputs and chart context into this logic instance.
   // This method does not draw objects; call Refresh() after configuration.
   void Configure(const string symbol,const ENUM_TIMEFRAMES chart_period,const string prefix,
                  const int daily_history,const int weekly_history,const int monthly_history,
                  const bool show_daily,const bool show_weekly,const bool show_monthly,
                  const bool show_today,const bool show_history,
                  const bool daily_labels,const bool weekly_labels,const bool monthly_labels,
                  const color pdh_color,const color pdl_color,const color pwh_color,
                  const color pwl_color,const color pmh_color,const color pml_color,
                  const ENUM_LINE_STYLE line_style,const int line_width,
                  const bool alert_daily,const bool alert_weekly,const bool alert_monthly,
                  const bool log_breakouts,const bool show_breakout_message)
     {
      m_symbol=symbol; m_chart_period=chart_period; m_prefix=prefix;
      m_daily_history=MathMax(0,daily_history); m_weekly_history=MathMax(0,weekly_history);
      m_monthly_history=MathMax(0,monthly_history);
      m_show_daily=show_daily; m_show_weekly=show_weekly; m_show_monthly=show_monthly;
      m_show_today=show_today; m_show_history=show_history;
      m_daily_labels=daily_labels; m_weekly_labels=weekly_labels; m_monthly_labels=monthly_labels;
      m_pdh_color=pdh_color; m_pdl_color=pdl_color; m_pwh_color=pwh_color;
      m_pwl_color=pwl_color; m_pmh_color=pmh_color; m_pml_color=pml_color;
      m_line_style=line_style; m_line_width=MathMax(1,MathMin(5,line_width));
      m_alert_daily=alert_daily; m_alert_weekly=alert_weekly; m_alert_monthly=alert_monthly;
      m_log_breakouts=log_breakouts;
      m_show_breakout_message=show_breakout_message;
      m_breakout_message="";
      m_message_candles_remaining=0;
      m_message_visible=false;
     }

   // Delete chart objects whose names begin with this instance's prefix.
   // This prevents one copy of the indicator from deleting another's work.
   void DeleteOwnedObjects(void)
     {
      for(int i=ObjectsTotal(0,0,-1)-1;i>=0;i--)
        {
         string name=ObjectName(0,i,0,-1);
         if(StringFind(name,m_prefix)==0) ObjectDelete(0,name);
        }
     }

   // Rebuild/update daily, weekly and monthly level drawings from history.
   // Called on initialisation and once when a new chart candle begins.
   void Refresh(void)
     {
      DrawPeriod(PERIOD_D1,"PD",m_daily_history,m_show_daily,m_daily_labels,m_pdh_color,m_pdl_color);
      DrawPeriod(PERIOD_W1,"PW",m_weekly_history,m_show_weekly,m_weekly_labels,m_pwh_color,m_pwl_color);
      DrawPeriod(PERIOD_MN1,"PM",m_monthly_history,m_show_monthly,m_monthly_labels,m_pmh_color,m_pml_color);
      ChartRedraw(0);
     }

   // Evaluate the most recently closed chart candle against each enabled
   // source-period level set. Arrays are expected in series order:
   // [0] = current forming bar, [1] = last closed bar, [2] = prior bar.
   void CheckClosedBarBreakouts(const datetime &time[],const double &close[],const int rates_total)
     {
      if(rates_total<3) return;
      datetime closed_time=time[1],prior_time=time[2];
      double closed_price=close[1],prior_close=close[2];
      if(m_alert_daily) CheckOnePeriod(PERIOD_D1,"PD",closed_time,prior_time,closed_price,prior_close);
      if(m_alert_weekly) CheckOnePeriod(PERIOD_W1,"PW",closed_time,prior_time,closed_price,prior_close);
      if(m_alert_monthly) CheckOnePeriod(PERIOD_MN1,"PM",closed_time,prior_time,closed_price,prior_close);
     }
  };

#endif // MAL_SMART_PDH_PDL_MQH
