
import 'package:flutter/material.dart';
import 'package:myapp/presentation/screens/home_screen.dart';
import 'package:myapp/presentation/theme/game_theme.dart';
import 'package:provider/provider.dart';

import 'package:myapp/domain/usecases/game_logic.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snake Game',
      theme: GameTheme.theme,
      home: const HomeScreen(),
    );
  }
}
