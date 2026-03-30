import 'dart:math';
import 'package:motivatinal_app/features/goals/domain/goal.dart';

class DynamicMotivationService {
  static final _random = Random();

  /// Templates de frases por categoría que se combinan dinámicamente
  static final Map<GoalCategory, Map<String, List<String>>> _templates = {
    GoalCategory.study: {
      'opening': [
        'Es momento de expandir tu conocimiento',
        'Tu mente está lista para aprender',
        'Dedica estos minutos al crecimiento intelectual',
        'Invierte en tu educación ahora',
      ],
      'middle': [
        'concentración total',
        'aprendizaje profundo',
        'dominio del tema',
        'comprensión genuina',
      ],
      'closing': [
        'Te acercas a la maestría',
        'Cada lección te fortalece',
        'Tu futuro yo estará agradecido',
        'Sigues construyendo excelencia',
      ],
    },
    GoalCategory.discipline: {
      'opening': [
        'La disciplina te define',
        'Es hora de demostrar tu compromiso',
        'Tu determinación es tu mayor fuerza',
        'Actúa sin excusas',
      ],
      'middle': [
        'consistencia diaria',
        'rigor y excelencia',
        'compromiso inquebrantable',
        'acción decisiva',
      ],
      'closing': [
        'La disciplina siempre gana',
        'Te estás transformando',
        'Esto construye tu carácter',
        'Cada acción importa',
      ],
    },
    GoalCategory.focus: {
      'opening': [
        'Tu atención es tu superpotencia',
        'Enfócate en lo que importa',
        'Elimina distracciones, actúa',
        'Dedica estas horas a lo esencial',
      ],
      'middle': [
        'concentración absoluta',
        'claridad mental',
        'profundo enfoque',
        'productividad real',
      ],
      'closing': [
        'El enfoque profundo produce resultados',
        'Tu trabajo es valioso',
        'Esto multiplica tu impacto',
        'Avanzas significativamente',
      ],
    },
    GoalCategory.success: {
      'opening': [
        'El éxito espera a los que actúan',
        'Construye tu éxito pieza a pieza',
        'Hoy acercas tus sueños',
        'La acción constante genera éxito',
      ],
      'middle': [
        'progreso tangible',
        'victorias consecutivas',
        'logros significativos',
        'momentum ganador',
      ],
      'closing': [
        'Tu éxito es inevitable',
        'Las piezas encajan perfectamente',
        'Mereces esto y más',
        'Sigues en el camino correcto',
      ],
    },
    GoalCategory.health: {
      'opening': [
        'Tu cuerpo es tu templo',
        'Cuida tu salud con amor',
        'Movimiento es medicina',
        'Tu bienestar es prioridad',
      ],
      'middle': [
        'fuerza y vitalidad',
        'energía renovada',
        'salud integral',
        'bienestar total',
      ],
      'closing': [
        'Tu cuerpo te agradece',
        'Inviertes en ti mismo',
        'La salud es la mejor riqueza',
        'Siéntete vivo y fuerte',
      ],
    },
    GoalCategory.personal: {
      'opening': [
        'Tu crecimiento personal es importante',
        'Trabaja en ser mejor cada día',
        'Descubre tu potencial',
        'Evoluciona constantemente',
      ],
      'middle': [
        'autodescubrimiento',
        'transformación personal',
        'crecimiento integral',
        'mejora continua',
      ],
      'closing': [
        'Tu mejor versión emerge',
        'Sigues evolucionando',
        'Eres más fuerte que ayer',
        'Tu jornada es fascinante',
      ],
    },
  };

  /// Generar frase motivacional dinámica basada en categoría y hora
  static String generateMotivationalMessage(GoalCategory category) {
    final templates = _templates[category];
    if (templates == null) return getDefaultMessage();

    final opening =
        templates['opening']?[_random.nextInt(templates['opening']!.length)] ??
        '';
    final middle =
        templates['middle']?[_random.nextInt(templates['middle']!.length)] ??
        '';
    final closing =
        templates['closing']?[_random.nextInt(templates['closing']!.length)] ??
        '';

    return '$opening con $middle. $closing.';
  }

