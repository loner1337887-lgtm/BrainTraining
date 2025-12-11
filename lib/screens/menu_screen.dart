import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'statistics_screen.dart';
import 'rewards_screen.dart';
import 'help_screen.dart';

/// Экран меню
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('menu')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuSection(
            title: tr('profile'),
            items: [
              _MenuItem(
                icon: Icons.person_outline,
                title: tr('profile'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                },
              ),
              _MenuItem(
                icon: Icons.settings_outlined,
                title: tr('settings'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _MenuSection(
            title: tr('statistics'),
            items: [
              _MenuItem(
                icon: Icons.bar_chart_outlined,
                title: tr('statistics'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StatisticsScreen()),
                  );
                },
              ),
              _MenuItem(
                icon: Icons.emoji_events_outlined,
                title: tr('rewards'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RewardsScreen()),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _MenuSection(
            title: tr('help'),
            items: [
              _MenuItem(
                icon: Icons.help_outline,
                title: tr('help'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HelpScreen()),
                  );
                },
              ),
              _MenuItem(
                icon: Icons.info_outline,
                title: tr('about'),
                onTap: () {
                  _showAboutDialog(context);
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _MenuItem(
            icon: Icons.logout,
            title: tr('logout'),
            onTap: () {
              _showLogoutDialog(context);
            },
            textColor: AppColors.error,
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tr('about')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${tr('app_name')} v1.0.0'),
            const SizedBox(height: 16),
            Text('${tr('logic')}, ${tr('memory')}, ${tr('attention')}, ${tr('creativity')}'),
            const SizedBox(height: 16),
            const Text('© 2024 Brain Training'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('ok')),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tr('logout_confirm')),
        content: Text(tr('logout_question')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(tr('logged_out'))),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text(tr('logout')),
          ),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuSection({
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
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? AppColors.primary),
      title: Text(
        title,
        style: TextStyle(color: textColor ?? AppColors.textPrimary),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
