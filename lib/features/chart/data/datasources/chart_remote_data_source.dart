import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract class IChartRemoteDataSource {
  Stream<Map<String, dynamic>> watchPriceRaw(String symbol);
}

class ChartRemoteDataSourceImpl implements IChartRemoteDataSource {
  @override
  Stream<Map<String, dynamic>> watchPriceRaw(String symbol) {
    final channel = WebSocketChannel.connect(
      Uri.parse('wss://stream.binance.com:9443/ws/${symbol.toLowerCase()}@trade'),
    );

    return channel.stream.map((event) {
      // Конвертируем строку из сокета в Map
      return jsonDecode(event as String) as Map<String, dynamic>;
    });
  }
}