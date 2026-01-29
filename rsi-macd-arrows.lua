instrument {
    name = "RSI + MACD BUY/SELL (1m & 5m)",
    overlay = true
}

-- ===== INPUTS =====
rsiPeriod = input(14, "RSI Period", input.integer, 1)
fastMACD  = input(12, "MACD Fast", input.integer, 1)
slowMACD  = input(26, "MACD Slow", input.integer, 1)
signalMACD = input(9, "MACD Signal", input.integer, 1)

-- ===== RSI CALCULATION =====
rsiValue = rsi(close, rsiPeriod)

-- ===== MACD CALCULATION =====
macdLine = ema(close, fastMACD) - ema(close, slowMACD)
signalLine = ema(macdLine, signalMACD)

-- ===== SIGNAL CONDITIONS =====
buySignal =
    rsiValue  > 30 and
    prevRSI <= 30 and
    macdLine  > signalLine and
    prevMACD <= prevSignal

sellSignal =
    rsiValue < 70 and
    prevRSI >= 70 and
    macdLine < signalLine and
    prevMACD >= prevSignal

-- ===== DRAW ARROWS =====
if buySignal then
    plot_shape(
        true,
        "BUY",
        shape_style.arrowup,
        shape_size.large,
        "green",
        shape_location.belowbar
    )
    alert("BUY Signal")
end

if sellSignal then
    plot_shape(
        true,
        "SELL",
        shape_style.arrowdown,
        shape_size.large,
        "red",
        shape_location.abovebar
    )
    alert("SELL Signal")
end
