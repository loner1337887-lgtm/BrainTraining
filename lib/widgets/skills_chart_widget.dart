import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';

/// Виджет для отображения навыков с красивым дизайном
class SkillsChartWidget extends StatefulWidget {
  const SkillsChartWidget({super.key});

  @override
  State<SkillsChartWidget> createState() => _SkillsChartWidgetState();
}

class _SkillsChartWidgetState extends State<SkillsChartWidget> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    languageService.addListener(_onLanguageChanged);
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    languageService.removeListener(_onLanguageChanged);
    _animationController.dispose();
    super.dispose();
  }

  void _onLanguageChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final skills = [
      _SkillData(
        name: tr('logic'),
        value: 0,
        color: AppColors.logic,
        icon: Icons.psychology,
      ),
      _SkillData(
        name: tr('memory'),
        value: 0,
        color: AppColors.memory,
        icon: Icons.memory,
      ),
      _SkillData(
        name: tr('attention'),
        value: 0,
        color: AppColors.attention,
        icon: Icons.visibility,
      ),
      _SkillData(
        name: tr('creativity'),
        value: 0,
        color: AppColors.creativity,
        icon: Icons.palette,
      ),
    ];

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          children: [
            // Верхняя строка - 2 навыка
            Row(
              children: [
                Expanded(
                  child: _SkillCard(
                    skill: skills[0],
                    animationValue: _animation.value,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SkillCard(
                    skill: skills[1],
                    animationValue: _animation.value,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Нижняя строка - 2 навыка
            Row(
              children: [
                Expanded(
                  child: _SkillCard(
                    skill: skills[2],
                    animationValue: _animation.value,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SkillCard(
                    skill: skills[3],
                    animationValue: _animation.value,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _SkillData {
  final String name;
  final int value;
  final Color color;
  final IconData icon;

  _SkillData({
    required this.name,
    required this.value,
    required this.color,
    required this.icon,
  });
}

class _SkillCard extends StatelessWidget {
  final _SkillData skill;
  final double animationValue;

  const _SkillCard({
    required this.skill,
    required this.animationValue,
  });

  @override
  Widget build(BuildContext context) {
    final animatedValue = (skill.value * animationValue).round();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            skill.color.withOpacity(0.1),
            skill.color.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: skill.color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Заголовок с иконкой
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: skill.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  skill.icon,
                  color: skill.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  skill.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Прогресс-бар
          Stack(
            children: [
              // Фон
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: skill.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // Заполнение
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 8,
                width: double.infinity,
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: animatedValue / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          skill.color,
                          skill.color.withOpacity(0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: skill.color.withOpacity(0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          
          // Значение
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$animatedValue%',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: skill.color,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: skill.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  animatedValue == 0 ? tr('start') : '${tr('level')} ${(animatedValue / 20).ceil()}',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: skill.color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
