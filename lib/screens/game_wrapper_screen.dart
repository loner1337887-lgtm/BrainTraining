import 'package:flutter/material.dart';
import '../games/memory_game/memory_game_screen.dart';
import '../games/logic_game/logic_game_screen.dart';
import '../games/attention_game/attention_game_screen.dart';
import '../games/creativity_game/creativity_game_screen.dart';
import '../widgets/game_result_dialog.dart';
import '../models/daily_task_model.dart';

/// Обертка для игр с обработкой результатов
class GameWrapperScreen extends StatelessWidget {
  final Widget gameScreen;
  final DailyTaskModel? task;

  const GameWrapperScreen({
    super.key,
    required this.gameScreen,
    this.task,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Показываем диалог подтверждения выхода
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Выйти из игры?'),
            content: const Text('Ваш прогресс не будет сохранен.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Отмена'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Выйти'),
              ),
            ],
          ),
        );
        return shouldPop ?? false;
      },
      child: _GameResultHandler(
        gameScreen: gameScreen,
        task: task,
      ),
    );
  }
}

class _GameResultHandler extends StatelessWidget {
  final Widget gameScreen;
  final DailyTaskModel? task;

  const _GameResultHandler({
    required this.gameScreen,
    this.task,
  });

  Future<void> _handleGameResult(BuildContext context, dynamic result) async {
    if (result != null && result is Map<String, dynamic>) {
      // Показываем диалог с результатами
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => GameResultDialog(
          score: result['score'] as int? ?? 0,
          level: result['level'] as int?,
          experience: result['experience'] as int? ?? 0,
          additionalData: result,
        ),
      );

      // TODO: Сохранить результат в BLoC/Repository
      // TODO: Обновить прогресс пользователя
      // TODO: Отметить задание как выполненное, если это было задание
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => gameScreen),
      ).then((result) {
        _handleGameResult(context, result);
        return result;
      }),
      builder: (context, snapshot) {
        // Пока игра не запущена, показываем загрузку
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}

