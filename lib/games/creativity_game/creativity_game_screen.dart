import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Креативные задачи: творческие задания
class CreativityGameScreen extends StatefulWidget {
  const CreativityGameScreen({super.key});

  @override
  State<CreativityGameScreen> createState() => _CreativityGameScreenState();
}

class _CreativityGameScreenState extends State<CreativityGameScreen> {
  int _currentTask = 0;
  int _score = 0;
  String _userAnswer = '';
  final TextEditingController _textController = TextEditingController();
  final Random _random = Random();

  final List<CreativityTask> _tasks = [
    CreativityTask(
      question: 'Придумайте 5 слов, начинающихся с буквы "К"',
      hint: 'Например: кошка, книга...',
      minWords: 5,
    ),
    CreativityTask(
      question: 'Назовите 3 способа использования обычной ложки',
      hint: 'Подумайте нестандартно!',
      minWords: 3,
    ),
    CreativityTask(
      question: 'Что общего между солнцем и лампой?',
      hint: 'Найдите минимум 3 общих признака',
      minWords: 3,
    ),
    CreativityTask(
      question: 'Придумайте название для нового вида спорта',
      hint: 'Будьте креативны!',
      minWords: 1,
    ),
    CreativityTask(
      question: 'Опишите облако тремя необычными словами',
      hint: 'Используйте метафоры и сравнения',
      minWords: 3,
    ),
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Все задания выполнены!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Выполнено заданий: ${_tasks.length}'),
            Text('Очки: $_score'),
            Text('Опыт: +${_score ~/ 10}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, {
                'score': _score,
                'completedTasks': _tasks.length,
                'experience': _score ~/ 10,
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _submitAnswer() {
    if (_userAnswer.trim().isEmpty) return;

    final words = _userAnswer.trim().split(RegExp(r'\s+'));
    final task = _tasks[_currentTask];
    
    int points = 0;
    if (words.length >= task.minWords) {
      // Базовые очки за количество слов
      points = 10 * words.length;
      // Бонус за креативность (просто проверяем длину ответа)
      if (_userAnswer.length > 20) {
        points += 20;
      }
    } else {
      points = 5 * words.length; // Меньше очков за неполный ответ
    }

    setState(() {
      _score += points;
      _userAnswer = '';
      _textController.clear();
    });

    // Переход к следующему заданию
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        if (_currentTask < _tasks.length - 1) {
          setState(() {
            _currentTask++;
          });
        } else {
          // Игра окончена
          Navigator.pop(context, {
            'score': _score,
            'completedTasks': _tasks.length,
            'experience': _score ~/ 10,
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentTask >= _tasks.length) {
      return const SizedBox.shrink();
    }

    final task = _tasks[_currentTask];
    final progress = (_currentTask + 1) / _tasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Креативные задачи'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.star, color: AppColors.creativity, size: 20),
                const SizedBox(width: 4),
                Text(
                  '$_score',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Прогресс
            Text(
              'Задание ${_currentTask + 1} из ${_tasks.length}',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.textSecondary.withOpacity(0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.creativity),
              minHeight: 8,
            ),
            const SizedBox(height: 32),

            // Вопрос
            Card(
              color: AppColors.creativity.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.question,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      task.hint,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Минимум слов: ${task.minWords}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.creativity,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Поле ввода
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Введите ваш ответ...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: AppColors.surface,
              ),
              maxLines: 5,
              onChanged: (value) {
                setState(() {
                  _userAnswer = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Подсказка о количестве слов
            if (_userAnswer.isNotEmpty)
              Text(
                'Слов в ответе: ${_userAnswer.trim().split(RegExp(r'\s+')).length}',
                style: TextStyle(
                  fontSize: 14,
                  color: _userAnswer.trim().split(RegExp(r'\s+')).length >= task.minWords
                      ? AppColors.success
                      : AppColors.warning,
                ),
              ),

            const Spacer(),

            // Кнопка отправки
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _userAnswer.trim().isNotEmpty ? _submitAnswer : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.creativity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Отправить ответ',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CreativityTask {
  final String question;
  final String hint;
  final int minWords;

  CreativityTask({
    required this.question,
    required this.hint,
    required this.minWords,
  });
}

