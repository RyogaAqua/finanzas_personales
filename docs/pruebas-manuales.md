# Registro de pruebas manuales

Dispositivo: emulador Android Medium_Phone_API_37.0 (API 37)
Sistema operativo: Windows 11
Versión de Flutter: 3.47.5 (stable)

> Ejecuta cada caso en el dispositivo. Anota el resultado real, la fecha y la
> evidencia (nombre de la captura en `docs/capturas/`). No marques "Aprobado"
> sin haberlo ejecutado. Usa solo datos ficticios.

| Caso | Acción | Resultado esperado | Resultado real | Fecha | Evidencia | Estado |
|------|--------|--------------------|----------------|-------|-----------|--------|
| M01 | Abrir instalación vacía | Ceros y mensajes claros; sin errores | Tras borrar el almacenamiento de la app: totales en $0.00 y mensajes de estado vacío en las 4 secciones; sin errores | 05/12/2026 | Emulador; captura docs/capturas/app-inicial.png | Aprobado |
| M02 | Registrar ingreso y gasto | Historial y resumen se actualizan | Ingreso $1500.00 (Salario) y gasto $85.00 (Alimentación) aparecen en Inicio e Historial; balance $1415.00 | 05/12/2026 | Emulador | Aprobado |
| M03 | Introducir vacío, 0, -5, abc y 2.345 | Rechaza cantidades inválidas | Vacío, 0, -5, abc y 2.345 rechazados; el formulario no se cierra y muestra el mensaje de validación | 05/12/2026 | Emulador | Aprobado |
| M04 | Editar un gasto | Cambian importe y totales; no se duplica | Gasto cambiado de $85.00 a $90.00; sigue habiendo 2 movimientos y los totales se actualizan | 05/12/2026 | Emulador | Aprobado |
| M05 | Cancelar y confirmar eliminación | Conserva al cancelar; borra al confirmar | Al cancelar el gasto de prueba se conserva; al confirmar se elimina | 05/12/2026 | Emulador | Aprobado |
| M06 | Filtrar por tipo, categoría y texto | Muestra solamente coincidencias del mes | Filtro por tipo, por categoría (Transporte) y búsqueda ("renta") muestran solo coincidencias; "xyz" muestra mensaje sin resultados | 05/12/2026 | Emulador | Aprobado |
| M07 | Añadir categoría y repetir su nombre | Guarda la primera; rechaza el duplicado | "Mascotas" se añade; "mascotas" se rechaza con "La categoría ya existe." | 05/12/2026 | Emulador | Aprobado |
| M08 | Definir y superar presupuesto | Calcula disponible/exceso y avisa | Presupuesto $600.00: disponible $20.00 (96.7%). Con gasto extra de $50.00: exceso $30.00, 105.0%, aviso y barra llena sin desbordar | 05/12/2026 | Emulador | Aprobado |
| M09 | Cambiar de mes y de año | No mezcla movimientos ni presupuestos | 2027-01 y 2026-11 sin movimientos ni presupuesto; 2026-12 conserva sus datos | 05/12/2026 | Emulador | Aprobado |
| M10 | Cerrar proceso y volver a abrir | Conserva movimientos, categoría y presupuesto | Tras cerrar el proceso desde recientes y reabrir: se conservan movimientos, presupuesto y categoría Mascotas | 05/12/2026 | Emulador | Aprobado |
| M11 | Activar modo avión y usar la aplicación | Permite consultar, crear, editar y eliminar | En modo avión se pudo consultar, crear, editar y eliminar un movimiento | 05/12/2026 | Emulador; capturas en docs/capturas/ muestran modo avión | Aprobado |
| M12 | Ver reportes sin gastos | Estado vacío; no divide entre cero | Reportes de 2027-01 muestra "Registra un gasto para ver la gráfica." sin errores | 05/12/2026 | Emulador | Aprobado |
| M13 | Abrir teclado en teléfono pequeño | Permite desplazarse hasta Guardar | Con el teclado abierto se puede desplazar hasta Guardar (Medium Phone) | 05/12/2026 | Emulador | Aprobado |
| M14 | Crear y editar con otra fecha | El registro aparece en el mes correspondiente | Gasto de $30.00 creado en diciembre y editado a noviembre: desaparece de 2026-12 y aparece en 2026-11; reporte muestra diferencia $550.00 | 05/12/2026 | Emulador | Aprobado |

## Datos de prueba reproducibles

Registrar en una instalación sin movimientos del mes elegido:

| Tipo | Categoría | Cantidad | Periodo |
|------|-----------|----------|---------|
| Ingreso | Salario | 1500.00 | Mes elegido |
| Gasto | Alimentación | 85.00 | Mes elegido |
| Gasto | Transporte | 40.00 | Mes elegido |
| Gasto | Vivienda | 450.00 | Mes elegido |
| Gasto | Transporte | 30.00 | Mes anterior |

### Resultados esperados (antes de editar o eliminar)

| Dato | Esperado | Obtenido |
|------|----------|----------|
| Ingresos | $1500.00 | |
| Gastos del mes | $575.00 | |
| Balance del mes | $925.00 | |
| Presupuesto de $600.00 | $25.00 disponibles, 95.8% usado | |
| Alimentación | 14.8% | |
| Transporte | 7.0% | |
| Vivienda | 78.3% | |
| Gastos del mes anterior | $30.00; diferencia $545.00 | |
| Alimentación de $85.00 a $90.00 | Gastos $580.00; balance $920.00 | |
| Eliminar el movimiento editado | Gastos $490.00; balance $1010.00 | |

Los porcentajes redondeados pueden sumar 100.1%.

## Pruebas automatizadas

Comandos ejecutados desde la raíz del proyecto (5 de diciembre de 2026):

```text
flutter analyze
Analyzing finanzas_personales...
No issues found! (ran in 1.2s)

flutter test
00:03 +6: All tests passed!
```

Pruebas por archivo:

```text
flutter test test/domain_test.dart
00:01 +3: All tests passed!

flutter test test/store_test.dart
00:01 +2: All tests passed!

flutter test test/widget_test.dart
00:02 +1: All tests passed!
```

## Errores encontrados y correcciones

| Fecha | Error | Cómo se reprodujo | Corrección | Prueba que lo confirma |
|-------|-------|-------------------|------------|------------------------|
| | | | | |
