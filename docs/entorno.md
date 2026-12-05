# Entorno de desarrollo

## Equipo

- Sistema operativo de la computadora: Windows 11 (10.0.26300.10075)
- Editor: Visual Studio Code
- Dispositivo de prueba: emulador Android Medium_Phone_API_37.0 (emulator-5554)
- Versión de Android del dispositivo: API 37

## `flutter --version`

```text
Flutter 3.47.5 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 6a19cca564 (3 months ago) • 2026-09-17 14:13:22 -0400
Engine • hash ab598368592da0064197e2bc15c7f5b0a2c6bb1f (revision af7e796e16) (2 months ago) • 2026-09-16 18:35:09.000Z
Tools • Dart 3.13.4 • DevTools 2.60.0
```

## `flutter doctor`

```text
Doctor summary (to see all details, run flutter doctor -v):
[√] Flutter (Channel stable, 3.47.5, on Microsoft Windows [Version 10.0.26300.10075], locale en-US)
[√] Windows Version (Windows 11 or higher, 26H2, 2009)
[√] Android toolchain - develop for Android devices (Android SDK version 36.0.0)
[√] Chrome - develop for the web
[√] Visual Studio - develop Windows apps (Visual Studio Build Tools 2022 17.13.6)
[√] Connected device (3 available)
[√] Network resources

• No issues found!
```

## `flutter devices`

```text
Found 3 connected devices:
  Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version 10.0.26300.10075]
  Chrome (web)      • chrome  • web-javascript • Google Chrome 158.0.8127.108
  Edge (web)        • edge    • web-javascript • Microsoft Edge 158.0.4370.61
```

Salida tomada con el emulador cerrado. Para ejecutar la app se abre el emulador y se usa:

```text
flutter emulators --launch Medium_Phone_API_37.0
flutter run -d emulator-5554
```

## Aplicación ejecutándose en el emulador

Captura de Mis finanzas abierta sin datos en el emulador Medium_Phone_API_37.0, como evidencia de que el entorno funciona.

![Aplicación en el emulador](capturas/app-inicial.png)

## Pregunta de comprensión

**¿Qué necesita internet durante la preparación y qué podrá funcionar sin internet después de instalar la aplicación?**

Lo único que requiere internet es descargar la app y lo necesario para prepararla, como en mi caso desde GitHub. Después, todo lo demás funciona completamente offline: una vez instalada en el teléfono, todo se guarda en el mismo teléfono, como los gastos y los ingresos.
