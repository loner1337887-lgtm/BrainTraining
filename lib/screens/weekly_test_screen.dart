import 'dart:math';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Экран еженедельного теста
class WeeklyTestScreen extends StatefulWidget {
  const WeeklyTestScreen({super.key});

  @override
  State<WeeklyTestScreen> createState() => _WeeklyTestScreenState();
}

class _WeeklyTestScreenState extends State<WeeklyTestScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _showResult = false;

  final List<TestQuestion> _questions = [
    TestQuestion(
      category: 'Логика',
      question: 'Какое число продолжает последовательность: 2, 6, 12, 20, ?',
      options: ['28', '30', '32', '26'],
      correctAnswer: 1,
    ),
    TestQuestion(
      category: 'Память',
      question: 'Сколько планет в Солнечной системе?',
      options: ['7', '8', '9', '10'],
      correctAnswer: 1,
    ),
    TestQuestion(
      category: 'Внимание',
      question: 'Какая буква стоит перед "Н" в алфавите?',
      options: ['Л', 'М', 'О', 'К'],
      correctAnswer: 1,
    ),
    TestQuestion(
      category: 'Креативность',
      question: 'Что можно сделать из бумаги? Выберите самый креативный вариант.',
      options: ['Записку', 'Самолетик', 'Оригами-дракона', 'Список дел'],
      correctAnswer: 2,
    ),
    TestQuestion(
      category: 'Логика',
      question: 'Если A > B и B > C, то:',
      options: ['A < C', 'A = C', 'A > C', 'Недостаточно данных'],
      correctAnswer: 2,
    ),
  ];

  void _selectAnswer(int index) {
    setState(() {
      _selectedAnswer = index;
    });
  }

  void _nextQuestion() {
    if (_selectedAnswer == null) return;

    if (_selectedAnswer == _questions[_currentQuestion].correctAnswer) {
      _score += 20;
    }

    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
      });
    } else {
      setState(() {
        _showResult = true;
      });
    }
  }

  String _getResultMessage() {
    final percentage = (_score / 100) * 100;
    if (percentage >= 80) return 'Отлично! Ваши навыки на высоте!';
    if (percentage >= 60) return 'Хорошо! Есть куда расти.';
    if (percentage >= 40) return 'Неплохо. Продолжайте тренироваться!';
    return 'Нужно больше практики. Не сдавайтесь!';
  }

  Color _getResultColor() {
    final percentage = (_score / 100) * 100;
    if (percentage >= 80) return AppColors.success;
    if (percentage >= 60) return AppColors.primary;
    if (percentage >= 40) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    if (_showResult) {
      return _buildResultScreen();
    }

    final question = _questions[_currentQuestion];
    final progress = (_currentQuestion + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Еженедельный тест'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Прогресс
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Вопрос ${_currentQuestion + 1} из ${_questions.length}',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    question.category,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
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
            const SizedBox(height: 24),

            // Варианты ответов
            Expanded(
              child: ListView.builder(
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedAnswer == index;
                  return Card(
                    color: isSelected ? AppColors.primary.withOpacity(0.1) : null,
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

            // Кнопка
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedAnswer != null ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  _currentQuestion < _questions.length - 1
                      ? 'Следующий вопрос'
                      : 'Завершить тест',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Результаты теста'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _score >= 60 ? Icons.emoji_events : Icons.school,
                size: 80,
                color: _getResultColor(),
              ),
              const SizedBox(height: 24),
              Text(
                '$_score / 100',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _getResultColor(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _getResultMessage(),
                style: const TextStyle(
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              // Результаты по категориям
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _ResultRow(label: 'Логика', value: '${(_score / 5).round()}%', color: AppColors.logic),
                      const Divider(),
                      _ResultRow(label: 'Память', value: '${(_score / 5).round()}%', color: AppColors.memory),
                      const Divider(),
                      _ResultRow(label: 'Внимание', value: '${(_score / 5).round()}%', color: AppColors.attention),
                      const Divider(),
                      _ResultRow(label: 'Креативность', value: '${(_score / 5).round()}%', color: AppColors.creativity),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Вернуться на главную'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TestQuestion {
  final String category;
  final String question;
  final List<String> options;
  final int correctAnswer;

  TestQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ResultRow({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(label),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

