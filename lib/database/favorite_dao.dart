import 'package:sqflite/sqflite.dart';

import '../models/favorite_recipe.dart';
import 'database_helper.dart';
import 'db_schema.dart';

/// CRUD tabel `favorites` (INSERT saat hati ditekan, DELETE saat dilepas).
class FavoriteDao {
  FavoriteDao(this._helper);

  final DatabaseHelper _helper;

  Future<List<FavoriteRecipe>> getFavorites() async {
    final db = await _helper.database;
    final rows = await db.rawQuery('''
      SELECT r.*, c.name AS cut_name, a.name AS animal_name,
             f.created_at AS favorited_at
      FROM ${DbTables.favorites} f
      JOIN ${DbTables.recipes} r ON r.id = f.recipe_id
      JOIN ${DbTables.cuts} c ON c.id = r.cut_id
      JOIN ${DbTables.animals} a ON a.id = r.animal_id
      ORDER BY f.created_at DESC
      ''');
    return rows.map(FavoriteRecipe.fromMap).toList();
  }

  Future<bool> isFavorite(String recipeId) async {
    final db = await _helper.database;
    final rows = await db.query(
      DbTables.favorites,
      columns: ['recipe_id'],
      where: 'recipe_id = ?',
      whereArgs: [recipeId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  /// INSERT. `createdAt` diisi ulang saat Undo agar urutan tetap sama.
  Future<void> add(String recipeId, {DateTime? createdAt}) async {
    final db = await _helper.database;
    await db.insert(DbTables.favorites, {
      'recipe_id': recipeId,
      'created_at': (createdAt ?? DateTime.now()).toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// DELETE.
  Future<void> remove(String recipeId) async {
    final db = await _helper.database;
    await db.delete(
      DbTables.favorites,
      where: 'recipe_id = ?',
      whereArgs: [recipeId],
    );
  }
}
