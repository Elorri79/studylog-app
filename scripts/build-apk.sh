#!/bin/bash
# build-apk.sh — Construir APK de StudyLog
# Requiere: Node.js, Android SDK, Java 17+

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PROJECT_DIR"

echo "=== Build StudyLog APK ==="

# 1. Verificar requisitos
command -v npm >/dev/null 2>&1 || { echo "npm no encontrado"; exit 1; }
[ -d "android" ] || { echo "android/ no encontrado"; exit 1; }

# 2. Instalar deps si falta
[ -d "node_modules" ] || npm install

# 3. Build web app
echo "[1/4] Build web app..."
npm run build 2>&1 | tail -5

# 4. Sync con Android
echo "[2/4] Sync Capacitor..."
npx cap sync android 2>&1 | tail -5

# 5. Build APK
echo "[3/4] Build APK (debug)..."
cd android
./gradlew assembleDebug 2>&1 | tail -10

# 6. Mostrar resultado
APK=$(find . -name "app-debug.apk" -path "*/outputs/*" 2>/dev/null | head -1)
if [ -n "$APK" ]; then
  echo "[4/4] APK listo: $APK"
  echo "Tamaño: $(du -h "$APK" | cut -f1)"
else
  echo "ERROR: APK no encontrado"
  exit 1
fi
