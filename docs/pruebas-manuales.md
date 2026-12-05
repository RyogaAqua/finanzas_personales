# Registro de pruebas manuales

Dispositivo: emulador Android Medium_Phone_API_37.0 (API 37)
Sistema operativo: Windows 11
Versión de Flutter: 3.47.5 (stable)

> Ejecuta cada caso en el dispositivo. Anota el resultado real, la fecha y la
> evidencia (nombre de la captura en `docs/capturas/`). No marques "Aprobado"
> sin haberlo ejecutado. Usa solo datos ficticios.

| Caso | Acción | Resultado esperado | Resultado real | Fecha | Evidencia | Estado |
|------|--------|--------------------|----------------|-------|-----------|--------|
| M01 | Abrir instalación vacía | Ceros y mensajes claros; sin errores | | | | |
| M02 | Registrar ingreso y gasto | Historial y resumen se actualizan | | | | |
| M03 | Introducir vacío, 0, -5, abc y 2.345 | Rechaza cantidades inválidas | | | | |
| M04 | Editar un gasto | Cambian importe y totales; no se duplica | | | | |
| M05 | Cancelar y confirmar eliminación | Conserva al cancelar; borra al confirmar | | | | |
| M06 | Filtrar por tipo, categoría y texto | Muestra solamente coincidencias del mes | | | | |
| M07 | Añadir categoría y repetir su nombre | Guarda la primera; rechaza el duplicado | | | | |
| M08 | Definir y superar presupuesto | Calcula disponible/exceso y avisa | | | | |
| M09 | Cambiar de mes y de año | No mezcla movimientos ni presupuestos | | | | |
| M10 | Cerrar proceso y volver a abrir | Conserva movimientos, categoría y presupuesto | | | | |
| M11 | Activar modo avión y usar la aplicación | Permite consultar, crear, editar y eliminar | | | | |
| M12 | Ver reportes sin gastos | Estado vacío; no divide entre cero | | | | |
| M13 | Abrir teclado en teléfono pequeño | Permite desplazarse hasta Guardar | | | | |
| M14 | Crear y editar con otra fecha | El registro aparece en el mes correspondiente | | | | |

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

## Errores encontrados y correcciones

| Fecha | Error | Cómo se reprodujo | Corrección | Prueba que lo confirma |
|-------|-------|-------------------|------------|------------------------|
| | | | | |
