import 'package:flutter/material.dart';
import '../../screens/home_screen.dart';
import '../../screens/all_games_screen.dart';
import '../../screens/leaderboard_screen.dart';
import '../../screens/menu_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/game_screen.dart';

/// Маршруты приложения
class AppRoutes {
  static const String home = '/';
  static const String allGames = '/games';
  static const String leaderboard = '/leaderboard';
  static const String menu = '/menu';
  static const String profile = '/profile';
  static const String game = '/game';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      allGames: (context) => const AllGamesScreen(),
      leaderboard: (context) => const LeaderboardScreen(),
      menu: (context) => const MenuScreen(),
      profile: (context) => const ProfileScreen(),
      // game: (context) => GameScreen(gameId: ...), // Динамический маршрут
    };
  }

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case game:
        final gameId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => GameScreen(gameId: gameId),
        );
      default:
        return null;
    }
  }
}

