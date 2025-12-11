import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Диалог с результатами игры
class GameResultDialog extends StatelessWidget {
  final int score;
  final int? level;
  final int experience;
  final Map<String, dynamic>? additionalData;

  const GameResultDialog({
    super.key,
    required this.score,
    this.level,
    required this.experience,
    this.additionalData,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events,
              color: AppColors.creativity,
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              'Игра завершена!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _ResultRow(
              icon: Icons.star,
              label: 'Очки',
              value: '$score',
              color: AppColors.creativity,
            ),
            if (level != null)
              _ResultRow(
                icon: Icons.trending_up,
                label: 'Уровень',
                value: '$level',
                color: AppColors.primary,
              ),
            _ResultRow(
              icon: Icons.add_circle,
              label: 'Опыт',
              value: '+$experience',
              color: AppColors.success,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Отлично!'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _ResultRow({
    required this.icon,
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
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

