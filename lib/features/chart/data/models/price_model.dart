import '../../domain/entities/price_point.dart';

class PriceModel extends PricePoint {
  const PriceModel({
    required super.timestamp,
    required super.price,
  });

  // Фабричный метод для создания модели из JSON
  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      // Binance присылает время в миллисекундах (int)
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['E'] as int),
      // Цена приходит строкой, конвертируем в double
      price: double.parse(json['p'] as String),
    );
  }

  // Метод конвертации в чистую сущность (Entity)
  PricePoint toEntity() => PricePoint(timestamp: timestamp, price: price);
}