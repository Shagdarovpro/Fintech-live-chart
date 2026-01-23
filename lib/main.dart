import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di; 
import 'features/chart/presentation/bloc/chart_bloc.dart';
import 'features/chart/presentation/pages/chart_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Инициализация зависимостей
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fintech Live Chart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Оборачиваем экран в провайдер и запрашиваем Bloc из GetIt
      home: BlocProvider(
        create: (context) => di.sl<ChartBloc>()..add(const StartWatchPrice('BTCUSDT')),
        child: const ChartPage(),
      ),
    );
  }
}