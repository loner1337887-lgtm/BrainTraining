import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import 'ai_assistant_dialog.dart';

/// Плавающая кнопка AI-ассистента
class AiAssistantButton extends StatelessWidget {
  const AiAssistantButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => const AiAssistantDialog(),
        );
      },
      backgroundColor: AppColors.primary,
      child: const Icon(Icons.smart_toy, color: AppColors.textLight),
    );
  }
}

