import 'package:flutter/material.dart';

/// Цветовая палитра приложения
class AppColors {
  // Основные цвета
  static const Color primary = Color(0xFF6366F1); // Индиго
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);
  
  // Фон
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E293B);
  
  // Текст
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textLight = Color(0xFFFFFFFF);
  
  // Навыки
  static const Color logic = Color(0xFFEF4444); // Красный
  static const Color memory = Color(0xFF3B82F6); // Синий
  static const Color attention = Color(0xFF10B981); // Зеленый
  static const Color creativity = Color(0xFFF59E0B); // Оранжевый
  
  // Статусы
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
  
  // Градиенты
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

