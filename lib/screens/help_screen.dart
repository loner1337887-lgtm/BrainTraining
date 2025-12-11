import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Экран помощи
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Помощь'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HelpSection(
            title: 'Как играть?',
            items: [
              _HelpItem(
                question: 'Как начать игру?',
                answer: 'Выберите любую игру из раздела "Все игры" или выполните ежедневное задание на главной странице.',
              ),
              _HelpItem(
                question: 'Сколько раз в день можно играть?',
                answer: 'Каждая игра доступна 1 раз в день. После прохождения игра будет доступна снова на следующий день.',
              ),
              _HelpItem(
                question: 'Как получить опыт?',
                answer: 'Опыт начисляется за прохождение игр. Чем лучше результат, тем больше опыта вы получите.',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _HelpSection(
            title: 'Игры',
            items: [
              _HelpItem(
                question: 'Память чисел',
                answer: 'Запомните последовательность чисел и повторите её. С каждым уровнем последовательность становится длиннее.',
              ),
              _HelpItem(
                question: 'Логические пазлы',
                answer: 'Решайте логические задачи, выбирая правильный ответ из предложенных вариантов.',
              ),
              _HelpItem(
                question: 'Найди отличия',
                answer: 'Найдите все отличающиеся элементы в сетке за ограниченное время.',
              ),
              _HelpItem(
                question: 'Креативные задачи',
                answer: 'Выполняйте творческие задания, вводя текстовые ответы. Оценка зависит от полноты ответа.',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _HelpSection(
            title: 'Прогресс',
            items: [
              _HelpItem(
                question: 'Как повысить уровень?',
                answer: 'Набирайте опыт, играя в игры. При достижении определенного количества опыта вы переходите на следующий уровень.',
              ),
              _HelpItem(
                question: 'Как получить награды?',
                answer: 'Награды выдаются за достижение определенных целей: количество игр, дни подряд, уровни навыков и т.д.',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(
                    Icons.email_outlined,
                    size: 48,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Остались вопросы?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Напишите нам на support@braintraining.app',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Открытие почтового клиента...'),
                        ),
                      );
                    },
                    child: const Text('Написать'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpSection extends StatelessWidget {
  final String title;
  final List<_HelpItem> items;

  const _HelpSection({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Card(
          child: ExpansionPanelList.radio(
            elevation: 0,
            children: items.map((item) {
              return ExpansionPanelRadio(
                value: item.question,
                headerBuilder: (context, isExpanded) {
                  return ListTile(
                    title: Text(
                      item.question,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  );
                },
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    item.answer,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _HelpItem {
  final String question;
  final String answer;

  _HelpItem({
    required this.question,
    required this.answer,
  });
}

