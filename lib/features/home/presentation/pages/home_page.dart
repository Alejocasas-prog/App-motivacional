import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:motivatinal_app/common/widgets/goal_card.dart';
import 'package:motivatinal_app/common/widgets/motivational_banner.dart';
import 'package:motivatinal_app/common/widgets/stat_card.dart';
import 'package:motivatinal_app/core/constants/motivational_phrases.dart';
import 'package:motivatinal_app/core/theme/app_theme.dart';
import 'package:motivatinal_app/features/goals/presentation/providers/goals_provider.dart';
import 'package:motivatinal_app/features/goals/presentation/pages/add_goal_page.dart';
import 'package:motivatinal_app/features/goals/presentation/pages/goals_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load goals when page initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GoalsProvider>().loadGoals();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Motivación'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: Consumer<GoalsProvider>(
        builder: (context, goalsProvider, child) {
          final completedTodayCount = goalsProvider.completedTodayCount;
          final completionPercentage = goalsProvider.completionPercentage;
          final todayGoals = goalsProvider.activeGoals;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Motivational banner
                MotivationalBanner(
                  title: MotivationalPhrases.getGreeting(),
                  subtitle: completionPercentage > 0
                      ? 'Ya completaste ${(completionPercentage * 100).toStringAsFixed(0)}% de tus objetivos de hoy'
                      : 'Comenzar es el primer paso hacia el éxito',
                  gradientColors: AppColors.primaryGradient,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(MotivationalPhrases.getRandomPhrase()),
                        duration: const Duration(seconds: 3),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Statistics
                Text('Hoy', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Row(
                  children: [
                    StatCard(
                      label: 'Completados',
                      value: '$completedTodayCount/${goalsProvider.totalGoals}',
                      icon: Icons.check_circle,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 12),
                    StatCard(
                      label: 'Activos',
                      value: '${goalsProvider.activeGoals.length}',
                      icon: Icons.emoji_events,
                      color: const Color(0xFF6366F1),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Today's goals
                if (todayGoals.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Objetivos de hoy',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const GoalsListPage(),
                            ),
                          );
                        },
                        child: const Text('Ver todos'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...todayGoals
                      .take(3)
                      .map(
                        (goal) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GoalCard(
                            goal: goal,
                            onTap: () {
                              // Show goal details
                            },
                            onComplete: () {
                              goalsProvider.completeGoal(goal.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '¡Excelente! ${goal.title} completado',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            onDelete: () {
                              _showDeleteDialog(context, goal.title, () {
                                goalsProvider.deleteGoal(goal.id);
                              });
                            },
                            onEdit: () {
                              // Navigate to edit goal
                            },
                          ),
                        ),
                      ),
                ] else ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.task_alt,
                              size: 48,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No tienes objetivos aún',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Crea tu primer objetivo y comienza tu transformación',
                              style: Theme.of(context).textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // Motivational quote
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '💡 Frase del día',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          MotivationalPhrases.getRandomPhrase(),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontStyle: FontStyle.italic,
                                height: 1.6,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const AddGoalPage()));
        },
        icon: const Icon(Icons.add),
        label: const Text('Nuevo Objetivo'),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    String goalTitle,
    VoidCallback onConfirm,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar objetivo'),
        content: Text('¿Deseas eliminar "$goalTitle"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
