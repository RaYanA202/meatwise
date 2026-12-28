import 'package:flutter/foundation.dart';

import '../database/favorite_dao.dart';
import '../models/favorite_recipe.dart';

/// State halaman Favorit. Sumber kebenaran tetap tabel SQLite `favorites`.
class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider(this._dao);

  final FavoriteDao _dao;

  List<FavoriteRecipe> _favorites = const [];
  Set<String> _ids = const {};
  bool _loading = true;

  List<FavoriteRecipe> get favorites => _favorites;
  bool get isLoading => _loading;
  int get count => _favorites.length;
  bool isFavorite(String recipeId) => _ids.contains(recipeId);

  Future<void> load() async {
    _favorites = await _dao.getFavorites();
    _ids = {for (final fav in _favorites) fav.recipe.id};
    _loading = false;
    notifyListeners();
  }

  /// INSERT / DELETE. Mengembalikan `true` bila resep kini menjadi favorit.
  Future<bool> toggle(String recipeId) async {
    final willFavorite = !isFavorite(recipeId);
    if (willFavorite) {
      await _dao.add(recipeId);
    } else {
      await _dao.remove(recipeId);
    }
    await load();
    return willFavorite;
  }

  /// DELETE dan kembalikan data lama untuk aksi Undo.
  Future<FavoriteRecipe?> remove(String recipeId) async {
    final index = _favorites.indexWhere((fav) => fav.recipe.id == recipeId);
    if (index < 0) return null;
    final removed = _favorites[index];
    await _dao.remove(recipeId);
    await load();
    return removed;
  }

  Future<void> restore(FavoriteRecipe favorite) async {
    await _dao.add(favorite.recipe.id, createdAt: favorite.createdAt);
    await load();
  }
}
