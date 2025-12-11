import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/game_model.dart';
import '../models/daily_task_model.dart';
import '../games/memory_game/memory_game_screen.dart';
import '../games/logic_game/logic_game_screen.dart';
import '../games/attention_game/attention_game_screen.dart';
import '../games/creativity_game/creativity_game_screen.dart';
import '../widgets/game_result_dialog.dart';

/// Экран мини-игры - роутер для загрузки конкретной игры
class GameScreen extends StatelessWidget {
  final String gameId;
  final GameModel? game;
  final DailyTaskModel? task;

  const GameScreen({
    super.key,
    required this.gameId,
    this.game,
    this.task,
  });

  @override
  Widget build(BuildContext context) {
    // Определяем тип игры и загружаем соответствующий экран
    final gameType = game?.type ?? task?.type;
    Widget gameWidget;

    switch (gameType) {
      case TaskType.memory:
        gameWidget = const MemoryGameScreen();
        break;
      case TaskType.logic:
        gameWidget = const LogicGameScreen();
        break;
      case TaskType.attention:
        gameWidget = const AttentionGameScreen();
        break;
      case TaskType.creativity:
        gameWidget = const CreativityGameScreen();
        break;
      default:
        // Если тип не определен, пытаемся определить по gameId
        gameWidget = _getGameById(gameId);
    }

    return gameWidget;
  }

  Widget _getGameById(String id) {
    switch (id) {
      case '1':
        return const MemoryGameScreen();
      case '2':
        return const LogicGameScreen();
      case '3':
        return const AttentionGameScreen();
      case '4':
        return const CreativityGameScreen();
      default:
        return Scaffold(
          appBar: AppBar(title: const Text('Игра')),
          body: const Center(
            child: Text('Игра не найдена'),
          ),
        );
    }
  }
}
