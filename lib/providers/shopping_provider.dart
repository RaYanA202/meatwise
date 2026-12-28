import 'package:flutter/foundation.dart';

import '../database/shopping_dao.dart';
import '../models/recipe.dart';
import '../models/shopping_item.dart';
import '../utils/ingredient_scaler.dart';

/// State Daftar Belanja. Setiap aksi menulis ke SQLite lalu membaca ulang.
class ShoppingProvider extends ChangeNotifier {
  ShoppingProvider(this._dao);

  final ShoppingDao _dao;

  List<ShoppingItem> _items = const [];
  List<ShoppingGroup> _groups = const [];
  Map<String, String?> _recipeLabels = const {};
  bool _loading = true;

  List<ShoppingItem> get items => _items;
  List<ShoppingGroup> get groups => _groups;
  bool get isLoading => _loading;
  bool get isEmpty => _items.isEmpty;
  int get totalCount => _items.length;
  int get checkedCount => _items.where((item) => item.isChecked).length;

  /// Item yang belum dicentang (dipakai badge tab Belanja).
  int get uncheckedCount => totalCount - checkedCount;

  /// Apakah bahan resep ini sudah ada di Daftar Belanja.
  bool hasRecipe(String recipeId) => _recipeLabels.containsKey(recipeId);

  /// Label porsi grup resep di Daftar Belanja, mis. `4 Porsi`.
  String? recipeServingsLabel(String recipeId) => _recipeLabels[recipeId];

  Future<void> load() async {
    _items = await _dao.getAll();
    _groups = _groupItems(_items);
    _recipeLabels = {
      for (final group in _groups)
        if (group.recipeId != null) group.recipeId!: group.servingsLabel,
    };
    _loading = false;
    notifyListeners();
  }

  /// Simpan bahan resep untuk [servings] porsi (default: porsi asli resep).
  ///
  /// `replaceExisting: true` mengganti takaran grup resep yang sudah ada
  /// (tombol "Perbarui Daftar Belanja"). Mengembalikan jumlah item yang
  /// ditulis (0 = semua bahan sudah ada).
  Future<int> addFromRecipe(
    Recipe recipe, {
    int? servings,
    bool replaceExisting = false,
  }) async {
    final target = servings ?? recipe.servings;
    final written = await _dao.addRecipeIngredients(
      recipe,
      scaledIngredients: scaleIngredients(
        recipe.ingredients,
        baseServings: recipe.servings,
        targetServings: target,
      ),
      servingsLabel: Recipe.servingsLabelFor(target),
      replaceExisting: replaceExisting,
    );
    await load();
    return written;
  }

  Future<void> addManual(String text) async {
    await _dao.addManual(text);
    await load();
  }

  Future<void> toggle(ShoppingItem item) async {
    await _dao.setChecked(item.id!, checked: !item.isChecked);
    await load();
  }

  Future<void> updateText(ShoppingItem item, String text) async {
    await _dao.updateText(item.id!, text);
    await load();
  }

  Future<void> delete(ShoppingItem item) async {
    await _dao.delete(item.id!);
    await load();
  }

  Future<void> restore(ShoppingItem item) async {
    await _dao.restore(item);
    await load();
  }

  Future<void> clearAll() async {
    await _dao.clearAll();
    await load();
  }

  /// Kelompokkan per resep sumber (urut sesuai kapan resep ditambahkan);
  /// item manual selalu di grup terakhir.
  static List<ShoppingGroup> _groupItems(List<ShoppingItem> items) {
    final byRecipe = <String, List<ShoppingItem>>{};
    final manual = <ShoppingItem>[];
    for (final item in items) {
      final recipeId = item.recipeId;
      if (recipeId == null) {
        manual.add(item);
      } else {
        byRecipe.putIfAbsent(recipeId, () => []).add(item);
      }
    }
    return [
      for (final entry in byRecipe.entries)
        ShoppingGroup(
          recipeId: entry.key,
          recipeTitle: entry.value.first.recipeTitle,
          servingsLabel: entry.value.first.servingsLabel,
          items: entry.value,
        ),
      if (manual.isNotEmpty)
        ShoppingGroup(
          recipeId: null,
          recipeTitle: null,
          servingsLabel: null,
          items: manual,
        ),
    ];
  }
}
