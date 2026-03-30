import 'package:hive/hive.dart';

part 'goal.g.dart';

enum GoalFrequency { daily, weekly, custom }

enum GoalCategory { discipline, study, focus, success, health, personal }

@HiveType(typeId: 0)
class Goal extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  late GoalFrequency frequency;

  @HiveField(4)
  late List<String> notificationTimes; // Format: "HH:mm"

  @HiveField(5)
  late GoalCategory category;

  @HiveField(6)
  late DateTime createdAt;

  @HiveField(7)
  late bool isActive;

  @HiveField(8)
  int completionCount = 0;

  @HiveField(9)
  int currentStreak = 0;

  @HiveField(10)
  late DateTime? lastCompletedAt;

  @HiveField(11)
  List<String> completedDates = []; // Format: "yyyy-MM-dd"

  Goal({
    required this.id,
    required this.title,
    this.description,
    required this.frequency,
    required this.notificationTimes,
    required this.category,
    required this.createdAt,
    this.isActive = true,
    this.completionCount = 0,
    this.currentStreak = 0,
    this.lastCompletedAt,
    this.completedDates = const [],
  });

  // Mark goal as completed for today
  void markAsCompleted() {
    final today = DateTime.now().toString().split(' ')[0]; // "yyyy-MM-dd"

    if (!completedDates.contains(today)) {
      completedDates.add(today);
      completionCount++;
      lastCompletedAt = DateTime.now();

      // Update streak
      final yesterday = DateTime.now()
          .subtract(const Duration(days: 1))
          .toString()
          .split(' ')[0];

      if (completedDates.contains(yesterday)) {
        currentStreak++;
      } else {
        currentStreak = 1;
      }

      save(); // Save changes to Hive
    }
  }

  // Check if completed today
  bool isCompletedToday() {
    final today = DateTime.now().toString().split(' ')[0];
    return completedDates.contains(today);
  }

  // Get completion percentage
  double getCompletionPercentage() {
    if (completedDates.isEmpty) return 0;
    final daysSinceCreation = DateTime.now().difference(createdAt).inDays + 1;
    return (completionCount / daysSinceCreation).clamp(0, 1);
  }
}
