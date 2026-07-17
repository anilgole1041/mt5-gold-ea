# MT5 Gold EA - Automated Trading Bot

## Overview
यह एक **Expert Advisor (EA)** है जो MetaTrader 5 पर Gold (XAUUSD) को automatic trade करता है।

- ✅ MACD indicator based trading signals
- ✅ 0.01 lot automatic trading
- ✅ XM Broker compatible
- ✅ Demo trading ready
- ✅ Risk management built-in

## Features
- **MACD Crossover Strategy** - Fast EMA, Slow EMA, Signal Line
- **4-Color Histogram** - Visual trend confirmation
- **Automatic Buy/Sell** - Based on MACD signals
- **Fixed Lot Size** - 0.01 lots per trade
- **Stop Loss & Take Profit** - Pre-configured
- **Demo Mode** - Test on demo account first

## Installation

### Step 1: Download Files
Download these 2 files from the repository:
- `MACD_TradingView_Style.mq5` - Indicator
- `Gold_EA.mq5` - Expert Advisor

### Step 2: Copy to MT5 Folder

**For Windows:**
```
C:\Users\[YourUsername]\AppData\Roaming\MetaQuotes\Terminal\[TerminalID]\MQL5\Indicators\
C:\Users\[YourUsername]\AppData\Roaming\MetaQuotes\Terminal\[TerminalID]\MQL5\Experts\
```

**For Mac:**
```
~/Library/Application Support/MetaQuotes/Terminal/[TerminalID]/MQL5/Indicators/
~/Library/Application Support/MetaQuotes/Terminal/[TerminalID]/MQL5/Experts/
```

### Step 3: Restart MetaTrader 5
Close and reopen MetaTrader 5

### Step 4: Attach EA to Chart
1. Open XAUUSD chart (demo account)
2. Drag `Gold_EA` from Navigator to chart
3. Click "Allow" for DLL imports
4. Click "OK"

## Configuration

Edit `Gold_EA.mq5` settings in MT5:

```
FastEMA      = 12       // Fast moving average (MACD)
SlowEMA      = 26       // Slow moving average (MACD)
SignalEMA    = 9        // Signal line EMA
LotSize      = 0.01     // Trading volume per trade
StopLoss     = 50       // Stop Loss in points
TakeProfit   = 100      // Take Profit in points
UseStopLoss  = true     // Enable Stop Loss
UseTakeProfit= true     // Enable Take Profit
MaxTrades    = 1        // Max open trades at once
```

## Trading Logic

### BUY Signal:
```
✓ MACD crosses ABOVE Signal Line
✓ Histogram is POSITIVE
✓ No other BUY trades open
```

### SELL Signal:
```
✓ MACD crosses BELOW Signal Line
✓ Histogram is NEGATIVE
✓ No other SELL trades open
```

## How It Works

1. **MACD Calculation**
   - Fast EMA (12): Quick price movement
   - Slow EMA (26): Slow price movement
   - MACD Line = Fast EMA - Slow EMA
   - Signal Line = 9-period EMA of MACD

2. **Trade Entry**
   - Crossover signals trigger automatic orders
   - 0.01 lots per trade
   - Stop Loss: 50 points below entry (BUY) or above entry (SELL)
   - Take Profit: 100 points above entry (BUY) or below entry (SELL)

3. **Risk Management**
   - Max 1 trade at a time
   - Automatic SL & TP
   - Fixed lot size (no martingale)

## Demo Testing Steps

1. **Open Demo Account on XM**
   - Login to MT5 with demo credentials
   - Verify XAUUSD symbol exists

2. **Attach EA**
   - Drag Gold_EA to XAUUSD chart
   - Set timeframe (H1 recommended)
   - Ensure "AutoTrading" is enabled in MT5

3. **Monitor Performance**
   - Watch for trade signals in chart
   - Check Open Positions panel
   - Review closed trades daily

4. **Adjust Settings if Needed**
   - Reduce TakeProfit for quicker wins
   - Increase StopLoss for more breathing room
   - Change LotSize (always start small)

## ⚠️ Risk Warning

- **DEMO TESTING ONLY** - Test thoroughly before live trading
- Automated trading can result in **significant losses**
- Gold is highly volatile - price can move 100+ points daily
- Market gaps and slippage can occur
- Use proper risk management
- Never trade live without testing first
- Start with smallest lot size (0.01)

## Troubleshooting

### EA Not Trading
- ✓ Check "AutoTrading" is enabled (click icon in MT5)
- ✓ Check "Allow live trading" in EA settings
- ✓ Verify XAUUSD chart is active
- ✓ Ensure broker supports 0.01 lots

### Wrong Signals
- ✓ Verify MACD indicator is attached to chart
- ✓ Check chart timeframe (H1 recommended)
- ✓ Confirm price data is loaded (scroll left)

### Orders Not Executing
- ✓ Check account balance is sufficient
- ✓ Verify broker minimum lot requirements
- ✓ Check for market hours restrictions
- ✓ Review "Allow DLL imports" is checked

## Support & Feedback

For issues or improvements:
1. Open GitHub Issue
2. Include error details
3. Attach screenshot if possible

## Disclaimer

This EA is provided "AS-IS" without any warranty. Trading involves risk of loss. Past performance does not guarantee future results. The developer is not responsible for any losses incurred.

---

**Version:** 1.0  
**Last Updated:** July 2026  
**Broker:** XM Compatible  
**Symbol:** XAUUSD (Gold)  
**Default Timeframe:** H1 (1 Hour)  
**Created for:** Demo Testing Only

🚀 **Happy Trading!** 🚀
