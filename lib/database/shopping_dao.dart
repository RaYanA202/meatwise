import 'package:sqflite/sqflite.dart';

import '../models/recipe.dart';
import '../models/shopping_item.dart';
import 'database_helper.dart';
import 'db_schema.dart';

/// CRUD penuh tabel `shopping_items`.
class ShoppingDao {
  ShoppingDao(this._helper);

  final DatabaseHelper _helper;

  /// READ semua item. Diurutkan per waktu masuk grup (`created_at`), lalu
  /// `id`, sehingga grup resep yang diperbarui porsinya tetap di posisinya.
  Future<List<ShoppingItem>> getAll() async {
    final db = await _helper.database;
    final rows = await db.query(
      DbTables.shoppingItems,
      orderBy: 'created_at ASC, id ASC',
    );
    return rows.map(ShoppingItem.fromMap).toList();
  }

  /// Batch INSERT bahan resep dalam satu transaksi.
  ///
  /// * [scaledIngredients] & [servingsLabel]: bahan hasil Kalkulator Porsi
  ///   beserta labelnya (default: bahan & porsi asli resep).
  /// * `replaceExisting: false` -> bahan yang sudah ada untuk resep yang sama
  ///   dilewati (anti duplikat).
  /// * `replaceExisting: true` -> item lama resep ini diganti bersih dengan
  ///   takaran baru (satu grup, posisi grup & status centang item yang
  ///   teksnya tidak berubah dipertahankan).
  ///
  /// Mengembalikan jumlah item yang ditulis.
  Future<int> addRecipeIngredients(
    Recipe recipe, {
    List<String>? scaledIngredients,
    String? servingsLabel,
    bool replaceExisting = false,
  }) async {
    final ingredients = scaledIngredients ?? recipe.ingredients;
    final label = servingsLabel ?? recipe.servingsLabel;
    final db = await _helper.database;

    return db.transaction((txn) async {
      final existing = await txn.query(
        DbTables.shoppingItems,
        columns: ['item_text', 'is_checked', 'created_at'],
        where: 'recipe_id = ?',
        whereArgs: [recipe.id],
        orderBy: 'created_at ASC, id ASC',
      );

      final known = <String>{};
      final stillChecked = <String>{};
      var createdAt = DateTime.now().toIso8601String();

      if (replaceExisting) {
        for (final row in existing) {
          if (row['is_checked'] == 1) {
            stillChecked.add(_normalize(row['item_text']! as String));
          }
        }
        if (existing.isNotEmpty) {
          createdAt = existing.first['created_at']! as String;
        }
        await txn.delete(
          DbTables.shoppingItems,
          where: 'recipe_id = ?',
          whereArgs: [recipe.id],
        );
      } else {
        known.addAll(
          existing.map((row) => _normalize(row['item_text']! as String)),
        );
      }

      final batch = txn.batch();
      var written = 0;
      for (final ingredient in ingredients) {
        final key = _normalize(ingredient);
        if (key.isEmpty || !known.add(key)) continue;
        batch.insert(DbTables.shoppingItems, {
          'recipe_id': recipe.id,
          'recipe_title': recipe.title,
          'servings_label': label,
          'item_text': ingredient.trim(),
          'is_checked': stillChecked.contains(key) ? 1 : 0,
          'created_at': createdAt,
        });
        written++;
      }
      await batch.commit(noResult: true);
      return written;
    });
  }

  /// INSERT item manual (tanpa resep sumber).
  Future<int> addManual(String text) async {
    final db = await _helper.database;
    return db.insert(DbTables.shoppingItems, {
      'recipe_id': null,
      'recipe_title': null,
      'servings_label': null,
      'item_text': text.trim(),
      'is_checked': 0,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  /// UPDATE status centang.
  Future<void> setChecked(int id, {required bool checked}) async {
    final db = await _helper.database;
    await db.update(
      DbTables.shoppingItems,
      {'is_checked': checked ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// UPDATE teks / takaran item.
  Future<void> updateText(int id, String text) async {
    final db = await _helper.database;
    await db.update(
      DbTables.shoppingItems,
      {'item_text': text.trim()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE satu item.
  Future<void> delete(int id) async {
    final db = await _helper.database;
    await db.delete(DbTables.shoppingItems, where: 'id = ?', whereArgs: [id]);
  }

  /// INSERT ulang item yang baru dihapus (aksi Undo), id lama dipertahankan.
  Future<void> restore(ShoppingItem item) async {
    final db = await _helper.database;
    await db.insert(
      DbTables.shoppingItems,
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// DELETE semua item (tombol "Bersihkan").
  Future<int> clearAll() async {
    final db = await _helper.database;
    return db.delete(DbTables.shoppingItems);
  }

  static String _normalize(String text) =>
      text.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}
