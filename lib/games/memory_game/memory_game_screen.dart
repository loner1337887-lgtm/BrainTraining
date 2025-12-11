import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Игра на память: запомнить последовательность чисел
class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  List<int> _sequence = [];
  List<int> _userSequence = [];
  int _level = 1;
  bool _isShowingSequence = true;
  bool _gameOver = false;
  int _score = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startNewLevel();
  }

  void _startNewLevel() {
    setState(() {
      _sequence.clear();
      _userSequence.clear();
      _isShowingSequence = true;
      _gameOver = false;
      
      // Генерируем последовательность из level + 2 чисел
      for (int i = 0; i < _level + 2; i++) {
        _sequence.add(_random.nextInt(9) + 1);
      }
    });

    // Показываем последовательность 2 секунды
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isShowingSequence = false;
        });
      }
    });
  }

  void _onNumberTap(int number) {
    if (_isShowingSequence || _gameOver) return;

    setState(() {
      _userSequence.add(number);
    });

    // Проверяем правильность
    if (_userSequence.length <= _sequence.length) {
      if (_userSequence[_userSequence.length - 1] !=
          _sequence[_userSequence.length - 1]) {
        _endGame();
        return;
      }

      // Если последовательность завершена правильно
      if (_userSequence.length == _sequence.length) {
        _score += _level * 10;
        _level++;
        _userSequence.clear();
        _startNewLevel();
      }
    }
  }

  void _endGame() {
    setState(() {
      _gameOver = true;
    });

    // Показываем диалог с результатами
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Игра окончена!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Вы достигли уровня ${_level - 1}'),
            Text('Очки: $_score'),
            Text('Опыт: +${_score ~/ 10}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Закрыть диалог
              Navigator.pop(context, {
                'score': _score,
                'level': _level - 1,
                'experience': _score ~/ 10,
              }); // Вернуться на предыдущий экран с результатом
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Память чисел'),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Уровень
            Text(
              'Уровень $_level',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),

            if (_isShowingSequence) ...[
              // Показываем последовательность
              const Text(
                'Запомните последовательность:',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 16,
                alignment: WrapAlignment.center,
                children: _sequence.map((num) {
                  return Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '$num',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ] else if (_gameOver) ...[
              // Игра окончена
              const Icon(
                Icons.cancel,
                color: AppColors.error,
                size: 64,
              ),
              const SizedBox(height: 16),
              const Text(
                'Игра окончена!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Вы достигли уровня ${_level - 1}',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ] else ...[
              // Ввод последовательности
              const Text(
                'Повторите последовательность:',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              // Показываем введенные числа
              if (_userSequence.isNotEmpty)
                Wrap(
                  spacing: 16,
                  alignment: WrapAlignment.center,
                  children: _userSequence.map((num) {
                    return Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          '$num',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              const SizedBox(height: 48),
              // Кнопки с цифрами
              _buildNumberPad(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNumberPad() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: 9,
      itemBuilder: (context, index) {
        final number = index + 1;
        return ElevatedButton(
          onPressed: () => _onNumberTap(number),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            '$number',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }
}

