import 'package:flutter/material.dart';
import 'package:myapp/presentation/screens/game_screen.dart';
import 'package:myapp/presentation/widgets/custom_app_bar.dart';
import 'package:myapp/presentation/widgets/custom_button.dart';
import 'package:provider/provider.dart';

import 'package:myapp/domain/usecases/game_logic.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Snake Game'),
      backgroundColor: const Color(0xFF1C1C1C),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'SNAKE',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: const Color(0xFF7CFC00),
                shadows: [
                  const Shadow(blurRadius: 10.0, color: Color(0xFF7CFC00))
                ]
              ),
            ),
            const SizedBox(height: 100),
            CustomButton(
              text: 'Start Game',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GameScreen()),
                );
              },
            ),
            const SizedBox(height: 50),
            Consumer<GameProvider>(
              builder: (context, game, child) {
                return Text(
                  'High Score: ${game.score}', // This will be updated later
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
