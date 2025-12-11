# Инструкция по настройке проекта Brain Training

## 1. Установка зависимостей

```bash
flutter pub get
```

## 2. Настройка Firebase (опционально)

Если вы планируете использовать Firebase:

1. Создайте проект в [Firebase Console](https://console.firebase.google.com/)
2. Добавьте Android и iOS приложения
3. Скачайте конфигурационные файлы:
   - `google-services.json` для Android (поместите в `android/app/`)
   - `GoogleService-Info.plist` для iOS (поместите в `ios/Runner/`)
4. Следуйте инструкциям в [Firebase Flutter документации](https://firebase.flutter.dev/)

## 3. Настройка AI-ассистента (ChatGPT)

Для работы AI-ассистента необходимо:

1. Получить API ключ от OpenAI или другого провайдера
2. Создать файл `lib/core/config/api_config.dart`:

```dart
class ApiConfig {
  static const String openAiApiKey = 'YOUR_API_KEY_HERE';
  static const String openAiBaseUrl = 'https://api.openai.com/v1';
}
```

3. Реализовать сервис для работы с API в `lib/services/ai_service.dart`

## 4. Настройка Backend API

Если вы используете собственный backend:

1. Создайте файл `lib/core/config/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://your-api.com/api';
  static const String apiKey = 'YOUR_API_KEY';
}
```

2. Реализуйте репозитории в `lib/repositories/`:
   - `user_repository.dart` - работа с пользователями
   - `game_repository.dart` - работа с играми
   - `leaderboard_repository.dart` - работа с рейтингом
   - `task_repository.dart` - работа с заданиями

## 5. Структура Backend API

Ваш backend должен предоставлять следующие endpoints:

### Авторизация
- `POST /auth/register` - регистрация
- `POST /auth/login` - вход
- `POST /auth/logout` - выход

### Пользователь
- `GET /user/profile` - получить профиль
- `PUT /user/profile` - обновить профиль
- `GET /user/skills` - получить навыки
- `PUT /user/skills` - обновить навыки

### Игры
- `GET /games` - список всех игр
- `GET /games/:id` - получить игру
- `POST /games/:id/complete` - завершить игру

### Задания
- `GET /tasks/daily` - ежедневные задания
- `POST /tasks/:id/complete` - завершить задание

### Рейтинг
- `GET /leaderboard` - получить рейтинг
- `GET /leaderboard/friends` - рейтинг друзей

### Друзья
- `GET /friends` - список друзей
- `POST /friends/add` - добавить друга
- `DELETE /friends/:id` - удалить друга

## 6. Запуск приложения

```bash
flutter run
```

## 7. Сборка для релиза

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 8. Следующие шаги

- [ ] Реализовать подключение к backend API
- [ ] Создать реальные мини-игры
- [ ] Настроить интеграцию с ChatGPT API
- [ ] Добавить push-уведомления
- [ ] Реализовать систему друзей
- [ ] Настроить аналитику
- [ ] Добавить unit и widget тесты

