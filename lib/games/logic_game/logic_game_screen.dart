import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Логические пазлы: решить логические задачи
class LogicGameScreen extends StatefulWidget {
  const LogicGameScreen({super.key});

  @override
  State<LogicGameScreen> createState() => _LogicGameScreenState();
}

class _LogicGameScreenState extends State<LogicGameScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedAnswer;
  final Random _random = Random();

  final List<LogicQuestion> _questions = [
    LogicQuestion(
      question: 'Если все кошки - животные, а Мурка - кошка, то Мурка - это...?',
      options: ['Животное', 'Кошка', 'И кошка, и животное', 'Ни то, ни другое'],
      correctAnswer: 2,
    ),
    LogicQuestion(
      question: '2 + 2 × 2 = ?',
      options: ['6', '8', '4', '10'],
      correctAnswer: 0,
    ),
    LogicQuestion(
      question: 'Продолжите последовательность: 2, 4, 8, 16, ?',
      options: ['24', '32', '20', '18'],
      correctAnswer: 1,
    ),
    LogicQuestion(
      question: 'Если сегодня среда, то через 5 дней будет...?',
      options: ['Понедельник', 'Вторник', 'Среда', 'Четверг'],
      correctAnswer: 0,
    ),
    LogicQuestion(
      question: 'У отца 3 сына. У каждого сына есть сестра. Сколько всего детей?',
      options: ['3', '4', '5', '6'],
      correctAnswer: 1,
    ),
  ];

  void _selectAnswer(int index) {
    setState(() {
      _selectedAnswer = index;
    });
  }

  void _checkAnswer() {
    if (_selectedAnswer == null) return;

    final isCorrect = _selectedAnswer == _questions[_currentQuestion].correctAnswer;
    
    if (isCorrect) {
      setState(() {
        _score += 20;
      });
    }

    // Переход к следующему вопросу
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        if (_currentQuestion < _questions.length - 1) {
          setState(() {
            _currentQuestion++;
            _selectedAnswer = null;
          });
        } else {
          // Игра окончена - показываем диалог
          _showResultDialog();
        }
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Игра завершена!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Правильных ответов: ${_score ~/ 20} из ${_questions.length}'),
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
                'correctAnswers': _score ~/ 20,
                'totalQuestions': _questions.length,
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
    if (_currentQuestion >= _questions.length) {
      return const SizedBox.shrink();
    }

    final question = _questions[_currentQuestion];
    final progress = (_currentQuestion + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Логические пазлы'),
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
              'Вопрос ${_currentQuestion + 1} из ${_questions.length}',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.textSecondary.withOpacity(0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 8,
            ),
            const SizedBox(height: 32),

            // Вопрос
            Text(
              question.question,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),

            // Варианты ответов
            Expanded(
              child: ListView.builder(
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedAnswer == index;
                  final isCorrect = index == question.correctAnswer;
                  
                  return Card(
                    color: isSelected
                        ? (isCorrect
                            ? AppColors.success.withOpacity(0.2)
                            : AppColors.error.withOpacity(0.2))
                        : null,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(question.options[index]),
                      leading: Radio<int>(
                        value: index,
                        groupValue: _selectedAnswer,
                        onChanged: (value) => _selectAnswer(value!),
                      ),
                      onTap: () => _selectAnswer(index),
                    ),
                  );
                },
              ),
            ),

            // Кнопка подтверждения
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedAnswer != null ? _checkAnswer : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Ответить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LogicQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;

  LogicQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

