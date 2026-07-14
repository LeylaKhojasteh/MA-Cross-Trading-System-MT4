//+------------------------------------------------------------------+
//|                                          ind_MA_Cross_Signal.mq4 |
//|                                                  Leyla Khojasteh |
//|                                          n.khojasteh80@gmail.com |  
//+------------------------------------------------------------------+
#property copyright "Leyla Khojasteh"
#property link      "n.khojasteh80@gmail.com"
#property version   "1.00"
#property strict
#property indicator_chart_window

#property  indicator_buffers 4


int input shord_ma_period = 10;
int input long_ma_period = 20;
int input arrow_distance = 20;

double ShortMA[];
double LongMA[];
double UpArrow[];
double DownArrow[];

double pips = _Point;
//+------------------------------------------------------------------+
//| Custom indicator initialization function                         |
//+------------------------------------------------------------------+
int OnInit()
  {
 
     if(_Digits == 5 || _Digits == 3) pips*=10;

//--- indicator buffers mapping
  SetIndexBuffer(0,ShortMA);
  SetIndexStyle(0,DRAW_LINE,STYLE_SOLID,1,clrBlue);
  SetIndexLabel(0,"SHORT MA");
   
  SetIndexBuffer(1,LongMA);
  SetIndexStyle(1,DRAW_LINE,STYLE_SOLID,1,clrRed);
  SetIndexLabel(1,"LONG MA");
  
  SetIndexBuffer(2,UpArrow);
  SetIndexStyle(2,DRAW_ARROW,EMPTY,1,clrGreen);
  SetIndexArrow(2,233);
  SetIndexLabel(2,"UP ARROW");
  
  SetIndexBuffer(3,DownArrow);
  SetIndexStyle(3,DRAW_ARROW,EMPTY,1,clrOrangeRed);
  SetIndexArrow(3,234);
  SetIndexLabel(3,"DOWN ARROW"); 
   
//---
   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Custom indicator iteration function                              |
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
//---
    int limit = rates_total - prev_calculated;
    if(limit==0) limit++;
    
     for(int i=0;i<limit;i++)
       {
        // Declare and initialize variables
        
        double currentShortMA =  iMA(_Symbol,PERIOD_CURRENT,shord_ma_period,0,MODE_SMA,PRICE_CLOSE,i);
        double previousShortMA = iMA(_Symbol,PERIOD_CURRENT,shord_ma_period,0,MODE_SMA,PRICE_CLOSE,i+1);
        
        double currentLongMA =  iMA(_Symbol,PERIOD_CURRENT,long_ma_period,0,MODE_SMA,PRICE_CLOSE,i);
        double previousLongMA = iMA(_Symbol,PERIOD_CURRENT,long_ma_period,0,MODE_SMA,PRICE_CLOSE,i+1);
        
        // draw short and long MA
        ShortMA[i] = currentShortMA;
        LongMA[i]  = currentLongMA;
        
        //Draw up and down Arrow
        if(currentShortMA>currentLongMA && previousShortMA < previousLongMA )
         UpArrow[i] = High[i] + arrow_distance*pips;
        
        else 
         
         if(currentShortMA<currentLongMA && previousShortMA > previousLongMA )
         DownArrow[i] = Low[i] - arrow_distance*pips; 
        
       }
//--- return value of prev_calculated for next call
   return(rates_total);
  }
//+------------------------------------------------------------------+
