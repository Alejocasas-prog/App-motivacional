import 'package:hive_flutter/hive_flutter.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';

class HiveService {
  static const String goalsBoxName = 'goals';
  static const String settingsBoxName = 'settings';

  // Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(GoalAdapter());
    Hive.registerAdapter(GoalFrequencyAdapter());
    Hive.registerAdapter(GoalCategoryAdapter());

    // Open boxes
    await Hive.openBox<Goal>(goalsBoxName);
    await Hive.openBox(settingsBoxName);
  }

  // Goals operations
  static Future<void> addGoal(Goal goal) async {
    final box = Hive.box<Goal>(goalsBoxName);
    await box.put(goal.id, goal);
  }

  static Future<void> updateGoal(Goal goal) async {
    await goal.save();
  }

  static Future<void> deleteGoal(String goalId) async {
    final box = Hive.box<Goal>(goalsBoxName);
    await box.delete(goalId);
  }

  static List<Goal> getAllGoals() {
    final box = Hive.box<Goal>(goalsBoxName);
    return box.values.toList();
  }

  static Goal? getGoal(String goalId) {
    final box = Hive.box<Goal>(goalsBoxName);
    return box.get(goalId);
  }

  static List<Goal> getActiveGoals() {
    final box = Hive.box<Goal>(goalsBoxName);
    return box.values.where((goal) => goal.isActive).toList();
  }

  // Settings operations
  static Future<void> setSetting(String key, dynamic value) async {
    final box = Hive.box(settingsBoxName);
    await box.put(key, value);
  }

  static dynamic getSetting(String key, [dynamic defaultValue]) {
    final box = Hive.box(settingsBoxName);
    return box.get(key, defaultValue: defaultValue);
  }

  static Future<void> deleteSetting(String key) async {
    final box = Hive.box(settingsBoxName);
    await box.delete(key);
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await Hive.deleteBoxFromDisk(goalsBoxName);
    await Hive.deleteBoxFromDisk(settingsBoxName);
  }
}
