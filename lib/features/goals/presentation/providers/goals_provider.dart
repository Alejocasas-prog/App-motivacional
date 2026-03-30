import 'package:flutter/material.dart';
import 'package:motivatinal_app/core/services/hive_service.dart';
import 'package:motivatinal_app/core/services/notification_service.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';
import 'package:uuid/uuid.dart';

class GoalsProvider extends ChangeNotifier {
  List<Goal> _goals = [];
  Goal? _selectedGoal;

  List<Goal> get goals => _goals;
  Goal? get selectedGoal => _selectedGoal;

  List<Goal> get activeGoals => _goals.where((goal) => goal.isActive).toList();

  int get totalGoals => _goals.length;

  int get completedTodayCount =>
      _goals.where((goal) => goal.isCompletedToday()).length;

  double get completionPercentage {
    if (_goals.isEmpty) return 0;
    return (completedTodayCount / _goals.length);
  }

  // Load all goals from Hive
  void loadGoals() {
    _goals = HiveService.getAllGoals();
    notifyListeners();
  }

  // Add a new goal
  Future<void> addGoal({
    required String title,
    required String description,
    required GoalFrequency frequency,
    required List<String> notificationTimes,
    required GoalCategory category,
  }) async {
    final goal = Goal(
      id: const Uuid().v4(),
      title: title,
      description: description,
      frequency: frequency,
      notificationTimes: notificationTimes,
      category: category,
      createdAt: DateTime.now(),
    );

    await HiveService.addGoal(goal);
    _goals.add(goal);

    // Schedule notifications
    await _scheduleNotifications(goal);

    notifyListeners();
  }

  // Update a goal
  Future<void> updateGoal({
    required String goalId,
    required String title,
    required String description,
    required GoalFrequency frequency,
    required List<String> notificationTimes,
    required GoalCategory category,
  }) async {
    final index = _goals.indexWhere((g) => g.id == goalId);
    if (index == -1) return;

    final goal = _goals[index];
    goal.title = title;
    goal.description = description;
    goal.frequency = frequency;
    goal.notificationTimes = notificationTimes;
    goal.category = category;

    await HiveService.updateGoal(goal);

    // Reschedule notifications
    await _scheduleNotifications(goal);

    notifyListeners();
  }

  // Delete a goal
  Future<void> deleteGoal(String goalId) async {
    _goals.removeWhere((goal) => goal.id == goalId);
    await HiveService.deleteGoal(goalId);

    // Cancel notifications
    _cancelGoalNotifications(goalId);

    notifyListeners();
  }

  // Mark goal as completed
  Future<void> completeGoal(String goalId) async {
    final goal = _goals.firstWhere((g) => g.id == goalId);
    goal.markAsCompleted();
    await HiveService.updateGoal(goal);
    notifyListeners();
  }

  // Toggle goal active status
  Future<void> toggleGoalStatus(String goalId) async {
    final goal = _goals.firstWhere((g) => g.id == goalId);
    goal.isActive = !goal.isActive;
    await HiveService.updateGoal(goal);

    if (goal.isActive) {
      await _scheduleNotifications(goal);
    } else {
      _cancelGoalNotifications(goalId);
    }

    notifyListeners();
  }

  // Select a goal
  void selectGoal(String goalId) {
    _selectedGoal = _goals.firstWhere((g) => g.id == goalId);
    notifyListeners();
  }

  // Clear selection
  void clearSelection() {
    _selectedGoal = null;
    notifyListeners();
  }

  // Schedule notifications for a goal
  Future<void> _scheduleNotifications(Goal goal) async {
    if (!goal.isActive) return;

    int notificationId = goal.id.hashCode;

    for (int i = 0; i < goal.notificationTimes.length; i++) {
      final time = goal.notificationTimes[i];
      await NotificationService.scheduleNotification(
        id: notificationId + i,
        title: goal.title,
        body: _generateNotificationBody(goal),
        time: time,
        payload: goal.id,
      );
    }
  }

  // Cancel notifications for a goal
  void _cancelGoalNotifications(String goalId) {
    int baseId = goalId.hashCode;
    // Cancel up to 10 notifications per goal (multiple times)
    for (int i = 0; i < 10; i++) {
      NotificationService.cancelNotification(baseId + i);
    }
  }

  // Generate notification body
  String _generateNotificationBody(Goal goal) {
    // This would be more sophisticated in production
    return "Es momento de trabajar en: ${goal.title}";
  }

  // Get goals by category
  List<Goal> getGoalsByCategory(GoalCategory category) {
    return _goals.where((goal) => goal.category == category).toList();
  }

  // Get statistics
  Map<String, dynamic> getStatistics() {
    return {
      'totalGoals': totalGoals,
      'activeGoals': activeGoals.length,
      'completedToday': completedTodayCount,
      'completionPercentage': completionPercentage,
      'totalCompletions': _goals.fold<int>(
        0,
        (sum, goal) => sum + goal.completionCount,
      ),
      'highestStreak': _goals.fold<int>(
        0,
        (max, goal) => goal.currentStreak > max ? goal.currentStreak : max,
      ),
    };
  }
}
