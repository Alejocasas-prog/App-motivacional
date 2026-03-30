import 'dart:math';
import 'package:motivatinal_app/features/goals/domain/goal.dart';

class MotivationalPhrase {
  final String text;
  final GoalCategory category;

  MotivationalPhrase({required this.text, required this.category});
}

class MotivationalPhrases {
  static final Map<GoalCategory, List<String>> _phrases = {
    GoalCategory.discipline: [
      "🔥 La disciplina es el puente entre tus metas y la realidad.",
      "💪 Cada pequeña acción de hoy construye tu futuro.",
      "⏭️ El éxito no llega a quienes lo esperan, sino a quienes se levantan.",
      "🎯 Tu consistencia es tu superpower.",
      "🌟 La disciplina no es castigo, es libertad.",
      "✨ Hoy es el día perfecto para demostrar de qué estás hecho.",
      "🚀 Avanza sin parar. Cada paso cuenta.",
      "💎 La excelencia es un hábito, no un destino.",
      "🔱 Tu futuro te agradecerá por lo que hagas hoy.",
      "⚡ La voluntad es la llave que abre todas las puertas.",
    ],
    GoalCategory.study: [
      "📚 Aprender es invertir en tu mejor versión.",
      "🧠 Tu mente es tu mayor activo. Nutriéndola cada día.",
      "🎓 El conocimiento es poder. ¡A por más!",
      "✏️ Cada página que lees es un paso hacia la maestría.",
      "💡 Las preguntas que haces hoy dan respuestas mañana.",
      "🔬 La curiosidad es la gasolina del aprendizaje.",
      "📖 Hoy aprendes, mañana enseñas.",
      "🏆 Ser estudiante de la vida es ser ganador.",
      "🌱 Tu crecimiento intelectual no tiene límites.",
      "🎯 El conocimiento sumado a la acción = éxito.",
    ],
    GoalCategory.focus: [
      "🎯 Tu atención es tu oro. Gástala sabiamente.",
      "🔒 Mantén el enfoque. Distracciones afuera.",
      "🧠 Un objetivo a la vez. Eso es maestría.",
      "👁️ Tu enfoque determina tu destino.",
      "⚙️ Minutos de concentración = horas de resultados.",
      "🚀 Enfoque profundo es la nueva superpotencia.",
      "💫 Cuando te enfocas, lo imposible se vuelve posible.",
      "🎪 Elimina el ruido. Amplifca lo que importa.",
      "🔧 La concentración es un músculo. Entrénalo.",
      "🌌 tu mente un universo de posibilidades.",
    ],
    GoalCategory.success: [
      "🏆 El éxito empieza con la decisión de comenzar.",
      "⭐ Hoy siembras las semillas del éxito futuro.",
      "👑 Eres capaz de lograr más de lo que imaginas.",
      "🎊 Cada logro pequeño es una victoria.",
      "🌟 Tu éxito inspira a otros a vencer.",
      "💰 El dinero sigue al valor que creas.",
      "🔝 La cima solo es para quienes no se rinden.",
      "🎯 Define tu éxito y trabaja para alcanzarlo.",
      "✨ El fracaso es solo retroalimentación hacia el éxito.",
      "🚀 Tu mejor versión está esperando a que avances.",
    ],
    GoalCategory.health: [
      "💪 Tu cuerpo merece el esfuerzo que inviertes.",
      "🏃 Movimiento es medicina.",
      "🥇 Cuidarte a ti mismo es acto de amor.",
      "❤️ Un cuerpo sano = una mente brillante.",
      "🌿 Tu salud es tu mayor riqueza.",
      "⚡ Más energía en cada movimiento.",
      "🎯 Pequeños cambios, grandes transformaciones.",
      "💚 Tu bienestar es prioridad número uno.",
      "🔥 Entrenamiento hoy, logros mañana.",
      "🌟 Respeta tu cuerpo, celebra tu fuerza.",
    ],
    GoalCategory.personal: [
      "🌟 Tú tienes este poder dentro de ti.",
      "💎 Crece a tu ritmo. No hay prisa.",
      "🌱 Cada día es una nueva oportunidad de ser mejor.",
      "✨ Tu potencial es infinito.",
      "🎁 Hoy es un regalo. Vívelo plenamente.",
      "🚀 Eres el arquitecto de tu propio destino.",
      "💫 Cree en ti, el mundo necesita tu luz.",
      "🔥 Tu voz importa. Tu acción importa.",
      "👑 Eres más fuerte de lo que crees.",
      "🌈 Tu viaje es único. Disfruta cada paso.",
    ],
  };

  static final Random _random = Random();

  /// Get a random phrase
  static String getRandomPhrase() {
    final allPhrases = _phrases.values.expand((list) => list).toList();
    return allPhrases[_random.nextInt(allPhrases.length)];
  }

  /// Get a random phrase for a specific category
  static String getPhraseByCategoryString(GoalCategory category) {
    final phrases = _phrases[category] ?? [];
    if (phrases.isEmpty) return getRandomPhrase();
    return phrases[_random.nextInt(phrases.length)];
  }

  /// Get a motivational message with goal title
  static String getMotivationalMessage(
    String goalTitle,
    GoalCategory category,
  ) {
    final phrase = getPhraseByCategoryString(category);
    return "$phrase\n\n🎯 Es momento de: $goalTitle";
  }

  /// Get greeting message based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "🌅 Buenos días, campeón. Hoy es tu día.";
    } else if (hour < 18) {
      return "☀️ ¡Sigue adelante! La tarde está de tu lado.";
    } else {
      return "🌙 Buenas noches. Reflexiona y prepárate para mañana.";
    }
  }

  /// Get all phrases for a category
  static List<String> getPhrasesForCategory(GoalCategory category) {
    return _phrases[category] ?? [];
  }

  /// Get statistics message
  static String getStatisticsMessage(int streak, int total) {
    if (streak == 0) {
      return "🚀 ¡Es hora de comenzar tu racha!";
    } else if (streak < 7) {
      return "🔥 Racha de $streak días. ¡Vamos por más!";
    } else if (streak < 30) {
      return "💪 ¡$streak días! Eres increíble.";
    } else if (streak < 100) {
      return "👑 ¡$streak días de consistencia! Eres una máquina.";
    } else {
      return "⭐ ¡$streak días! Eres una leyenda.";
    }
  }
}
