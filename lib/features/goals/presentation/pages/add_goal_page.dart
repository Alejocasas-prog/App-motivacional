import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';
import 'package:motivatinal_app/features/goals/presentation/providers/goals_provider.dart';

class AddGoalPage extends StatefulWidget {
  final Goal? goal;

  const AddGoalPage({Key? key, this.goal}) : super(key: key);

  @override
  State<AddGoalPage> createState() => _AddGoalPageState();
}

class _AddGoalPageState extends State<AddGoalPage> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late GoalFrequency _frequency;
  late GoalCategory _category;
  late List<String> _notificationTimes;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.goal?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.goal?.description ?? '',
    );
    _frequency = widget.goal?.frequency ?? GoalFrequency.daily;
    _category = widget.goal?.category ?? GoalCategory.personal;
    _notificationTimes = List.from(widget.goal?.notificationTimes ?? ['09:00']);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.goal != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Objetivo' : 'Nuevo Objetivo'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title field
            Text(
              'Título del objetivo',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Ej: Estudiar programación',
                filled: true,
              ),
              maxLength: 60,
            ),
            const SizedBox(height: 24),

            // Description field
            Text(
              'Descripción (opcional)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                hintText: 'Agregar detalles sobre tu objetivo...',
                filled: true,
              ),
              maxLines: 3,
              maxLength: 200,
            ),
            const SizedBox(height: 24),

            // Category selection
            Text('Categoría', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<GoalCategory>(
                  value: _category,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: GoalCategory.values.map((category) {
                    String label;
                    switch (category) {
                      case GoalCategory.discipline:
                        label = '💪 Disciplina';
                        break;
                      case GoalCategory.study:
                        label = '📚 Estudio';
                        break;
                      case GoalCategory.focus:
                        label = '🎯 Enfoque';
                        break;
                      case GoalCategory.success:
                        label = '🏆 Éxito';
                        break;
                      case GoalCategory.health:
                        label = '❤️ Salud';
                        break;
                      case GoalCategory.personal:
                        label = '✨ Personal';
                        break;
                    }
                    return DropdownMenuItem<GoalCategory>(
                      value: category,
                      child: Text(label),
                    );
                  }).toList(),
                  onChanged: (category) {
                    if (category != null) {
                      setState(() {
                        _category = category;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Frequency selection
            Text('Frecuencia', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<GoalFrequency>(
                  value: _frequency,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: GoalFrequency.values.map((frequency) {
                    String label;
                    switch (frequency) {
                      case GoalFrequency.daily:
                        label = 'Diaria';
                        break;
                      case GoalFrequency.weekly:
                        label = 'Semanal';
                        break;
                      case GoalFrequency.custom:
                        label = 'Personalizada';
                        break;
                    }
                    return DropdownMenuItem<GoalFrequency>(
                      value: frequency,
                      child: Text(label),
                    );
                  }).toList(),
                  onChanged: (frequency) {
                    if (frequency != null) {
                      setState(() {
                        _frequency = frequency;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Notification times
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Horarios de notificación',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  icon: const Icon(CupertinoIcons.add),
                  onPressed: () {
                    setState(() {
                      _notificationTimes.add('09:00');
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._notificationTimes.asMap().entries.map((entry) {
              final index = entry.key;
              final time = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: ListTile(
                          leading: const Icon(CupertinoIcons.clock),
                          title: Text(time),
                          onTap: () async {
                            final selected = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay(
                                hour: int.parse(time.split(':')[0]),
                                minute: int.parse(time.split(':')[1]),
                              ),
                            );
                            if (selected != null) {
                              setState(() {
                                _notificationTimes[index] =
                                    '${selected.hour.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')}';
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    if (_notificationTimes.length > 1)
                      IconButton(
                        icon: const Icon(CupertinoIcons.trash),
                        onPressed: () {
                          setState(() {
                            _notificationTimes.removeAt(index);
                          });
                        },
                      ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 48),

            // Save button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saveGoal,
                icon: const Icon(CupertinoIcons.check_mark),
                label: Text(isEditing ? 'Actualizar' : 'Crear'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveGoal() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('El título es requerido')));
      return;
    }

    final goalsProvider = context.read<GoalsProvider>();

    try {
      if (widget.goal != null) {
        // Update existing goal
        await goalsProvider.updateGoal(
          goalId: widget.goal!.id,
          title: _titleController.text,
          description: _descriptionController.text,
          frequency: _frequency,
          notificationTimes: _notificationTimes,
          category: _category,
        );
      } else {
        // Create new goal
        await goalsProvider.addGoal(
          title: _titleController.text,
          description: _descriptionController.text,
          frequency: _frequency,
          notificationTimes: _notificationTimes,
          category: _category,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.goal != null
                  ? 'Objetivo actualizado'
                  : 'Objetivo creado exitosamente',
            ),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }
}
