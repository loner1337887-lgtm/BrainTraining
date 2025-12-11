import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';
import '../services/user_stats_service.dart';
import '../widgets/skills_chart_widget.dart';
import '../widgets/daily_tasks_widget.dart';
import '../widgets/progress_chart_widget.dart';
import 'notifications_screen.dart';
import 'weekly_test_screen.dart';

/// Главный экран приложения
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _daysInApp = 1;
  int _daysStreak = 1;

  @override
  void initState() {
    super.initState();
    languageService.addListener(_onLanguageChanged);
    _loadStats();
  }

  Future<void> _loadStats() async {
    await UserStatsService.init();
    final daysInApp = await UserStatsService.getDaysInApp();
    final daysStreak = await UserStatsService.getDaysStreak();
    
    if (mounted) {
      setState(() {
        _daysInApp = daysInApp;
        _daysStreak = daysStreak;
      });
    }
  }

  @override
  void dispose() {
    languageService.removeListener(_onLanguageChanged);
    super.dispose();
  }

  void _onLanguageChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('app_name')),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Приветствие
            _buildGreetingSection(),
            const SizedBox(height: 16),
            
            // Счетчик дней
            _buildDaysCounterSection(),
            const SizedBox(height: 24),
            
            // Шкала развития навыков
            _buildSkillsSection(),
            const SizedBox(height: 24),
            
            // Ежедневные задания
            _buildDailyTasksSection(),
            const SizedBox(height: 24),
            
            // Кнопка "Пройти тест"
            _buildTestButton(context),
            const SizedBox(height: 24),
            
            // Мини-графики прогресса
            _buildProgressChartsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${tr('hello')}, User!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${tr('level')} 1 • 0/100 ${tr('experience')}',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        // Прогресс-бар уровня
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: 0,
            backgroundColor: AppColors.textSecondary.withOpacity(0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildDaysCounterSection() {
    return Row(
      children: [
        Expanded(
          child: _DaysCard(
            icon: Icons.calendar_today,
            value: _daysInApp,
            label: tr('days_in_app'),
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _DaysCard(
            icon: Icons.local_fire_department,
            value: _daysStreak,
            label: tr('days_streak'),
            color: AppColors.creativity,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr('skills_development'),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            const SkillsChartWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTasksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr('daily_tasks'),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        const DailyTasksWidget(),
      ],
    );
  }

  Widget _buildTestButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const WeeklyTestScreen()),
          );
        },
        icon: const Icon(Icons.quiz_outlined),
        label: Text(tr('take_test')),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildProgressChartsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr('weekly_progress'),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            const ProgressChartWidget(),
          ],
        ),
      ),
    );
  }
}

class _DaysCard extends StatelessWidget {
  final IconData icon;
  final int value;
  final String label;
  final Color color;

  const _DaysCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value.toString(),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
