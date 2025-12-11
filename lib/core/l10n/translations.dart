/// Класс для хранения всех переводов приложения
class Translations {
  static const Map<String, Map<String, String>> _translations = {
    'ru': _russianTranslations,
    'en': _englishTranslations,
  };

  static Map<String, String> getTranslations(String languageCode) {
    return _translations[languageCode] ?? _russianTranslations;
  }

  static const Map<String, String> _russianTranslations = {
    // Общие
    'app_name': 'Brain Training',
    'loading': 'Загрузка...',
    'error': 'Ошибка',
    'retry': 'Повторить',
    'cancel': 'Отмена',
    'save': 'Сохранить',
    'ok': 'OK',
    'yes': 'Да',
    'no': 'Нет',
    'delete': 'Удалить',
    'edit': 'Редактировать',
    'back': 'Назад',
    
    // Навигация
    'home': 'Главная',
    'all_games': 'Все игры',
    'leaderboard': 'Рейтинг',
    'menu': 'Меню',
    
    // Профиль
    'profile': 'Профиль',
    'settings': 'Настройки',
    'statistics': 'Статистика',
    'rewards': 'Награды',
    'help': 'Помощь',
    'logout': 'Выйти',
    'about': 'О приложении',
    
    // Навыки
    'logic': 'Логика',
    'memory': 'Память',
    'attention': 'Внимание',
    'creativity': 'Креативность',
    
    // Задания
    'daily_tasks': 'Ежедневные задания',
    'start': 'Начать',
    'completed': 'Выполнено',
    'take_test': 'Пройти тест',
    
    // Рейтинг
    'your_rank': 'Ваш рейтинг',
    'friends': 'Друзья',
    'add_friend': 'Добавить друга',
    
    // AI Ассистент
    'ai_assistant': 'AI Ассистент',
    'ask_question': 'Задать вопрос',
    'type_message': 'Введите сообщение...',
    
    // Главная
    'hello': 'Привет',
    'level': 'Уровень',
    'experience': 'опыта',
    'skills_development': 'Развитие навыков',
    'weekly_progress': 'Прогресс за неделю',
    
    // Игры
    'memory_numbers': 'Память чисел',
    'memory_numbers_desc': 'Запомните последовательность чисел',
    'logic_puzzles': 'Логические пазлы',
    'logic_puzzles_desc': 'Решите логические задачи',
    'find_differences': 'Найди отличия',
    'find_differences_desc': 'Развивайте внимание',
    'creative_tasks': 'Креативные задачи',
    'creative_tasks_desc': 'Творческие задания',
    'exp_reward': 'опыта',
    'game_over': 'Игра окончена!',
    'level_reached': 'Вы достигли уровня',
    'score': 'Очки',
    'played': 'Сыграно',
    'tomorrow': 'Завтра',
    'available_in': 'Доступно через',
    'hours': 'ч',
    'minutes': 'м',
    
    // Уведомления
    'notifications': 'Уведомления',
    'no_notifications': 'Нет уведомлений',
    'read_all': 'Прочитать все',
    'min_ago': 'мин назад',
    'hours_ago': 'ч назад',
    'days_ago': 'дн назад',
    
    // Тест
    'weekly_test': 'Еженедельный тест',
    'question': 'Вопрос',
    'of': 'из',
    'next_question': 'Следующий вопрос',
    'finish_test': 'Завершить тест',
    'test_results': 'Результаты теста',
    'return_home': 'Вернуться на главную',
    'excellent': 'Отлично! Ваши навыки на высоте!',
    'good': 'Хорошо! Есть куда расти.',
    'not_bad': 'Неплохо. Продолжайте тренироваться!',
    'need_practice': 'Нужно больше практики. Не сдавайтесь!',
    
    // Настройки
    'push_notifications': 'Push-уведомления',
    'receive_reminders': 'Получать напоминания о заданиях',
    'sound_vibration': 'Звук и вибрация',
    'sound_effects': 'Звуковые эффекты',
    'vibration': 'Вибрация',
    'language': 'Язык',
    'app_language': 'Язык приложения',
    'data': 'Данные',
    'clear_cache': 'Очистить кэш',
    'cache_cleared': 'Кэш очищен',
    'reset_progress': 'Сбросить прогресс',
    'reset_progress_confirm': 'Это действие удалит весь ваш прогресс, включая уровень, опыт и историю игр. Это действие нельзя отменить.',
    'progress_reset': 'Прогресс сброшен',
    'select_language': 'Выберите язык',
    'russian': 'Русский',
    'english': 'English',
    
    // Статистика
    'overall_stats': 'Общая статистика',
    'games_played': 'Игр сыграно',
    'total_score': 'Всего очков',
    'days_streak': 'Дней подряд',
    'weekly_activity': 'Активность за неделю',
    'skills_progress': 'Прогресс по навыкам',
    'recent_games': 'Последние игры',
    'today': 'Сегодня',
    'yesterday': 'Вчера',
    'days_ago_format': 'дня назад',
    
    // Награды
    'first_win': 'Первая победа',
    'first_win_desc': 'Завершите первую игру',
    'seven_days': '7 дней подряд',
    'seven_days_desc': 'Играйте 7 дней подряд',
    'memory_master': 'Мастер памяти',
    'memory_master_desc': 'Достигните 80% в играх на память',
    'logician': 'Логик',
    'logician_desc': 'Решите 50 логических задач',
    'eagle_eye': 'Орлиный глаз',
    'eagle_eye_desc': 'Найдите 100 отличий',
    'creative': 'Креативщик',
    'creative_desc': 'Выполните 30 творческих заданий',
    
    // Помощь
    'how_to_play': 'Как играть?',
    'how_start_game': 'Как начать игру?',
    'how_start_game_answer': 'Выберите любую игру из раздела "Все игры" или выполните ежедневное задание на главной странице.',
    'how_many_times': 'Сколько раз в день можно играть?',
    'how_many_times_answer': 'Каждая игра доступна 1 раз в день. После прохождения игра будет доступна снова на следующий день.',
    'how_get_exp': 'Как получить опыт?',
    'how_get_exp_answer': 'Опыт начисляется за прохождение игр. Чем лучше результат, тем больше опыта вы получите.',
    'games': 'Игры',
    'progress': 'Прогресс',
    'how_level_up': 'Как повысить уровень?',
    'how_level_up_answer': 'Набирайте опыт, играя в игры. При достижении определенного количества опыта вы переходите на следующий уровень.',
    'how_get_rewards': 'Как получить награды?',
    'how_get_rewards_answer': 'Награды выдаются за достижение определенных целей: количество игр, дни подряд, уровни навыков и т.д.',
    'still_questions': 'Остались вопросы?',
    'contact_us': 'Напишите нам',
    
    // Профиль
    'edit_profile': 'Редактировать профиль',
    'name': 'Имя',
    'change_avatar': 'Изменить аватар',
    'avatar_next_version': 'Выбор аватара будет доступен в следующей версии',
    'profile_updated': 'Профиль обновлен',
    'to_next_level': 'До следующего уровня',
    'game_history': 'История прохождения',
    
    // Друзья
    'enter_username': 'Введите имя пользователя',
    'request_sent': 'Запрос отправлен пользователю',
    'add': 'Добавить',
    'you': 'Вы',
    
    // Выход
    'logout_confirm': 'Выйти из аккаунта?',
    'logout_question': 'Вы уверены, что хотите выйти?',
    'logged_out': 'Вы вышли из аккаунта',
    
    // Игра память
    'remember_sequence': 'Запомните последовательность:',
    'repeat_sequence': 'Повторите последовательность:',
    
    // Игра логика
    'answer': 'Ответить',
    'correct_answers': 'Правильных ответов',
    
    // Игра внимание
    'found': 'Найдено',
    'time_up': 'Время вышло!',
    
    // Игра креативность
    'task': 'Задание',
    'enter_answer': 'Введите ваш ответ...',
    'words_in_answer': 'Слов в ответе',
    'min_words': 'Минимум слов',
    'submit_answer': 'Отправить ответ',
    'all_tasks_completed': 'Все задания выполнены!',
    'tasks_completed': 'Выполнено заданий',
    
    // Результаты
    'game_finished': 'Игра завершена!',
    'exp_gained': 'Опыт',
    'great': 'Отлично!',
    
    // Дни недели
    'mon': 'Пн',
    'tue': 'Вт',
    'wed': 'Ср',
    'thu': 'Чт',
    'fri': 'Пт',
    'sat': 'Сб',
    'sun': 'Вс',
    
    // Выход из игры
    'exit_game': 'Выйти из игры?',
    'progress_not_saved': 'Ваш прогресс не будет сохранен.',
    'exit': 'Выйти',
    
    // Completed today
    'completed_today': 'Выполнено сегодня',
    
    // Profile additional
    'history': 'История прохождения',
    'no_history': 'Пока нет истории игр',
    'coming_soon': 'Скоро будет доступно',
    
    // Days counter
    'days_in_app': 'Дней в приложении',
    
    // Achievements
    'achievements_unlocked': 'Достижений получено',
    'unlocked': 'Получено',
    'achievement_unlocked': 'Достижение разблокировано!',
    'first_game': 'Первая игра',
    'first_game_desc': 'Сыграйте первую игру',
    'streak_3': '3 дня подряд',
    'streak_3_desc': 'Заходите в приложение 3 дня подряд',
    'streak_7': '7 дней подряд',
    'streak_7_desc': 'Заходите в приложение 7 дней подряд',
    'streak_30': '30 дней подряд',
    'streak_30_desc': 'Заходите в приложение 30 дней подряд',
    'days_7': 'Неделя с нами',
    'days_7_desc': 'Проведите 7 дней в приложении',
    'days_30': 'Месяц с нами',
    'days_30_desc': 'Проведите 30 дней в приложении',
    'days_100': '100 дней',
    'days_100_desc': 'Проведите 100 дней в приложении',
    'memory_10': 'Хорошая память',
    'memory_10_desc': 'Пройдите 10 игр на память',
    'logic_10': 'Логическое мышление',
    'logic_10_desc': 'Пройдите 10 логических игр',
    'attention_10': 'Внимательность',
    'attention_10_desc': 'Пройдите 10 игр на внимание',
    'creativity_10': 'Творческий подход',
    'creativity_10_desc': 'Пройдите 10 творческих заданий',
    'games_10': '10 игр',
    'games_10_desc': 'Сыграйте 10 игр',
    'games_50': '50 игр',
    'games_50_desc': 'Сыграйте 50 игр',
    'games_100': '100 игр',
    'games_100_desc': 'Сыграйте 100 игр',
    'level_5': 'Уровень 5',
    'level_5_desc': 'Достигните 5 уровня',
    'level_10': 'Уровень 10',
    'level_10_desc': 'Достигните 10 уровня',
    'level_25': 'Уровень 25',
    'level_25_desc': 'Достигните 25 уровня',
    'level_50': 'Уровень 50',
    'level_50_desc': 'Достигните 50 уровня',
  };

