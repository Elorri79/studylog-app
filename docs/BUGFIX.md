# Bug Fix: Racha (Streak) con zona horaria

## Problema

La racha se rompía cuando el usuario estudiaba de noche, especialmente entre las 23:00 y la medianoche (hora local España, UTC+1).

### Causa raíz

Las funciones `today()`, `addDays()` y `weekStart()` usaban `toISOString()` para obtener la fecha:

```javascript
// ANTES (buggy) — usa UTC
function today() {
  return new Date().toISOString().slice(0, 10);
  // 2025-05-01T23:00:00.000Z → "2025-05-02" (UTC)
  // Pero en España (UTC+1) son las 00:00 del 02-may → debería ser "2025-05-01"
}
```

Cuando un usuario estudiaba a las 23:30 (España, UTC+1):
- La fecha local era `2025-05-01`
- `toISOString()` convertía a UTC: `2025-05-01T22:30:00Z`
- El resultado era `"2025-05-01"` ✓ (por suerte en este caso)

Pero a las 23:30 del 31 de diciembre:
- La fecha local era `2025-12-31`
- UTC era `2026-01-01T22:30:00Z`
- El resultado era `"2026-01-01"` ✗ — un día después

La racha se compara día a día. Si una sesión se guarda con fecha "mañana", al día siguiente la app no detecta que "hoy" hay sesión → racha = 0.

## Solución

Reemplazar `toISOString()` por getters locales:

```javascript
// DESPUÉS (fix) — usa fecha local
function today() {
  const d = new Date();
  return `${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`;
}
```

## Archivos modificados

- `src/index.html` (líneas ~120-140)
- `android/app/src/main/assets/index.html` (copia de producción)

## Funciones afectadas

| Función | Problema | Fix |
|---------|----------|-----|
| `today()` | `toISOString()` UTC | Getters locales |
| `addDays(date, n)` | `toISOString()` UTC | Getters locales |
| `weekStart()` | `toISOString()` UTC | Getters locales |

## Verificación

1. Estudiar a las 23:30 hora local
2. Comprobar que la sesión aparece con la fecha de hoy
3. Comprobar que la racha no se ha roto

## Scripts de build

```bash
# Generar APK de debug
./scripts/build-apk.sh

# El APK estará en:
# android/app/build/outputs/apk/debug/app-debug.apk
