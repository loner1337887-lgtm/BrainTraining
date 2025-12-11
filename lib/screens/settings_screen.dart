import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';

/// Экран настроек
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;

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
        title: Text(tr('settings')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Язык
          _SettingsSection(
            title: tr('language'),
            children: [
              ListTile(
                title: Text(tr('app_language')),
                subtitle: Text(
                  languageService.currentLanguage == 'ru' 
                      ? tr('russian') 
                      : tr('english'),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showLanguageDialog();
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Уведомления
          _SettingsSection(
            title: tr('notifications'),
            children: [
              SwitchListTile(
                title: Text(tr('push_notifications')),
                subtitle: Text(tr('receive_reminders')),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Звук и вибрация
          _SettingsSection(
            title: tr('sound_vibration'),
            children: [
              SwitchListTile(
                title: Text(tr('sound_effects')),
                value: _soundEnabled,
                onChanged: (value) {
                  setState(() {
                    _soundEnabled = value;
                  });
                },
              ),
              SwitchListTile(
                title: Text(tr('vibration')),
                value: _vibrationEnabled,
                onChanged: (value) {
                  setState(() {
                    _vibrationEnabled = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Данные
          _SettingsSection(
            title: tr('data'),
            children: [
              ListTile(
                title: Text(tr('clear_cache')),
                leading: const Icon(Icons.delete_outline),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(tr('cache_cleared'))),
                  );
                },
              ),
              ListTile(
                title: Text(tr('reset_progress')),
                leading: const Icon(Icons.refresh, color: AppColors.error),
                textColor: AppColors.error,
                onTap: () {
                  _showResetProgressDialog();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tr('select_language')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('🇷🇺 Русский'),
              value: 'ru',
              groupValue: languageService.currentLanguage,
              onChanged: (value) async {
                await languageService.setLanguage(value!);
                if (mounted) {
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('🇬🇧 English'),
              value: 'en',
              groupValue: languageService.currentLanguage,
              onChanged: (value) async {
                await languageService.setLanguage(value!);
                if (mounted) {
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showResetProgressDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${tr('reset_progress')}?'),
        content: Text(tr('reset_progress_confirm')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(tr('progress_reset')),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text(tr('reset_progress')),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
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
            children: children,
          ),
        ),
      ],
    );
  }
}
