import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:myapp/core/utils/enums.dart';
import 'package:myapp/domain/models/food.dart';
import 'package:myapp/domain/models/obstacle.dart';
import 'package:myapp/domain/models/power_up.dart';
import 'package:myapp/domain/models/snake.dart';

class GameProvider with ChangeNotifier {
  Snake _snake = Snake(body: [const Point(10, 10)], direction: 'up');
  Food _food = Food(position: const Point(15, 15));
  List<PowerUp> _powerUps = [];
  List<Obstacle> _obstacles = [];
  bool _isPlaying = false;
  int _score = 0;
  Timer? _timer;

  Snake get snake => _snake;
  Food get food => _food;
  List<PowerUp> get powerUps => _powerUps;
  List<Obstacle> get obstacles => _obstacles;
  bool get isPlaying => _isPlaying;
  int get score => _score;

  void startGame(BuildContext context) {
    _snake = Snake(body: [const Point(10, 10)], direction: 'up');
    _food = _generateFood();
    _powerUps = [];
    _obstacles = [];
    _score = 0;
    _isPlaying = true;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (!_isPlaying) {
        timer.cancel();
        return;
      }
      _moveSnake();
      _checkCollisions();
      notifyListeners();
    });
  }

  void endGame() {
    _isPlaying = false;
    _timer?.cancel();
    notifyListeners();
  }

  void _moveSnake() {
    var head = _snake.body.first;
    Point<int> newHead;

    switch (_snake.direction) {
      case 'up':
        newHead = Point(head.x, head.y - 1);
        break;
      case 'down':
        newHead = Point(head.x, head.y + 1);
        break;
      case 'left':
        newHead = Point(head.x - 1, head.y);
        break;
      case 'right':
        newHead = Point(head.x + 1, head.y);
        break;
      default:
        return;
    }

    final newBody = [newHead, ..._snake.body];
    if (newHead != _food.position) {
      newBody.removeLast();
    } else {
      _score++;
      _food = _generateFood();
    }

    _snake = Snake(body: newBody, direction: _snake.direction);
  }

  void _checkCollisions() {
    final head = _snake.body.first;

    // Wall collision
    if (head.x < 0 || head.x >= 20 || head.y < 0 || head.y >= 20) {
      endGame();
      return;
    }

    // Body collision
    for (var i = 1; i < _snake.body.length; i++) {
      if (head == _snake.body[i]) {
        endGame();
        return;
      }
    }

    // Obstacle collision
    for (var obstacle in _obstacles) {
      if (head == obstacle.position) {
        endGame();
        return;
      }
    }

    // Power-up collision
    final powerUp = _getCollidingPowerUp();
    if (powerUp != null) {
      _activatePowerUp(powerUp);
    }
  }

  Food _generateFood() {
    final random = Random();
    return Food(position: Point(random.nextInt(20), random.nextInt(20)));
  }

  PowerUp? _getCollidingPowerUp() {
    final head = _snake.body.first;
    for (var powerUp in _powerUps) {
      if (head == powerUp.position) {
        return powerUp;
      }
    }
    return null;
  }

  void setDirection(String direction) {
    _snake = Snake(body: _snake.body, direction: direction);
  }

  void _activatePowerUp(PowerUp powerUp) {
    // Power-up activation logic will be implemented here
    _powerUps.remove(powerUp);
  }
}
