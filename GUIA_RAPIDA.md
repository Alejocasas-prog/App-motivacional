# 🚀 GUÍA RÁPIDA DE INSTALACIÓN Y EJECUCIÓN

## Requisitos

- Flutter SDK v3.11.4 o superior
- Dart SDK v3.11.4 o superior
- Un emulador o dispositivo físico (Android/iOS)

## Pasos Rápidos

### 1. Instalar Dependencias

```bash
# Desde la carpeta del proyecto
flutter pub get
```

### 2. Generar Código Hive

```bash
flutter pub run build_runner build
```

### 3. Ejecutar la Aplicación

```bash
flutter run
```

### 4. (Opcional) Ejecutar en dispositivo específico

```bash
# Listar dispositivos disponibles
flutter devices

# Ejecutar en un dispositivo específico
flutter run -d <device_id>
```

## Primeros Pasos en la App

1. **Pantalla Principal**: Verás un banner motivacional y estadísticas del día
2. **Crear Objetivo**: Presiona el botón "+" en la esquina inferior
3. **Completar Objetivo**: Marca tus objetivos según los completes
4. **Ver Todos**: Visualiza y filtra todos tus objetivos
5. **Configuración**: Ajusta tema oscuro/claro

## Características Listas para Usar

✅ Crear/Editar/Eliminar objetivos  
✅ 6 categorías de objetivos  
✅ Notificaciones programadas  
✅ +60 frases motivacionales  
✅ Modo oscuro/claro  
✅ Sistema de rachas (streaks)  
✅ Estadísticas de progreso  
✅ Almacenamiento local con Hive

## Arquitectura del Proyecto

```
lib/
├── core/              # Servicios, temas, utilidades
├── features/          # Pantallas y lógica de negocio
│   ├── home/
│   ├── goals/
│   └── settings/
└── common/           # Widgets reutilizables
```

## Estructura de Carpetas Creada

- ✅ `/lib/core/` - Servicios (Hive, Notificaciones), Tema, Providers
- ✅ `/lib/features/` - Características principales (Home, Goals, Settings)
- ✅ `/lib/common/widgets/` - Widgets reutilizables
- ✅ Modelos con generadores Hive
- ✅ Providers con Pattern consetter

## Dependencias Instaladas

```yaml
provider: ^6.1.0 # State Management
flutter_local_notifications: ^16.3.0 # Notificaciones
timezone: ^0.9.2 # Zonas horarias
hive: ^2.2.3 # Base datos local
hive_flutter: ^1.1.0
intl: ^0.19.0 # Internacionalización
uuid: ^4.0.0 # IDs únicos
```

## ⚠️ Solución de Problemas Comunes

### Error: "Firebase" o "permissions" en Android

→ Ejecuta: `flutter clean && flutter pub get`

### Las notificaciones no aparecen

→ Verifica permisos en Configuración > Aplicaciones

### Errores de compilación

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## 🎯 Siguiente Paso

¡La aplicación está lista para usar! Ahora puedes:

1. Ejecutar la app con `flutter run`
2. Crear tu primer objetivo
3. Configurar notificaciones
4. ¡Comenzar a trabajar en tus metas! 💪

## 📱 BuildSetup para Producción

### Android (APK)

```bash
flutter build apk --release
```

Archivo generado: `build/app/outputs/flutter-apk/app-release.apk`

### iOS

```bash
flutter build ios --release
```

Para más información, consulta el archivo `README_DESARROLLO.md`

---

¡Buena suerte en tu viaje de motivación y productividad! 🚀✨