  /// Generar mensaje personalizado con hora del día
  static String generateTimeBasedMessage(GoalCategory category) {
    final hour = DateTime.now().hour;
    final timeContext = _getTimeContext(hour);
    final baseMessage = generateMotivationalMessage(category);

    return '$timeContext. $baseMessage';
  }

  /// Obtener contexto según hora del día
  static String _getTimeContext(int hour) {
    if (hour < 6) {
      return 'Madrugador, tu determinación es admirable';
    } else if (hour < 12) {
      return 'Buenos días, es tu momento de brillar';
    } else if (hour < 17) {
      return 'Tarde de oportunidades, aprovéchala';
    } else if (hour < 21) {
      return 'Atardecer productivo, sigue adelante';
    } else {
      return 'Noche de trabajo, tu dedicación inspira';
    }
  }

  /// Generar frase de saludo inteligente
  static String generateGreeting() {
    final hour = DateTime.now().hour;
    final greetings = hour < 12
        ? [
            'Buenos días. Hoy es oportunidad',
            'Mañana nueva, energía renovada',
            'Comienza de forma intencional',
          ]
        : hour < 18
        ? [
            'Tarde en marcha, sigue el ritmo',
            'Aprovecha cada momento',
            'Impulso creciente para hoy',
          ]
        : [
            'Noche de reflexión y acción',
            'Cierra fuerte, planifica mañana',
            'Tu trabajo es valioso siempre',
          ];

    return greetings[_random.nextInt(greetings.length)];
  }

  /// Generar mensaje estadístico adaptativo
  static String generateStreakMessage(int streak, int total) {
    if (streak == 0) {
      return 'Comienza hoy tu racha ganadora';
    }

    final streakMessages = [
      'consistencia excepcional',
      'dedicación inquebrantable',
      'racha imparable',
      'momentum ganador',
    ];

    final dayWord = streak == 1 ? 'día' : 'días';
    final message = streakMessages[_random.nextInt(streakMessages.length)];

    return 'Llevas $streak $dayWord de $message. Sigue así.';
  }

  /// Generar mensaje de completación
  static String generateCompletionMessage(String goalTitle) {
    final completions = [
      'Excelente decisión completar',
      'Tu disciplina se nota en',
      'Éxito confirmado en',
      'Progreso real con',
    ];

    final completion = completions[_random.nextInt(completions.length)];
    return '$completion "$goalTitle". Mantén el ritmo.';
  }

  /// Mensaje por defecto
  static String getDefaultMessage() {
    const messages = [
      'Actúa ahora, agradece después',
      'Tu consistencia es tu poder',
      'Hoy construyes mañana',
      'Pequeñas acciones, grandes resultados',
      'Eres más fuerte de lo que crees',
    ];
    return messages[_random.nextInt(messages.length)];
  }

  /// Generar frase para notificación con goal específico
  static String generateNotificationMessage(
    String goalTitle,
    GoalCategory category,
  ) {
    final baseMessage = generateMotivationalMessage(category);
    return 'Momento de trabajar en "$goalTitle".';
  }

  /// Lista de micro-motivaciones para momentos aleatorios
  static String getMicroMotivation() {
    const microMotivations = [
      'Tu compromiso es admirable',
      'Cada paso cuenta',
      'Persiste sin rendirte',
      'Eres capaz de más',
      'La consistencia gana siempre',
      'Tu trabajo vale',
      'Sigue adelante con seguridad',
      'Eres prioridad para ti',
      'Mejora incremental es progreso',
      'Tu determinación es real',
    ];
    return microMotivations[_random.nextInt(microMotivations.length)];
  }
}
