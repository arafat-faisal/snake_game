import 'dart:math';

import 'package:flutter/material.dart';
import 'package:myapp/domain/usecases/game_logic.dart';
import 'package:myapp/presentation/widgets/cell.dart';
import 'package:myapp/presentation/widgets/custom_button.dart';
import 'package:provider/provider.dart';

class GameBoard extends StatelessWidget {
  const GameBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, child) {
        if (!game.isPlaying && game.score == 0) {
          return Center(
            child: CustomButton(
              onPressed: () {
                game.startGame(context);
              },
              text: 'Start Game',
            ),
          );
        }

        if (!game.isPlaying && game.score > 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                backgroundColor: const Color(0xFF1C1C1C),
                title: Text('Game Over', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
                content: Text('Your score: ${game.score}', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white70)),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      game.startGame(context);
                    },
                    child: Text('Play Again', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: const Color(0xFF7CFC00))),
                  ),
                ],
              ),
            );
          });
        }

        return GestureDetector(
          onVerticalDragUpdate: (details) {
            if (details.delta.dy > 0 && game.snake.direction != 'up') {
              game.setDirection('down');
            } else if (details.delta.dy < 0 && game.snake.direction != 'down') {
              game.setDirection('up');
            }
          },
          onHorizontalDragUpdate: (details) {
            if (details.delta.dx > 0 && game.snake.direction != 'left') {
              game.setDirection('right');
            } else if (details.delta.dx < 0 && game.snake.direction != 'right') {
              game.setDirection('left');
            }
          },
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF7CFC00), width: 2),
                color: const Color(0xFF1C1C1C),
              ),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 20,
                ),
                itemCount: 400,
                itemBuilder: (context, index) {
                  final x = index % 20;
                  final y = index ~/ 20;
                  final point = Point(x, y);
                  Color cellColor = const Color(0xFF1C1C1C);

                  if (game.snake.body.contains(point)) {
                    cellColor = const Color(0xFF7CFC00); // LawnGreen
                  } else if (game.food.position == point) {
                    cellColor = const Color(0xFFFF4500); // OrangeRed
                  } else if (game.obstacles.any((o) => o.position == point)) {
                    cellColor = const Color(0xFF8B4513); // SaddleBrown
                  } else if (game.powerUps.any((p) => p.position == point)) {
                    cellColor = const Color(0xFF00FFFF); // Aqua
                  }
                  return Cell(color: cellColor);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
