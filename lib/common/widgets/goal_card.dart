import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';

class GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onTap;
  final VoidCallback onComplete;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const GoalCard({
    Key? key,
    required this.goal,
    required this.onTap,
    required this.onComplete,
    required this.onDelete,
    required this.onEdit,
  }) : super(key: key);

  Color _getCategoryColor(GoalCategory category) {
    switch (category) {
      case GoalCategory.discipline:
        return const Color(0xFF6366F1); // Indigo
      case GoalCategory.study:
        return const Color(0xFF3B82F6); // Blue
      case GoalCategory.focus:
        return const Color(0xFF8B5CF6); // Purple
      case GoalCategory.success:
        return const Color(0xFFFBBF24); // Amber
      case GoalCategory.health:
        return const Color(0xFF10B981); // Emerald
      case GoalCategory.personal:
        return const Color(0xFFEC4899); // Pink
    }
  }

  String _getCategoryLabel(GoalCategory category) {
    switch (category) {
      case GoalCategory.discipline:
        return '💪 Disciplina';
      case GoalCategory.study:
        return '📚 Estudio';
      case GoalCategory.focus:
        return '🎯 Enfoque';
      case GoalCategory.success:
        return '🏆 Éxito';
      case GoalCategory.health:
        return '❤️ Salud';
      case GoalCategory.personal:
        return '✨ Personal';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categoryColor = _getCategoryColor(goal.category);
    final isCompletedToday = goal.isCompletedToday();

    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with category and menu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: categoryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getCategoryLabel(goal.category),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: categoryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: onEdit,
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(CupertinoIcons.pencil, size: 18),
                            SizedBox(width: 8),
                            Text('Editar'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        onTap: onDelete,
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.trash,
                              size: 18,
                              color: Colors.red,
                            ),
                            SizedBox(width: 8),
                            Text('Eliminar'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Title
              Text(
                goal.title,
                style: theme.textTheme.titleLarge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (goal.description != null && goal.description!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  goal.description!,
                  style: theme.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 12),
              // Streak and completion info
              Row(
                children: [
                  Icon(CupertinoIcons.flame, size: 18, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text(
                    '${goal.currentStreak} días',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    CupertinoIcons.check_mark,
                    size: 18,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${goal.completionCount} veces',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: goal.getCompletionPercentage(),
                  minHeight: 4,
                  backgroundColor: categoryColor.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation(categoryColor),
                ),
              ),
              const SizedBox(height: 12),
              // Completion button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: isCompletedToday ? null : onComplete,
                  icon: Icon(
                    isCompletedToday
                        ? CupertinoIcons.check_mark
                        : CupertinoIcons.circle,
                  ),
                  label: Text(
                    isCompletedToday ? '✓ Completado hoy' : 'Marcar completado',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCompletedToday
                        ? Colors.green.withOpacity(0.2)
                        : categoryColor,
                    foregroundColor: isCompletedToday
                        ? Colors.green
                        : Colors.white,
                    elevation: 0,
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
