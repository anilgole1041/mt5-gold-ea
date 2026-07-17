//+------------------------------------------------------------------+
//|                                     Gold EA - MACD Based Trading  |
//|                                  Automated Trading for XM Broker  |
//|                                              Gold (XAUUSD) Trading |
//+------------------------------------------------------------------+
#property copyright "Gold EA Developer"
#property link      "https://github.com/anilgole1041/mt5-gold-ea"
#property version   "1.00"
#property description "Automated Gold Trading EA using MACD Strategy"
#property description "0.01 Lot size - XM Broker Compatible"
#property description "DEMO TESTING ONLY"

//--- Input parameters
input int                FastEMA      = 12;           // Fast EMA (MACD)
input int                SlowEMA      = 26;           // Slow EMA (MACD)
input int                SignalEMA    = 9;            // Signal Line
input double             LotSize      = 0.01;         // Trading Volume
input int                StopLoss     = 50;           // SL in Points
input int                TakeProfit   = 100;          // TP in Points
input bool               UseStopLoss  = true;         // Use Stop Loss
input bool               UseTakeProfit= true;         // Use Take Profit
input int                MaxTrades    = 1;            // Max Open Trades

//--- Global variables
int      MACDHandle;
double   MACD[], Signal[], Histogram[];
int      OpenBuys  = 0;
int      OpenSells = 0;
bool     BuySignal = false;
bool     SellSignal = false;

//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+
int OnInit()
  {
   //--- Create MACD indicator
   MACDHandle = iMACD(_Symbol, _Period, FastEMA, SlowEMA, SignalEMA, PRICE_CLOSE);
   
   if(MACDHandle == INVALID_HANDLE)
     {
      Alert("Failed to create MACD indicator!");
      return INIT_FAILED;
     }

   //--- Allocate arrays
   ArraySetAsSeries(MACD, true);
   ArraySetAsSeries(Signal, true);
   ArraySetAsSeries(Histogram, true);

   Alert("Gold EA Started - Demo Mode - 0.01 Lots");
   return INIT_SUCCEEDED;
  }

//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
   //--- Release indicator handle
   if(MACDHandle != INVALID_HANDLE)
      IndicatorRelease(MACDHandle);
      
   Alert("Gold EA Stopped");
  }

//+------------------------------------------------------------------+
//| Get current trade count                                          |
//+------------------------------------------------------------------+
void CountOpenTrades()
  {
   OpenBuys = 0;
   OpenSells = 0;

   for(int i = 0; i < PositionsTotal(); i++)
     {
      if(PositionGetTicket(i) > 0)
        {
         if(PositionGetString(POSITION_SYMBOL) == _Symbol)
           {
            if(PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY)
               OpenBuys++;
            else if(PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_SELL)
               OpenSells++;
           }
        }
     }
  }

//+------------------------------------------------------------------+
//| Check for BUY signal                                             |
//+------------------------------------------------------------------+
bool CheckBuySignal()
  {
   //--- Get MACD values
   if(CopyBuffer(MACDHandle, 0, 0, 3, MACD) < 0)
      return false;
   if(CopyBuffer(MACDHandle, 1, 0, 3, Signal) < 0)
      return false;
   if(CopyBuffer(MACDHandle, 2, 0, 3, Histogram) < 0)
      return false;

   //--- Check crossover: MACD crosses above Signal
   if(MACD[1] <= Signal[1] && MACD[0] > Signal[0])
     {
      //--- Additional confirmation: Histogram positive
      if(Histogram[0] > 0)
         return true;
     }

   return false;
  }

//+------------------------------------------------------------------+
//| Check for SELL signal                                            |
//+------------------------------------------------------------------+
bool CheckSellSignal()
  {
   //--- Get MACD values
   if(CopyBuffer(MACDHandle, 0, 0, 3, MACD) < 0)
      return false;
   if(CopyBuffer(MACDHandle, 1, 0, 3, Signal) < 0)
      return false;
   if(CopyBuffer(MACDHandle, 2, 0, 3, Histogram) < 0)
      return false;

   //--- Check crossover: MACD crosses below Signal
   if(MACD[1] >= Signal[1] && MACD[0] < Signal[0])
     {
      //--- Additional confirmation: Histogram negative
      if(Histogram[0] < 0)
         return true;
     }

   return false;
  }

//+------------------------------------------------------------------+
//| Send BUY order                                                   |
//+------------------------------------------------------------------+
void SendBuyOrder()
  {
   if(OpenBuys >= MaxTrades)
      return;

   MqlTradeRequest request = {0};
   MqlTradeResult result = {0};

   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double sl = ask - (StopLoss * _Point);
   double tp = ask + (TakeProfit * _Point);

   request.action       = TRADE_ACTION_BUY;
   request.symbol       = _Symbol;
   request.volume       = LotSize;
   request.price        = ask;
   request.type         = ORDER_TYPE_BUY;
   request.type_filling = ORDER_FILLING_IOC;
   request.deviation    = 50;
   
   if(UseStopLoss)
      request.sl = sl;
   if(UseTakeProfit)
      request.tp = tp;

   request.comment = "Gold_EA_BUY";

   if(!OrderSend(request, result))
     {
      Print("BUY Order Failed: ", GetLastError());
     }
   else
     {
      Print("BUY Order Sent - Ticket: ", result.order);
     }
  }

//+------------------------------------------------------------------+
//| Send SELL order                                                  |
//+------------------------------------------------------------------+
void SendSellOrder()
  {
   if(OpenSells >= MaxTrades)
      return;

   MqlTradeRequest request = {0};
   MqlTradeResult result = {0};

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double sl = bid + (StopLoss * _Point);
   double tp = bid - (TakeProfit * _Point);

   request.action       = TRADE_ACTION_SELL;
   request.symbol       = _Symbol;
   request.volume       = LotSize;
   request.price        = bid;
   request.type         = ORDER_TYPE_SELL;
   request.type_filling = ORDER_FILLING_IOC;
   request.deviation    = 50;
   
   if(UseStopLoss)
      request.sl = sl;
   if(UseTakeProfit)
      request.tp = tp;

   request.comment = "Gold_EA_SELL";

   if(!OrderSend(request, result))
     {
      Print("SELL Order Failed: ", GetLastError());
     }
   else
     {
      Print("SELL Order Sent - Ticket: ", result.order);
     }
  }

//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
  {
   //--- Count open trades
   CountOpenTrades();

   //--- Check for signals
   BuySignal = CheckBuySignal();
   SellSignal = CheckSellSignal();

   //--- Execute BUY
   if(BuySignal && OpenBuys == 0)
     {
      SendBuyOrder();
      BuySignal = false;
     }

   //--- Execute SELL
   if(SellSignal && OpenSells == 0)
     {
      SendSellOrder();
      SellSignal = false;
     }
  }

//+------------------------------------------------------------------+
