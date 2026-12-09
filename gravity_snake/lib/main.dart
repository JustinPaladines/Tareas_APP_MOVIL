import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/game_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Mantiene la aplicación en orientación vertical
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const GravitySnakeApp());
}

class GravitySnakeApp extends StatelessWidget {
  const GravitySnakeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gravity Snake',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF15101E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9664D4),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}
