import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Игра на внимание: найди отличия
class AttentionGameScreen extends StatefulWidget {
  const AttentionGameScreen({super.key});

  @override
  State<AttentionGameScreen> createState() => _AttentionGameScreenState();
}

class _AttentionGameScreenState extends State<AttentionGameScreen> {
  int _level = 1;
  int _score = 0;
  int _timeLeft = 60;
  List<DifferenceItem> _items = [];
  List<int> _foundDifferences = [];
  bool _gameOver = false;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _generateLevel();
    _startTimer();
  }

  void _generateLevel() {
    setState(() {
      _items.clear();
      _foundDifferences.clear();
      
      // Генерируем сетку из 16 элементов (4x4)
      final totalItems = 16;
      final differencesCount = _level + 2; // Количество отличий зависит от уровня
      
      // Создаем список всех позиций
      final positions = List.generate(totalItems, (i) => i);
      positions.shuffle(_random);
      
      // Выбираем случайные позиции для отличий
      final differencePositions = positions.take(differencesCount).toList();
      
      for (int i = 0; i < totalItems; i++) {
        _items.add(DifferenceItem(
          id: i,
          color: _getRandomColor(),
          hasDifference: differencePositions.contains(i),
        ));
      }
    });
  }

  Color _getRandomColor() {
    final colors = [
      AppColors.primary,
      AppColors.logic,
      AppColors.memory,
      AppColors.attention,
      AppColors.creativity,
    ];
    return colors[_random.nextInt(colors.length)];
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && !_gameOver && _timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
        if (_timeLeft == 0) {
          _endGame();
        }
        return _timeLeft > 0;
      }
      return false;
    });
  }

  void _onItemTap(int id) {
    if (_gameOver || _foundDifferences.contains(id)) return;

    final item = _items.firstWhere((item) => item.id == id);
    
    if (item.hasDifference) {
      setState(() {
        _foundDifferences.add(id);
        _score += 10 * _level;
      });

      // Проверяем, все ли отличия найдены
      final totalDifferences = _items.where((item) => item.hasDifference).length;
      if (_foundDifferences.length == totalDifferences) {
        // Переход на следующий уровень
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            setState(() {
              _level++;
              _timeLeft += 30; // Добавляем время за прохождение уровня
            });
            _generateLevel();
          }
        });
      }
    } else {
      // Неправильный выбор - штраф
      setState(() {
        _score = (_score - 5).clamp(0, double.infinity).toInt();
      });
    }
  }

  void _endGame() {
    setState(() {
      _gameOver = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    final totalDifferences = _items.where((item) => item.hasDifference).length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Время вышло!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Найдено отличий: ${_foundDifferences.length} из $totalDifferences'),
            Text('Достигнут уровень: $_level'),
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
                'level': _level,
                'foundDifferences': _foundDifferences.length,
                'experience': _score ~/ 10,
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalDifferences = _items.where((item) => item.hasDifference).length;
    final foundCount = _foundDifferences.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Найди отличия'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: AppColors.creativity, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      '$_score',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Text(
                  '⏱️ $_timeLeft',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Информация о прогрессе
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'Уровень',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          '$_level',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text(
                          'Найдено',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          '$foundCount / $totalDifferences',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (_gameOver) ...[
              const Icon(
                Icons.timer_off,
                color: AppColors.error,
                size: 64,
              ),
              const SizedBox(height: 16),
              const Text(
                'Время вышло!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ] else ...[
              // Игровая сетка
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    final isFound = _foundDifferences.contains(item.id);
                    final hasDifference = item.hasDifference;

                    return GestureDetector(
                      onTap: () => _onItemTap(item.id),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isFound
                              ? AppColors.success
                              : (hasDifference
                                  ? item.color.withOpacity(0.3)
                                  : item.color),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: hasDifference && !isFound
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: isFound
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.white,
                                size: 32,
                              )
                            : null,
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class DifferenceItem {
  final int id;
  final Color color;
  final bool hasDifference;

  DifferenceItem({
    required this.id,
    required this.color,
    required this.hasDifference,
  });
}

