import 'package:workmanager/workmanager.dart';
import 'package:motivatinal_app/core/services/notification_service.dart';
import 'package:motivatinal_app/core/services/hive_service.dart';
import 'package:motivatinal_app/core/services/dynamic_motivation_service.dart';
import 'package:motivatinal_app/features/goals/domain/goal.dart';

/// Función callback que se ejecuta en background
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      if (task == 'check_goals_notification') {
        await _processNotifications();
      }
      return true;
    } catch (e) {
      print('Error en background task: $e');
      return false;
    }
  });
}

Future<void> _processNotifications() async {
  try {
    // Obtener todos los objetivos activos
    final goals = HiveService.getActiveGoals();

    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    // Verificar cada objetivo
    for (final goal in goals) {
      // Verificar si es hora de notificar
      for (final notificationTime in goal.notificationTimes) {
        // Permitir un margen de 2 minutos
        if (_isTimeInRange(currentTime, notificationTime)) {
          // Generar mensaje dinámico
          final message =
              DynamicMotivationService.generateTimeBasedMessage(goal.category);

          // Enviar notificación
          await NotificationService.showNotification(
            id: goal.id.hashCode,
            title: goal.title,
            body: message,
            payload: goal.id,
          );
        }
      }
    }
  } catch (e) {
    print('Error procesando notificaciones: $e');
  }
}

bool _isTimeInRange(String currentTime, String targetTime) {
  try {
    final current = currentTime.split(':');
    final target = targetTime.split(':');

    final currentMinutes =
        int.parse(current[0]) * 60 + int.parse(current[1]);
    final targetMinutes = int.parse(target[0]) * 60 + int.parse(target[1]);

    // Margin de 2 minutos
    return (currentMinutes - targetMinutes).abs() <= 2;
  } catch (e) {
    return false;
  }
}

class BackgroundTaskService {
  static const String checkGoalsTaskId = 'check_goals_notification';

  /// Inicializar workmanager
  static Future<void> init() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
  }

  /// Programar tareas periódicas de notificaciones
  static Future<void> scheduleBackgroundTasks() async {
    // Ejecutar cada 15 minutos
    await Workmanager().registerPeriodicTask(
      checkGoalsTaskId,
      checkGoalsTaskId,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(
        networkType: NetworkType.not_required,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
      backoffPolicy: BackoffPolicy.exponential,
      initialDelay: const Duration(minutes: 1),
    );
  }

  /// Cancelar todas las tareas
  static Future<void> cancelBackgroundTasks() async {
    await Workmanager().cancelByUniqueName(checkGoalsTaskId);
  }

  /// Cancelar una tarea específica
  static Future<void> cancelTask(String taskId) async {
    await Workmanager().cancelByUniqueName(taskId);
  }
}
