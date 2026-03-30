import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:motivatinal_app/core/services/hive_service.dart';
import 'package:motivatinal_app/core/services/notification_service.dart';
import 'package:motivatinal_app/core/services/background_task_service.dart';
import 'package:motivatinal_app/core/theme/modern_app_theme.dart';
import 'package:motivatinal_app/core/providers/theme_provider.dart';
import 'package:motivatinal_app/features/goals/presentation/providers/goals_provider.dart';
import 'package:motivatinal_app/presentation/screens/splash_screen.dart';
import 'package:motivatinal_app/features/home/presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive for local storage
  await HiveService.init();

  // Initialize notifications
  await NotificationService.init();

  // Initialize background tasks for real notifications
  await BackgroundTaskService.scheduleBackgroundTasks();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => GoalsProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Motivate',
            theme: AppTheme.lightTheme(),
            darkTheme: AppTheme.darkTheme(),
            themeMode: themeProvider.themeMode,
            home: const SplashScreen(),
            routes: {
              '/home': (context) => const HomePage(),
            },
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
