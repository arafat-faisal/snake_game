import 'package:flutter/material.dart';
import 'package:myapp/presentation/widgets/custom_app_bar.dart';
import 'package:myapp/presentation/widgets/game_board.dart';
import 'package:provider/provider.dart';

import 'package:myapp/domain/usecases/game_logic.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Snake Game',
        actions: [
          Consumer<GameProvider>(
            builder: (context, game, child) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Score: ${game.score}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              );
            },
          )
        ],
      ),
      body: const GameBoard(),
      backgroundColor: const Color(0xFF1C1C1C),
    );
  }
}
