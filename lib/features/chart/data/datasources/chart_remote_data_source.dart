import 'dart:convert'; // Для jsonDecode
import 'package:dio/dio.dart';
import 'package:web_socket_channel/io.dart'; // Обязательно для IOWebSocketChannel
import '../models/price_model.dart';

abstract class ChartRemoteDataSource {
  Stream<PriceModel> watchPriceUpdates(String symbol);
  Future<List<PriceModel>> getPriceHistory(String symbol);
}

class ChartRemoteDataSourceImpl implements ChartRemoteDataSource {
  final Dio dio;
  final IOWebSocketChannel Function(String) channelFactory;

  ChartRemoteDataSourceImpl({
    required this.dio,
    required this.channelFactory,
  });

  @override
  Future<List<PriceModel>> getPriceHistory(String symbol) async {
    try {
      final response = await dio.get(
        'https://api.binance.com/api/v3/klines',
        queryParameters: {
          'symbol': symbol.toUpperCase(),
          'interval': '1m',
          'limit': 50,
        },
      );

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((item) {
          return PriceModel(
            timestamp: DateTime.fromMillisecondsSinceEpoch(item[0]),
            price: double.parse(item[4]), // Close price
          );
        }).toList();
      } else {
        throw Exception('Failed to load history: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('History error: $e');
    }
  }

  @override
  Stream<PriceModel> watchPriceUpdates(String symbol) {
    try {
      final channel = channelFactory(symbol);

      // Превращаем сырой поток данных из сокета в поток PriceModel
      return channel.stream.map((data) {
        final Map<String, dynamic> json = jsonDecode(data);
        return PriceModel.fromJson(json);
      }).handleError((error) {
        // Пробрасываем ошибку в поток, чтобы репозиторий её увидел
        throw Exception('WebSocket Error: $error');
      });
    } catch (e) {
      // Возвращаем поток с ошибкой, если не удалось даже подключиться
      return Stream.error(Exception('Connection error: $e'));
    }
  }
}