# Mis finanzas — Flutter + Hive

Aplicación móvil para registrar ingresos y gastos, consultar movimientos, definir un presupuesto mensual y analizar los gastos por categoría. Los datos se guardan en el dispositivo con Hive y funcionan sin conexión.

- **Autor:** Emmanuel A. Argüelles Ocasio
- **Curso y sección:** COMP2850 Mobile Computing — 202710.67609
- **Profesor:** Prof. Javier Alexis Dastas Méndez
- **Propósito:** proyecto individual guiado del curso de desarrollo de aplicaciones móviles (Flutter/Dart).

## Funciones implementadas

| Sección | Qué hace |
|---------|----------|
| Inicio | Ingresos, gastos, balance y últimos cinco movimientos del mes |
| Historial | Búsqueda por descripción o categoría, filtros por tipo y categoría, edición y eliminación con confirmación |
| Presupuesto | Límite mensual, cantidad gastada, disponible o exceso y barra de progreso |
| Reportes | Barras de gastos por categoría y comparación con el mes anterior |
| Nuevo/editar movimiento | Tipo, cantidad, categoría, fecha y descripción opcional |

### Reglas de negocio

- Una sola moneda (USD), sin conversiones.
- Cantidades positivas con hasta dos decimales; se acepta coma o punto como separador decimal; no se aceptan separadores de miles.
- El dinero se guarda como enteros en centavos ($12.35 → `1235`).
- Cada movimiento es `ingreso` o `gasto`; el importe siempre es positivo y el tipo determina su efecto.
- El balance mostrado es el del mes (ingresos − gastos), no un saldo bancario acumulado.
- El presupuesto limita solo los gastos del mes; al superarlo la app avisa y permite seguir registrando.
- El selector de mes afecta las cuatro secciones; búsqueda y filtros afectan solo el historial.
- Se pueden añadir categorías (no renombrar ni eliminar). `Todas` es un nombre reservado.
- Eliminar pide confirmación; editar conserva el identificador original.
- El presupuesto se guarda por año y mes; un mes sin presupuesto muestra un mensaje sin dividir entre cero.
- Funciona sin red; no requiere cuentas ni servicios externos.

## Versiones y plataforma probada

- Flutter: 3.47.5 (canal stable) — requiere Flutter 3.35 o posterior (`DropdownButtonFormField.initialValue`).
- Dart: 3.13.4 (DevTools 2.60.0)
- Dependencias: `hive: 2.2.3`, `hive_flutter: 1.1.0` (bloqueadas en `pubspec.lock`).
- Plataforma y dispositivo probados: Android, emulador Medium_Phone_API_37.0 (API 37), en Windows 11

## Instalación desde un clon limpio

```bash
git clone https://github.com/RyogaAqua/finanzas_personales.git
cd finanzas_personales
flutter pub get
flutter run
```

Si hay varios dispositivos: `flutter run -d ID_DEL_DISPOSITIVO` (ver `flutter devices`).

## Estructura del proyecto

```text
lib/
  main.dart            Inicia Flutter y Hive, abre las cajas y muestra la app
  domain.dart          Modelo Movement y cálculos puros (centavos, totales, filtros por mes)
  store.dart           FinanceStore: repositorio CRUD sobre Hive con validación
  home.dart            Pantalla principal: Inicio, Historial, Presupuesto y Reportes
  movement_form.dart   Formulario para crear y editar movimientos
test/
  domain_test.dart     Conversión monetaria, filtros por año/mes, totales, mapas
  store_test.dart      CRUD, reapertura de Hive y categorías
  widget_test.dart     Flujo de registro y edición en la interfaz
docs/
  entorno.md           Versión de Flutter, flutter doctor y dispositivo
  historias-usuario.md Historias de usuario y bocetos
  pruebas-manuales.md  Casos M01–M14 con resultados reales
  reflexion.md         Reflexión individual
  capturas/            Capturas de pantalla
android/, ios/         Proyectos nativos generados por Flutter
```

Flujo de datos: **interfaz → FinanceStore → cajas Hive → notificación de cambios (`box.listenable()`) → interfaz**.

### Cajas Hive

| Caja | Claves y valores |
|------|------------------|
| `movements_v1` | Claves enteras autogeneradas → mapas de movimientos (`type`, `cents`, `category`, `date`, `note`) |
| `settings_v1` | `categories` → lista de texto; `budget:AAAA-MM` → centavos enteros |

Crear usa `add()` (genera una clave nueva); editar usa `put(id, …)` (conserva la clave), por eso no se duplican registros.

## Verificación

```bash
dart format lib test
flutter analyze
flutter test
```

Resultados reales (5 de diciembre de 2026):

```text
> flutter analyze
Analyzing finanzas_personales...
No issues found! (ran in 1.2s)

> flutter test
00:03 +6: All tests passed!
```

El registro de pruebas manuales M01–M14 está en [docs/pruebas-manuales.md](docs/pruebas-manuales.md).

## Capturas

| Inicio | Formulario | Historial con filtros | Presupuesto | Reportes |
|--------|------------|-----------------------|-------------|----------|
| ![Inicio](docs/capturas/inicio.png) | ![Formulario](docs/capturas/formulario.png) | ![Historial](docs/capturas/historial.png) | ![Presupuesto](docs/capturas/presupuesto.png) | ![Reportes](docs/capturas/reportes.png) |

## Limitaciones y mejoras futuras

- Aplicación local para una persona: sin sincronización, respaldo ni cifrado configurado.
- Desinstalar la app elimina los datos.
- Las categorías no se pueden renombrar ni eliminar.
- Mejoras posibles: exportación CSV, gastos recurrentes, múltiples cuentas, presupuesto por categoría, respaldo en la nube.

## Créditos y fuentes

- Tutorial *Mis finanzas — Flutter y Hive* del curso; el código se basa en la implementación de referencia de su anexo.
- [Documentación de Flutter](https://docs.flutter.dev/) y [referencia de Flutter CLI](https://docs.flutter.dev/reference/flutter-cli).
- [hive](https://pub.dev/packages/hive) y [hive_flutter](https://pub.dev/packages/hive_flutter).
- Ayuda utilizada: Claude (asistente de IA de Anthropic) para revisar el proyecto, añadir comentarios de documentación al código, completar el README, generar los bocetos (wireframes) de las pantallas y preparar la explicación del video.

## Entrega

- Repositorio: https://github.com/RyogaAqua/finanzas_personales
- Video de presentación: https://youtu.be/3FFnhsBCLwc
- Etiqueta de entrega: `v1.0.0`
