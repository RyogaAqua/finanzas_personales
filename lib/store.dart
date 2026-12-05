import 'package:hive_flutter/hive_flutter.dart';
import 'domain.dart';

/// Repositorio: única capa que lee y escribe en Hive.
/// Las pantallas llaman a estos métodos en vez de usar las cajas directamente.
/// - movements: claves enteras automáticas -> mapas de movimientos.
/// - settings: 'categories' -> lista de texto; 'budget:AAAA-MM' -> centavos.
class FinanceStore {
  FinanceStore(this.movements, this.settings);

  final Box<dynamic> movements;
  final Box<dynamic> settings;

  /// Todos los movimientos, del más reciente al más antiguo.
  List<Movement> get all => movements.keys
      .map((key) => Movement.fromMap(key as int, movements.get(key) as Map))
      .toList()
    ..sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : b.id!.compareTo(a.id!);
    });

  /// Categorías guardadas, o las predeterminadas si todavía no hay ninguna.
  List<String> get categories =>
      List<String>.from(settings.get('categories', defaultValue: <String>[
        'Alimentación',
        'Transporte',
        'Vivienda',
        'Salud',
        'Entretenimiento',
        'Salario',
        'Otros',
      ]) as List);

  /// Añade una categoría. Rechaza vacías, de más de 40 caracteres,
  /// duplicadas (sin importar mayúsculas) y el nombre reservado "Todas".
  Future<void> addCategory(String name) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 40) {
      throw ArgumentError('Usa entre 1 y 40 caracteres.');
    }
    final current = categories;
    if (clean.toLowerCase() == 'todas') {
      throw ArgumentError('Todas es un nombre reservado para los filtros.');
    }
    if (current.any((c) => c.toLowerCase() == clean.toLowerCase())) {
      throw ArgumentError('La categoría ya existe.');
    }
    await settings.put('categories', [...current, clean]);
  }

  /// Crea o actualiza un movimiento después de validarlo.
  /// Sin id usa add() (Hive genera la clave); con id usa put() y conserva la
  /// misma clave, por eso editar no duplica el registro.
  Future<void> save(Movement item) async {
    if (!['ingreso', 'gasto'].contains(item.type) ||
        item.cents <= 0 ||
        !categories.contains(item.category)) {
      throw ArgumentError('Movimiento inválido.');
    }
    if (item.id == null) {
      await movements.add(item.toMap());
    } else {
      await movements.put(item.id, item.toMap());
    }
  }

  /// Elimina un movimiento por su id.
  Future<void> delete(int id) => movements.delete(id);

  /// Presupuesto del mes en centavos; 0 si el mes no tiene presupuesto.
  int budget(DateTime month) =>
      settings.get('budget:${monthKey(month)}', defaultValue: 0) as int;

  /// Guarda el presupuesto de un mes (debe ser positivo).
  Future<void> saveBudget(DateTime month, int cents) async {
    if (cents <= 0) throw ArgumentError('El presupuesto debe ser positivo.');
    await settings.put('budget:${monthKey(month)}', cents);
  }

  /// Quita el presupuesto del mes.
  Future<void> removeBudget(DateTime month) =>
      settings.delete('budget:${monthKey(month)}');
}
