# StudyLog

App de seguimiento de estudio con racha (streak), registro de sesiones por materia, objetivo semanal y estadísticas.

## 📱 Descripción

StudyLog es una PWA/web app móvil para Android que permite:
- Registrar sesiones de estudio con materia, duración y fecha
- Seguimiento de racha diaria (días consecutivos estudiando)
- Objetivo semanal de horas
- Estadísticas y gráficos de progreso
- Almacenamiento 100% local (localStorage)

## 📸 Capturas de pantalla

| Crear asignaturas | Registro de sesiones | Dashboard |
|:---------:|:-------------------:|:----------------:|
| ![Dashboard](assets/images/dashboard.jpg) | ![Registro](assets/images/registro-sesiones.jpg) | ![Crear](assets/images/crear-asignatura.jpg) |

## 🐛 Bug corregido

**Bug de zona horaria en la racha:** Las funciones `today()`, `addDays()` y `weekStart()` usaban `toISOString()` (fecha UTC) en lugar de getters de fecha local. Esto causaba que estudiar de noche (23:00+ en UTC+1) guardara la sesión como "día siguiente", rompiendo la racha.

**Solución:** Reemplazado `toISOString().slice(0,10)` por `getFullYear()`, `getMonth()`, `getDate()` (fecha local).

## 📁 Estructura del proyecto

```
studylog-app/
├── src/
│   └── index.html          # App web (HTML/CSS/JS completo)
├── android/                # Proyecto Android (Capacitor)
│   └── app/build.gradle    # Config: appId = com.studylog.app
├── docs/
│   └── BUGFIX.md           # Detalle del bug y parche
├── scripts/
│   └── build-apk.sh        # Script para construir APK
├── capacitor.config.json   # Configuración de Capacitor
├── package.json
└── README.md
```

## 🛠️ Desarrollo

### Requisitos
- Node.js 18+
- npm
- Android SDK (para APK)
- Java 17+ (JDK Temurin recomendado)

### Instalación
```bash
cd studylog-app
npm install
```

### Servidor de desarrollo
```bash
npm run dev
# o
npx cap open android  # Abrir en Android Studio
```

### Construir APK
```bash
npm run build          # Construir web app
npx cap sync android   # Sincronizar con Android
cd android
./gradlew assembleDebug
```

El APK de debug estará en: `android/app/build/outputs/apk/debug/app-debug.apk`

## 📦 Información del APK

- **Package ID:** `com.studylog.app`
- **Nombre:** StudyLog
- **Version:** 1.0 (versionCode 1)
- **Min SDK:** 24 (Android 7.0)
- **Target SDK:** 34 (Android 14)
- **Firma:** Debug keystore (`.android/debug.keystore`)

## 🔑 Datos locales

La app almacena todo en `localStorage` del navegador:
- `sessions` — Array de sesiones de estudio
- `subjects` — Materias registradas
- `weekly_goal` — Objetivo semanal en minutos
- `racha_dias` — Contador de racha actual

**Importante:** Para actualizar la app sin perder datos, el nuevo APK debe:
1. Tener el mismo `packageId` (`com.studylog.app`)
2. Estar firmado con el mismo keystore (debug.keystore)

## 🚀 Despliegue

### Google Play Store
1. Generar APK de release con keystore de producción
2. Crear listing en Google Play Console
3. Subir signed APK

### Instalación directa (sideload)
```bash
adb install app-release.apk
```

## 📄 Licencia

MIT
