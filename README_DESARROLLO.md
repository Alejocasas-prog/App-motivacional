# 🚀 Mi Motivación - App Flutter

Una aplicación móvil moderna y motivadora diseñada para ayudarte a cumplir tus objetivos personales mediante notificaciones inteligentes, frases motivacionales dinámicas y seguimiento de metas.

## ✨ Características Principales

### 🎯 Sistema de Objetivos

- **Crear objetivos personalizados** con título, descripción y categoría
- **6 categorías** disponibles: Disciplina, Estudio, Enfoque, Éxito, Salud y Personal
- **Frecuencia configurable**: Diaria, Semanal o Personalizada
- **Múltiples notificaciones** por objetivo a diferentes horarios
- **Estadísticas de seguimiento**: Racha de días, completaciones y porcentaje de cumplimiento

### 🔔 Notificaciones Inteligentes

- Notificaciones locales programadas automáticamente
- Mensajes motivacionales dinámicos según la categoría del objetivo
- Vibración y sonido personalizados
- Soporte para Android e iOS

### 💪 Frases Motivacionales

- **+60 frases** categorizadas por tipo de objetivo
- Frases adaptadas a cada categoría (disciplina, estudio, etc.)
- Generación aleatoria de mensajes
- Mensajes de saludo según la hora del día
- Estadísticas personalizadas de racha

### 🎨 Interfaz Moderna

- Diseño minimalista y limpio basado en **Material 3**
- **Color gradients** atractivos y modernos
- **Animaciones suaves** para transiciones
- **Modo claro y oscuro** con persistencia
- Paleta de colores profesional: Índigo, Esmeralda, Ámbar

### 💾 Persistencia de Datos

- Almacenamiento local con **Hive**
- Guardado automático de objetivos
- Recuperación de datos al cerrar/abrir la app
- Sin conexión a internet requerida

### 📊 Estadísticas y Analytics

- Contador de objetivos completados hoy
- Racha de días consecutivos (streak)
- Porcentaje de cumplimiento general
- Total de completaciones
- Racha más alta

## 🏗️ Arquitectura

La aplicación sigue una arquitectura limpia y escalable:

```
lib/
├── core/
│   ├── constants/
│   │   └── motivational_phrases.dart    # Frases motivacionales
│   ├── theme/
│   │   └── app_theme.dart              # Temas y colores
│   ├── services/
│   │   ├── hive_service.dart           # Servicio de almacenamiento
│   │   └── notification_service.dart   # Servicio de notificaciones
│   └── providers/
│       └── theme_provider.dart         # Provider de tema
├── features/
│   ├── home/
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart      # Pantalla principal
│   ├── goals/
│   │   ├── domain/
│   │   │   └── goal.dart               # Modelo de datos
│   │   ├── presentation/
│   │   │   ├── providers/
│   │   │   │   └── goals_provider.dart # State management
│   │   │   └── pages/
│   │   │       ├── add_goal_page.dart      # Crear/editar objetivo
│   │   │       └── goals_list_page.dart    # Lista de objetivos
│   └── settings/
│       └── presentation/
│           └── pages/
│               └── settings_page.dart  # Configuración
├── common/
│   └── widgets/
│       ├── goal_card.dart              # Widget de tarjeta de objetivo
│       ├── stat_card.dart              # Widget de estadísticas
│       └── motivational_banner.dart    # Banner motivacional
└── main.dart                           # Entrada de la aplicación
```

## 🛠️ Tecnologías Utilizadas

- **Flutter** 3.11.4+
- **Dart** 3.11.4+
- **Provider** 6.1.0 - State Management
- **Hive** 2.2.3 - Base de datos local
- **flutter_local_notifications** 16.3.0 - Notificaciones
- **timezone** 0.9.2 - Zona horaria para notificaciones
- **intl** 0.19.0 - Internacionalización
- **uuid** 4.0.0 - Generación de IDs únicos

## 📦 Instalación y Ejecución

### Requisitos Previos

- Flutter SDK (v3.11.4 o superior)
- Dart SDK
- Un dispositivo físico o emulador (Android/iOS)

### Pasos de Instalación

1. **Clonar o descargar el proyecto**

```bash
cd motivatinal_app
```

2. **Instalar dependencias**

```bash
flutter pub get
```

3. **Generar código Hive** (generadores de código)

```bash
flutter pub run build_runner build
```

4. **Ejecutar la aplicación**

Para Android:

```bash
flutter run
```

Para iOS (Mac requerido):

```bash
flutter run -d ios
```

Para un dispositivo específico:

```bash
flutter run -d <device_id>
```

Para listar dispositivos disponibles:

```bash
flutter devices
```

5. **Build para producción**

APK (Android):

```bash
flutter build apk --release
```

App Bundle (Google Play):

```bash
flutter build appbundle --release
```

iOS:

```bash
flutter build ios --release
```

