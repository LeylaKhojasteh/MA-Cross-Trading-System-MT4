# MA Cross Trading System MT4

An MQL4 trading system consisting of a custom Moving Average crossover indicator and an Expert Advisor that automatically executes trades based on the indicator's BUY and SELL signal arrows.

The Expert Advisor receives trading signals from the custom indicator using the `iCustom()` function and executes trades according to the generated crossover signals.

## Features

### Custom Indicator

- Configurable Short Moving Average period
- Configurable Long Moving Average period
- Configurable signal arrow distance
- BUY and SELL signal arrows
- Moving Average crossover detection
- Displays both Moving Average lines

### Expert Advisor

- Reads indicator signals using `iCustom()`
- Automatic BUY and SELL execution
- Configurable lot size
- Configurable Stop Loss
- Configurable Take Profit
- Trading hour filter (08:00–23:00)
- Magic Number based order management
- Prevents multiple simultaneous positions

## Trading Logic

### BUY Signal

- Short Moving Average crosses above Long Moving Average.
- The indicator plots a BUY arrow.
- The EA detects the BUY signal and opens a BUY position.

### SELL Signal

- Short Moving Average crosses below Long Moving Average.
- The indicator plots a SELL arrow.
- The EA detects the SELL signal and opens a SELL position.

## Technologies

- MQL4
- MetaTrader 4
- Expert Advisor (EA)
- Custom Indicator
- iCustom()
- Moving Average Crossover Strategy

## Screenshots

![MA Cross Indicator](images/1.png)

![MA Cross EA](images/expert-2.png)

## Installation

1. Copy `ind_MA_Cross_Signal.mq4` to:

```text
MQL4/Indicators/
```

2. Copy `EA_MA_Cross.mq4` to:

```text
MQL4/Experts/
```

3. Compile both files using MetaEditor.

4. Attach the Expert Advisor to a MetaTrader 4 chart.

> **Note:** The custom indicator must be available in the *Indicators* folder because the EA reads its signals using `iCustom()`.

## Author

Leyla Khojasteh
