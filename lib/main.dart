import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'bloc/app_bloc/app_bloc.dart';
import 'widgets/main_navigation.dart';
import 'services/language_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BrainTrainingApp());
}

class BrainTrainingApp extends StatefulWidget {
  const BrainTrainingApp({super.key});

  @override
  State<BrainTrainingApp> createState() => _BrainTrainingAppState();
}

class _BrainTrainingAppState extends State<BrainTrainingApp> {
  @override
  void initState() {
    super.initState();
    // Подписываемся на изменения языка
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
    return BlocProvider(
      create: (context) => AppBloc(),
      child: MaterialApp(
        title: 'Brain Training',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        home: const MainNavigation(),
      ),
    );
  }
}
