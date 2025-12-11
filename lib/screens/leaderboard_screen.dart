import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../models/leaderboard_model.dart';
import '../models/user_model.dart';

/// Экран рейтинга участников
class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  void _showAddFriendDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Добавить друга'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Введите имя пользователя',
            prefixIcon: Icon(Icons.person_search),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Запрос отправлен пользователю ${controller.text}'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final leaderboard = _getMockLeaderboard();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.leaderboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_outlined),
            onPressed: () {
              _showAddFriendDialog(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: leaderboard.length,
        itemBuilder: (context, index) {
          final entry = leaderboard[index];
          return _LeaderboardItem(
            entry: entry,
            isCurrentUser: index == 2, // TODO: Проверить текущего пользователя
          );
        },
      ),
    );
  }

  List<LeaderboardModel> _getMockLeaderboard() {
    return [
      LeaderboardModel(
        userId: '1',
        username: 'Champion',
        level: 15,
        totalExperience: 5000,
        rank: 1,
        skills: SkillsModel(logic: 90, memory: 85, attention: 88, creativity: 82),
      ),
      LeaderboardModel(
        userId: '2',
        username: 'ProGamer',
        level: 12,
        totalExperience: 3500,
        rank: 2,
        skills: SkillsModel(logic: 85, memory: 80, attention: 85, creativity: 78),
      ),
      LeaderboardModel(
        userId: '3',
        username: 'You',
        level: 5,
        totalExperience: 450,
        rank: 3,
        skills: SkillsModel(logic: 60, memory: 55, attention: 58, creativity: 52),
      ),
    ];
  }
}

class _LeaderboardItem extends StatelessWidget {
  final LeaderboardModel entry;
  final bool isCurrentUser;

  const _LeaderboardItem({
    required this.entry,
    this.isCurrentUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCurrentUser ? AppColors.primary.withOpacity(0.1) : null,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Text(
            entry.username[0].toUpperCase(),
            style: const TextStyle(color: AppColors.textLight),
          ),
        ),
        title: Row(
          children: [
            Text(
              entry.username,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isCurrentUser ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
            if (isCurrentUser) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Вы',
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Уровень ${entry.level} • ${entry.totalExperience} опыта'),
            const SizedBox(height: 4),
            Row(
              children: [
                _SkillChip('Л', entry.skills.logic, AppColors.logic),
                const SizedBox(width: 4),
                _SkillChip('П', entry.skills.memory, AppColors.memory),
                const SizedBox(width: 4),
                _SkillChip('В', entry.skills.attention, AppColors.attention),
                const SizedBox(width: 4),
                _SkillChip('К', entry.skills.creativity, AppColors.creativity),
              ],
            ),
          ],
        ),
        trailing: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _getRankColor(entry.rank),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '#${entry.rank}',
              style: const TextStyle(
                color: AppColors.textLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return AppColors.creativity; // Золото
      case 2:
        return AppColors.textSecondary; // Серебро
      case 3:
        return AppColors.warning; // Бронза
      default:
        return AppColors.primary;
    }
  }
}

class _SkillChip extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _SkillChip(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$label: $value',
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

