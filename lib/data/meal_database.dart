import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/meal.dart';

/// Hides all SQLite details from the UI (encapsulation).
class MealDatabase {
  MealDatabase._();
  static final MealDatabase instance = MealDatabase._();

  Future<Database>? _db;
  Future<Database> get _database => _db ??= _open();

  Future<Database> _open() async => openDatabase(
        join(await getDatabasesPath(), 'meals.db'),
        version: 1,
        onCreate: (db, version) => db.execute(
          'CREATE TABLE meals(id TEXT PRIMARY KEY, title TEXT, area TEXT, '
          'category TEXT, image TEXT, instructions TEXT, is_cooked INTEGER)',
        ),
      );

  Future<List<SavedMeal>> getAll() async {
    final rows = await (await _database).query('meals', orderBy: 'title');
    return rows.map(SavedMeal.fromMap).toList();
  }

  /// Returns false if the meal is already saved.
  Future<bool> add(SavedMeal meal) async {
    final rowId = await (await _database).insert('meals', meal.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore);
    return rowId != 0;
  }

  Future<void> setCooked(String id, bool value) async {
    await (await _database).update('meals', {'is_cooked': value ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> delete(String id) async {
    await (await _database).delete('meals', where: 'id = ?', whereArgs: [id]);
  }
}
