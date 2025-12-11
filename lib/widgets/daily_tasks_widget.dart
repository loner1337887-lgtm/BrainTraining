import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';
import '../models/daily_task_model.dart';
import '../screens/game_screen.dart';
import '../services/game_limit_service.dart';

/// Виджет для отображения ежедневных заданий
class DailyTasksWidget extends StatefulWidget {
  const DailyTasksWidget({super.key});

  @override
  State<DailyTasksWidget> createState() => _DailyTasksWidgetState();
}

class _DailyTasksWidgetState extends State<DailyTasksWidget> {
  Map<String, bool> _taskAvailability = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTaskAvailability();
    languageService.addListener(_onLanguageChanged);
  }

  @override
  void dispose() {
    languageService.removeListener(_onLanguageChanged);
    super.dispose();
  }

  void _onLanguageChanged() {
    setState(() {});
  }

  Future<void> _loadTaskAvailability() async {
    final tasks = _getMockTasks();
    final taskIds = tasks.map((t) => t.id).toList();
    final availability = await GameLimitService.getAllGamesStatus(taskIds);
    
    if (mounted) {
      setState(() {
        _taskAvailability = availability;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final tasks = _getMockTasks();

    return Column(
      children: tasks.map((task) {
        final canPlay = _taskAvailability[task.id] ?? true;
        return _TaskCard(
          task: task.copyWith(isCompleted: !canPlay),
          onTaskCompleted: _loadTaskAvailability,
        );
      }).toList(),
    );
  }

  List<DailyTaskModel> _getMockTasks() {
    return [
      DailyTaskModel(
        id: '1',
        title: tr('memory_numbers'),
        description: tr('memory_numbers_desc'),
        type: TaskType.memory,
        experienceReward: 15,
        isCompleted: false,
        createdAt: DateTime.now(),
      ),
      DailyTaskModel(
        id: '2',
        title: tr('logic_puzzles'),
        description: tr('logic_puzzles_desc'),
        type: TaskType.logic,
        experienceReward: 20,
        isCompleted: false,
        createdAt: DateTime.now(),
      ),
      DailyTaskModel(
        id: '3',
        title: tr('find_differences'),
        description: tr('find_differences_desc'),
        type: TaskType.attention,
        experienceReward: 15,
        isCompleted: false,
        createdAt: DateTime.now(),
      ),
    ];
  }
}

class _TaskCard extends StatelessWidget {
  final DailyTaskModel task;
  final VoidCallback onTaskCompleted;

  const _TaskCard({
    required this.task,
    required this.onTaskCompleted,
  });

  Color _getTaskColor() {
    switch (task.type) {
      case TaskType.logic:
        return AppColors.logic;
      case TaskType.memory:
        return AppColors.memory;
      case TaskType.attention:
        return AppColors.attention;
      case TaskType.creativity:
        return AppColors.creativity;
    }
  }

  String _getTaskIcon() {
    switch (task.type) {
      case TaskType.logic:
        return '🧩';
      case TaskType.memory:
        return '🧠';
      case TaskType.attention:
        return '👁️';
      case TaskType.creativity:
        return '🎨';
    }
  }

  Future<void> _playTask(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(
          gameId: task.id,
          task: task,
        ),
      ),
    );

    // Если игра была завершена, отмечаем как сыгранную
    if (result != null) {
      await GameLimitService.markGameAsPlayed(task.id);
      onTaskCompleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskColor = _getTaskColor();
    final isCompleted = task.isCompleted;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: taskColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              _getTaskIcon(),
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: isCompleted ? TextDecoration.lineThrough : null,
            color: isCompleted
                ? AppColors.textSecondary
                : AppColors.textPrimary,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(task.description),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  isCompleted ? Icons.check_circle : Icons.star,
                  size: 16,
                  color: isCompleted ? AppColors.success : AppColors.creativity,
                ),
                const SizedBox(width: 4),
                Text(
                  isCompleted 
                      ? tr('completed_today') 
                      : '+${task.experienceReward} ${tr('exp_reward')}',
                  style: TextStyle(
                    fontSize: 12,
                    color: isCompleted ? AppColors.success : AppColors.textSecondary,
                    fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: isCompleted
            ? const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 32,
              )
            : ElevatedButton(
                onPressed: () => _playTask(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: taskColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child: Text(tr('start')),
              ),
      ),
    );
  }
}
