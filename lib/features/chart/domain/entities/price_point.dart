import 'package:equatable/equatable.dart';

class PricePoint extends Equatable {
  final DateTime timestamp; // Используем маленькую 's'
  final double price;

  const PricePoint({
    required this.timestamp, 
    required this.price,
  });

  @override
  List<Object?> get props => [timestamp, price];
}