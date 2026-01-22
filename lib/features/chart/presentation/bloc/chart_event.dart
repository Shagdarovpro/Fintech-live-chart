abstract class ChartEvent {
  const ChartEvent();
}

class StartWatchPrice extends ChartEvent {
  final String symbol;
  const StartWatchPrice(this.symbol);
}

// Новое событие для переключения
class ChangeSymbol extends ChartEvent {
  final String symbol;
  const ChangeSymbol(this.symbol);
}