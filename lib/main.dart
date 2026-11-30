import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/app_state.dart';
import 'screens/accueil_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final state = AppState();

  await state.load();

  runApp(
    ChangeNotifierProvider.value(
      value: state,
      child: const Tabarra3App(),
    ),
  );
}

class Tabarra3App extends StatelessWidget {
  const Tabarra3App({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.red,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tabarra3',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: scheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
        ),
      ),
      home: const AccueilScreen(),
    );
  }
}