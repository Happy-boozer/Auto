import 'package:auto/pages/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home_page.dart';
import 'routers.dart';
import 'pages/detail_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(); // инициализация DI
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutoService',
      initialRoute: Routes.home,
      routes: {
        Routes.home: (_) => BlocProvider(
          create: (_) => getIt<HomeBloc>()..add(const LoadHomeDataEvent()),
          child: const HomePage(),
        ),
        Routes.detail: (_) => const DetailPage(),
      },
    );
  }
}