  static const Map<String, String> _englishTranslations = {
    // General
    'app_name': 'Brain Training',
    'loading': 'Loading...',
    'error': 'Error',
    'retry': 'Retry',
    'cancel': 'Cancel',
    'save': 'Save',
    'ok': 'OK',
    'yes': 'Yes',
    'no': 'No',
    'delete': 'Delete',
    'edit': 'Edit',
    'back': 'Back',
    
    // Navigation
    'home': 'Home',
    'all_games': 'All Games',
    'leaderboard': 'Leaderboard',
    'menu': 'Menu',
    
    // Profile
    'profile': 'Profile',
    'settings': 'Settings',
    'statistics': 'Statistics',
    'rewards': 'Rewards',
    'help': 'Help',
    'logout': 'Logout',
    'about': 'About',
    
    // Skills
    'logic': 'Logic',
    'memory': 'Memory',
    'attention': 'Attention',
    'creativity': 'Creativity',
    
    // Tasks
    'daily_tasks': 'Daily Tasks',
    'start': 'Start',
    'completed': 'Completed',
    'take_test': 'Take Test',
    
    // Leaderboard
    'your_rank': 'Your Rank',
    'friends': 'Friends',
    'add_friend': 'Add Friend',
    
    // AI Assistant
    'ai_assistant': 'AI Assistant',
    'ask_question': 'Ask Question',
    'type_message': 'Type a message...',
    
    // Home
    'hello': 'Hello',
    'level': 'Level',
    'experience': 'exp',
    'skills_development': 'Skills Development',
    'weekly_progress': 'Weekly Progress',
    
    // Games
    'memory_numbers': 'Number Memory',
    'memory_numbers_desc': 'Remember the sequence of numbers',
    'logic_puzzles': 'Logic Puzzles',
    'logic_puzzles_desc': 'Solve logic problems',
    'find_differences': 'Find Differences',
    'find_differences_desc': 'Develop your attention',
    'creative_tasks': 'Creative Tasks',
    'creative_tasks_desc': 'Creative assignments',
    'exp_reward': 'exp',
    'game_over': 'Game Over!',
    'level_reached': 'You reached level',
    'score': 'Score',
    'played': 'Played',
    'tomorrow': 'Tomorrow',
    'available_in': 'Available in',
    'hours': 'h',
    'minutes': 'm',
    
    // Notifications
    'notifications': 'Notifications',
    'no_notifications': 'No notifications',
    'read_all': 'Read all',
    'min_ago': 'min ago',
    'hours_ago': 'h ago',
    'days_ago': 'd ago',
    
    // Test
    'weekly_test': 'Weekly Test',
    'question': 'Question',
    'of': 'of',
    'next_question': 'Next Question',
    'finish_test': 'Finish Test',
    'test_results': 'Test Results',
    'return_home': 'Return Home',
    'excellent': 'Excellent! Your skills are top-notch!',
    'good': 'Good! There is room to grow.',
    'not_bad': 'Not bad. Keep practicing!',
    'need_practice': 'Need more practice. Do not give up!',
    
    // Settings
    'push_notifications': 'Push Notifications',
    'receive_reminders': 'Receive task reminders',
    'sound_vibration': 'Sound & Vibration',
    'sound_effects': 'Sound Effects',
    'vibration': 'Vibration',
    'language': 'Language',
    'app_language': 'App Language',
    'data': 'Data',
    'clear_cache': 'Clear Cache',
    'cache_cleared': 'Cache cleared',
    'reset_progress': 'Reset Progress',
    'reset_progress_confirm': 'This will delete all your progress, including level, experience and game history. This action cannot be undone.',
    'progress_reset': 'Progress reset',
    'select_language': 'Select Language',
    'russian': 'Русский',
    'english': 'English',
    
    // Statistics
    'overall_stats': 'Overall Statistics',
    'games_played': 'Games Played',
    'total_score': 'Total Score',
    'days_streak': 'Days Streak',
    'weekly_activity': 'Weekly Activity',
    'skills_progress': 'Skills Progress',
    'recent_games': 'Recent Games',
    'today': 'Today',
    'yesterday': 'Yesterday',
    'days_ago_format': 'days ago',
    
    // Rewards
    'first_win': 'First Win',
    'first_win_desc': 'Complete your first game',
    'seven_days': '7 Days Streak',
    'seven_days_desc': 'Play for 7 days in a row',
    'memory_master': 'Memory Master',
    'memory_master_desc': 'Reach 80% in memory games',
    'logician': 'Logician',
    'logician_desc': 'Solve 50 logic puzzles',
    'eagle_eye': 'Eagle Eye',
    'eagle_eye_desc': 'Find 100 differences',
    'creative': 'Creative',
    'creative_desc': 'Complete 30 creative tasks',
    
    // Help
    'how_to_play': 'How to Play?',
    'how_start_game': 'How to start a game?',
    'how_start_game_answer': 'Choose any game from "All Games" section or complete a daily task on the home page.',
    'how_many_times': 'How many times can I play per day?',
    'how_many_times_answer': 'Each game is available once a day. After completing it, the game will be available again the next day.',
    'how_get_exp': 'How to get experience?',
    'how_get_exp_answer': 'Experience is earned by playing games. The better your result, the more experience you get.',
    'games': 'Games',
    'progress': 'Progress',
    'how_level_up': 'How to level up?',
    'how_level_up_answer': 'Earn experience by playing games. When you reach a certain amount of experience, you advance to the next level.',
    'how_get_rewards': 'How to get rewards?',
    'how_get_rewards_answer': 'Rewards are given for achieving certain goals: number of games, consecutive days, skill levels, etc.',
    'still_questions': 'Still have questions?',
    'contact_us': 'Contact us',
    
    // Profile
    'edit_profile': 'Edit Profile',
    'name': 'Name',
    'change_avatar': 'Change Avatar',
    'avatar_next_version': 'Avatar selection will be available in the next version',
    'profile_updated': 'Profile updated',
    'to_next_level': 'To next level',
    'game_history': 'Game History',
    
    // Friends
    'enter_username': 'Enter username',
    'request_sent': 'Request sent to',
    'add': 'Add',
    'you': 'You',
    
    // Logout
    'logout_confirm': 'Log out?',
    'logout_question': 'Are you sure you want to log out?',
    'logged_out': 'You have logged out',
    
    // Memory game
    'remember_sequence': 'Remember the sequence:',
    'repeat_sequence': 'Repeat the sequence:',
    
    // Logic game
    'answer': 'Answer',
    'correct_answers': 'Correct answers',
    
    // Attention game
    'found': 'Found',
    'time_up': 'Time is up!',
    
    // Creativity game
    'task': 'Task',
    'enter_answer': 'Enter your answer...',
    'words_in_answer': 'Words in answer',
    'min_words': 'Minimum words',
    'submit_answer': 'Submit Answer',
    'all_tasks_completed': 'All tasks completed!',
    'tasks_completed': 'Tasks completed',
    
    // Results
    'game_finished': 'Game Finished!',
    'exp_gained': 'Experience',
    'great': 'Great!',
    
    // Days of week
    'mon': 'Mon',
    'tue': 'Tue',
    'wed': 'Wed',
    'thu': 'Thu',
    'fri': 'Fri',
    'sat': 'Sat',
    'sun': 'Sun',
    
    // Exit game
    'exit_game': 'Exit game?',
    'progress_not_saved': 'Your progress will not be saved.',
    'exit': 'Exit',
    
    // Completed today
    'completed_today': 'Completed today',
    
    // Profile additional
    'history': 'Game History',
    'no_history': 'No game history yet',
    'coming_soon': 'Coming soon',
    
    // Days counter
    'days_in_app': 'Days in app',
    
    // Achievements
    'achievements_unlocked': 'Achievements unlocked',
    'unlocked': 'Unlocked',
    'achievement_unlocked': 'Achievement unlocked!',
    'first_game': 'First Game',
    'first_game_desc': 'Play your first game',
    'streak_3': '3 Days Streak',
    'streak_3_desc': 'Open the app 3 days in a row',
    'streak_7': '7 Days Streak',
    'streak_7_desc': 'Open the app 7 days in a row',
    'streak_30': '30 Days Streak',
    'streak_30_desc': 'Open the app 30 days in a row',
    'days_7': 'Week with us',
    'days_7_desc': 'Spend 7 days in the app',
    'days_30': 'Month with us',
    'days_30_desc': 'Spend 30 days in the app',
    'days_100': '100 Days',
    'days_100_desc': 'Spend 100 days in the app',
    'memory_10': 'Good Memory',
    'memory_10_desc': 'Complete 10 memory games',
    'logic_10': 'Logical Thinking',
    'logic_10_desc': 'Complete 10 logic games',
    'attention_10': 'Attentive',
    'attention_10_desc': 'Complete 10 attention games',
    'creativity_10': 'Creative Approach',
    'creativity_10_desc': 'Complete 10 creative tasks',
    'games_10': '10 Games',
    'games_10_desc': 'Play 10 games',
    'games_50': '50 Games',
    'games_50_desc': 'Play 50 games',
    'games_100': '100 Games',
    'games_100_desc': 'Play 100 games',
    'level_5': 'Level 5',
    'level_5_desc': 'Reach level 5',
    'level_10': 'Level 10',
    'level_10_desc': 'Reach level 10',
    'level_25': 'Level 25',
    'level_25_desc': 'Reach level 25',
    'level_50': 'Level 50',
    'level_50_desc': 'Reach level 50',
  };
}

