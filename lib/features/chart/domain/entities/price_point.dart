class PricePoint {
  final DateTime timestamp;
  final double price;

  const PricePoint({
    required this.timestamp,
    required this.price,
  });

  // Для Senior-подхода добавим сравнение объектов
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PricePoint &&
          runtimeType == other.runtimeType &&
          timestamp == other.timestamp &&
          price == other.price;

  @override
  int get hashCode => timestamp.hashCode ^ price.hashCode;
}