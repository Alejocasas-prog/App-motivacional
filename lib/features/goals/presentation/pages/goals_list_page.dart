import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:motivatinal_app/common/widgets/goal_card.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';
import 'package:motivatinal_app/features/goals/presentation/providers/goals_provider.dart';
import 'package:motivatinal_app/features/goals/presentation/pages/add_goal_page.dart';

class GoalsListPage extends StatefulWidget {
  const GoalsListPage({Key? key}) : super(key: key);

  @override
  State<GoalsListPage> createState() => _GoalsListPageState();
}

class _GoalsListPageState extends State<GoalsListPage> {
  GoalCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Objetivos'), elevation: 0),
      body: Consumer<GoalsProvider>(
        builder: (context, goalsProvider, child) {
          final allGoals = goalsProvider.goals;

          // Filter goals by category if selected
          final filteredGoals = selectedCategory == null
              ? allGoals
              : allGoals
                    .where((goal) => goal.category == selectedCategory)
                    .toList();

          return Column(
            children: [
              // Category filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // "All" chip
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: const Text('Todos'),
                        selected: selectedCategory == null,
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = null;
                          });
                        },
                      ),
                    ),
                    // Category chips
                    ...GoalCategory.values.map((category) {
                      String label;
                      switch (category) {
                        case GoalCategory.discipline:
                          label = 'Disciplina';
                          break;
                        case GoalCategory.study:
                          label = 'Estudio';
                          break;
                        case GoalCategory.focus:
                          label = 'Enfoque';
                          break;
                        case GoalCategory.success:
                          label = 'Éxito';
                          break;
                        case GoalCategory.health:
                          label = 'Salud';
                          break;
                        case GoalCategory.personal:
                          label = 'Personal';
                          break;
                      }

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(label),
                          selected: selectedCategory == category,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategory = selected ? category : null;
                            });
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
              // Goals list
              Expanded(
                child: filteredGoals.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.list_bullet,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No hay objetivos',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              selectedCategory == null
                                  ? 'Crea tu primer objetivo'
                                  : 'No hay objetivos en esta categoría',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredGoals.length,
                        itemBuilder: (context, index) {
                          final goal = filteredGoals[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: GoalCard(
                              goal: goal,
                              onTap: () {
                                // Navigate to goal details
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
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        AddGoalPage(goal: goal),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const AddGoalPage()));
        },
        icon: const Icon(CupertinoIcons.add),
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
