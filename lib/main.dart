import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di.dart';
import 'routers.dart';
import 'theme/theme_cubit.dart';
import 'theme/app_theme.dart';

// Импорты экранов
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home/home_page.dart';
import 'pages/home/bloc/home_bloc.dart'; // <-- ДОБАВЛЕН ИМПОРТ HomeBloc
import 'pages/detail_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'AutoService',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,

            initialRoute: Routes.loading,

            routes: {
              Routes.loading: (_) => const LoadingPage(),
              Routes.login: (_) => const LoginPage(),
              Routes.register: (_) => const RegisterPage(),

              // Оборачиваем HomePage в BlocProvider, чтобы HomeBloc был доступен
              Routes.home: (_) => BlocProvider(
                create: (_) => getIt<HomeBloc>(),
                child: const HomePage(),
              ),

              Routes.detail: (_) => const DetailPage(),
              // Routes.profile: (_) => const ProfilePage(),
            },

            onUnknownRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => const Scaffold(
                  body: Center(child: Text('Маршрут не найден')),
                ),
              );
            },
          );
        },
      ),
    );
  }
}