## 📱 Guía de Uso

### Crear un Objetivo

1. Presiona el botón flotante "+" en la pantalla principal
2. Ingresa el título y descripción (opcional)
3. Selecciona la categoría que mejor se ajuste
4. Elige la frecuencia (Diaria, Semanal, Personalizada)
5. Configura los horarios de notificación
6. Presiona "Crear"

### Marcar Objetivo Completado

1. En la pantalla principal, visualiza la tarjeta del objetivo
2. Presiona el botón "Marcar completado"
3. Se actualizará automáticamente tu racha y estadísticas

### Ver Todos los Objetivos

1. En la pantalla principal, presiona "Ver todos"
2. Filtra por categoría usando los chips
3. Edita o elimina objetivos según sea necesario

### Cambiar Configuración

1. Presiona el icono de engranaje en la esquina superior derecha
2. Activa/desactiva el modo oscuro
3. Configura notificaciones

## 🎯 Funcionalidades Extras Implementadas

### ✅ Modo Oscuro

- Tema completamente personalizado para modo oscuro
- Persistencia de preferencia de tema
- Colores optimizados para legibilidad

### ✅ Categorización

- 6 categorías de objetivos
- Colores específicos por categoría
- Frases motivacionales personalizadas por categoría

### ✅ Sistema de Racha

- Contador de días consecutivos
- Se reinicia si un día no se completa el objetivo
- Estadísticas de racha más alta

### ✅ Estadísticas

- Revisión de progreso general
- Obijetivos completados hoy
- Total de completaciones
- Porcentaje de cumplimiento

## 🎨 Paleta de Colores

| Color               | Uso                  |
| ------------------- | -------------------- |
| Índigo (#6366F1)    | Color primario       |
| Esmeralda (#10B981) | Éxito/Completado     |
| Ámbar (#F59E0B)     | Advertencia/Atención |
| Rojo (#EF4444)      | Error/Eliminar       |

## 🔔 Notificaciones

Las notificaciones se programan automáticamente cuando:

- Creas un nuevo objetivo
- Editas los horarios de un objetivo
- Activas un objetivo desactivado

### Personalización de Notificaciones

- Múltiples horarios por objetivo
- Selección de hora mediante time picker
- Eliminación automática de notificaciones al desactivar

## 💡 Ejemplos de Uso

### Estudiante

- Objetivo: "Estudiar programación"
- Categoría: Estudio
- Frecuencia: Diaria
- Notificaciones: 09:00 y 14:00
- Frase motivacional: "📚 Aprender es invertir en tu mejor versión"

### Atleta

- Objetivo: "Ir al gimnasio"
- Categoría: Salud
- Frecuencia: Diaria
- Notificaciones: 07:00
- Frase motivacional: "💪 Tu cuerpo merece el esfuerzo que inviertes"

### Emprendedor

- Objetivo: "Programar nuevas features"
- Categoría: Disciplina
- Frecuencia: Diaria
- Notificaciones: 08:00, 14:00, 17:00
- Frase motivacional: "🔥 La disciplina es el puente entre tus metas y la realidad"

## 🐛 Solución de Problemas

### Las notificaciones no funcionan

1. Verifica que las notificaciones estén habilitadas en Configuración
2. En Android, comprueba los permisos en Configuración > Aplicaciones
3. Reinicia la aplicación

### Los datos no se guardan

1. Verifica el almacenamiento disponible en el dispositivo
2. Reinicia la aplicación
3. Verifica los logs de la aplicación

### Problemas con la compilación

1. Ejecuta: `flutter clean`
2. Ejecuta: `flutter pub get`
3. Ejecuta: `flutter pub run build_runner build --delete-conflicting-outputs`
4. Intenta compilar nuevamente

## 📝 Estructura de Datos - Goal

```dart
Goal {
  id: String,                    // UUID único
  title: String,                 // Título del objetivo
  description: String?,          // Descripción (opcional)
  frequency: GoalFrequency,      // Diaria, Semanal, Personalizada
  notificationTimes: List<String>,  // ["HH:mm"]
  category: GoalCategory,        // Categoría del objetivo
  createdAt: DateTime,           // Fecha de creación
  isActive: bool,               // Estado del objetivo
  completionCount: int,          // Veces completadas
  currentStreak: int,            // Racha actual
  lastCompletedAt: DateTime?,    // Última completación
  completedDates: List<String>,  // Fechas de completación
}
```

## 📮 Contacto y Contribuciones

Este es un proyecto educativo completo listo para producción. Siéntete libre de:

- Modificar según tus necesidades
- Agregar nuevas características
- Mejorar el diseño UI/UX
- Optimizar el rendimiento

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

---

**Desarrollado con ❤️ para motivarte a alcanzar tus sueños**

Tu frase del día: _"El éxito empieza con la decisión de comenzar."_ 🚀
