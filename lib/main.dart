import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_training_project/data/datasource/money_data_source.dart';
import 'package:flutter_training_project/data/repositories/money_repository_impl.dart';
import 'package:flutter_training_project/presentation/providers/money_provider.dart';
import 'package:flutter_training_project/presentation/providers/storage_service.dart';
import 'package:flutter_training_project/presentation/screens/monet_screen.dart';
import 'package:flutter_training_project/presentation/screens/money_exchangescreen.dart';
import 'package:flutter_training_project/presentation/screens/money_favaurites.dart';
import 'package:go_router/go_router.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
     GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(), 
    ),

    GoRoute(path: '/favaurites',
    builder: (context, state) => const MoneyFavaurites(),
    ),

    GoRoute(path: '/exchangescreen',
     builder: (context, state) => MoneyExchangescreen(),
    )
   ],
  );

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  
  runApp(
    ProviderScope(
    overrides: [
      moneyDataProvider.overrideWithValue(
        MoneyRepositoryImpl(moneyDataSource: MoneyDataSource.instance),
      ),
    ],
    child: const MyApp(),)
 );
}

 class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

   final isDark = ref.watch(isDarkModeProvider);

    return MaterialApp.router(
    debugShowCheckedModeBanner: false,
      routerConfig: _router,

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white, // Фон автоматически станет белым
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
      ),

      
    );
  }
}

