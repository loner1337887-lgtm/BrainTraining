import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../services/language_service.dart';
import '../models/game_model.dart';
import '../models/daily_task_model.dart';
import '../services/game_limit_service.dart';
import 'game_screen.dart';

/// Экран со всеми играми
class AllGamesScreen extends StatefulWidget {
  const AllGamesScreen({super.key});

  @override
  State<AllGamesScreen> createState() => _AllGamesScreenState();
}

class _AllGamesScreenState extends State<AllGamesScreen> {
  Map<String, bool> _gameAvailability = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadGameAvailability();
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

  Future<void> _loadGameAvailability() async {
    final games = _getMockGames();
    final gameIds = games.map((g) => g.id).toList();
    final availability = await GameLimitService.getAllGamesStatus(gameIds);
    
    if (mounted) {
      setState(() {
        _gameAvailability = availability;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final games = _getMockGames();

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('all_games')),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadGameAvailability,
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemCount: games.length,
                itemBuilder: (context, index) {
                  final game = games[index];
                  final canPlay = _gameAvailability[game.id] ?? true;
                  return _GameCard(
                    game: game,
                    canPlay: canPlay,
                    onGameCompleted: _loadGameAvailability,
                  );
                },
              ),
            ),
    );
  }

  List<GameModel> _getMockGames() {
    return [
      GameModel(
        id: '1',
        title: tr('memory_numbers'),
        description: tr('memory_numbers_desc'),
        type: TaskType.memory,
        icon: '🧠',
        experienceReward: 15,
      ),
      GameModel(
        id: '2',
        title: tr('logic_puzzles'),
        description: tr('logic_puzzles_desc'),
        type: TaskType.logic,
        icon: '🧩',
        experienceReward: 20,
      ),
      GameModel(
        id: '3',
        title: tr('find_differences'),
        description: tr('find_differences_desc'),
        type: TaskType.attention,
        icon: '👁️',
        experienceReward: 15,
      ),
      GameModel(
        id: '4',
        title: tr('creative_tasks'),
        description: tr('creative_tasks_desc'),
        type: TaskType.creativity,
        icon: '🎨',
        experienceReward: 18,
      ),
    ];
  }
}

class _GameCard extends StatelessWidget {
  final GameModel game;
  final bool canPlay;
  final VoidCallback onGameCompleted;

  const _GameCard({
    required this.game,
    required this.canPlay,
    required this.onGameCompleted,
  });

  Future<void> _showTimeUntilNextPlay(BuildContext context) async {
    final timeUntil = await GameLimitService.getTimeUntilNextPlay(game.id);
    final hours = timeUntil.inHours;
    final minutes = timeUntil.inMinutes % 60;

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${tr('available_in')} ${hours}${tr('hours')} ${minutes}${tr('minutes')}',
          ),
          backgroundColor: AppColors.warning,
        ),
      );
    }
  }

  Future<void> _playGame(BuildContext context) async {
    // Открываем игру
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(
          gameId: game.id,
          game: game,
        ),
      ),
    );

    // Если игра была завершена (вернулся результат), отмечаем как сыгранную
    if (result != null) {
      await GameLimitService.markGameAsPlayed(game.id);
      onGameCompleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: canPlay ? 1.0 : 0.5,
      child: Card(
        child: InkWell(
          onTap: () {
            if (canPlay) {
              _playGame(context);
            } else {
              _showTimeUntilNextPlay(context);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      game.icon,
                      style: const TextStyle(fontSize: 36),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      game.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Text(
                        game.description,
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (canPlay)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, size: 14, color: AppColors.creativity),
                          const SizedBox(width: 4),
                          Text(
                            '+${game.experienceReward} ${tr('exp_reward')}',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      )
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock, size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            tr('tomorrow'),
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              // Индикатор "Сыграно"
              if (!canPlay)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check, size: 12, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          tr('played'),
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
