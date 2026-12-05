/// Convierte el texto escrito por el usuario a centavos enteros: "12.35" -> 1235.
/// Acepta coma o punto y hasta 2 decimales. Devuelve null si es inválido o <= 0.
/// No se usa double para evitar errores de redondeo con dinero.
int? parseCents(String text) {
  final value = text.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d{1,9}(\.\d{1,2})?$').hasMatch(value)) return null;
  final parts = value.split('.');
  final cents = int.parse(parts[0]) * 100 +
      (parts.length == 2 ? int.parse(parts[1].padRight(2, '0')) : 0);
  return cents > 0 ? cents : null;
}

/// Convierte centavos a texto con formato de dólares: 1235 -> "$12.35".
String money(int cents) {
  final absolute = cents.abs();
  return '${cents < 0 ? '-' : ''}\$${absolute ~/ 100}.'
      '${(absolute % 100).toString().padLeft(2, '0')}';
}

/// Clave de año y mes ("2026-12"); se usa para guardar el presupuesto.
String monthKey(DateTime date) =>
    '${date.year}-${date.month.toString().padLeft(2, '0')}';

/// Fecha en formato dd/mm/aaaa para mostrar en pantalla.
String shortDate(DateTime date) => '${date.day.toString().padLeft(2, '0')}/'
    '${date.month.toString().padLeft(2, '0')}/${date.year}';

/// Modelo de datos: un ingreso o un gasto.
/// El importe siempre es positivo; el tipo decide si suma o resta al balance.
class Movement {
  const Movement({
    this.id,
    required this.type,
    required this.cents,
    required this.category,
    required this.date,
    required this.note,
  });

  final int? id;
  final String type; // ingreso o gasto
  final int cents;
  final String category;
  final DateTime date;
  final String note;

  /// Convierte el movimiento en un mapa de valores simples para guardarlo en Hive.
  Map<String, Object> toMap() => {
        'type': type,
        'cents': cents,
        'category': category,
        'date': DateTime(date.year, date.month, date.day).toIso8601String(),
        'note': note,
      };

  /// Reconstruye el movimiento desde el mapa guardado; la clave de Hive es el id.
  factory Movement.fromMap(int id, Map<dynamic, dynamic> map) => Movement(
        id: id,
        type: map['type'] as String,
        cents: map['cents'] as int,
        category: map['category'] as String,
        date: DateTime.parse(map['date'] as String),
        note: map['note'] as String,
      );
}

/// Movimientos de un mes; compara también el año para no mezclar años distintos.
List<Movement> inMonth(Iterable<Movement> items, DateTime month) => items
    .where((m) => m.date.year == month.year && m.date.month == month.month)
    .toList();

/// Suma en centavos los movimientos de un tipo (ingreso o gasto).
int total(Iterable<Movement> items, String type) =>
    items.where((m) => m.type == type).fold(0, (sum, m) => sum + m.cents);

/// Agrupa solo los gastos por categoría (usado en Reportes).
Map<String, int> expensesByCategory(Iterable<Movement> items) {
  final result = <String, int>{};
  for (final item in items.where((m) => m.type == 'gasto')) {
    result.update(item.category, (value) => value + item.cents,
        ifAbsent: () => item.cents);
  }
  return result;
}
