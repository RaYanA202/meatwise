import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/seed_catalog.dart';
import '../database/catalog_dao.dart';
import '../models/animal.dart';
import '../models/meat_cut.dart';
import '../models/recipe.dart';

/// State Beranda: filter kategori, daftar hewan, dan pencarian real-time.
class CatalogProvider extends ChangeNotifier {
  CatalogProvider(this._dao);

  final CatalogDao _dao;

  List<Animal> _animals = const [];
  bool _loadingAnimals = true;
  String _category = AnimalCategory.all;

  String _query = '';
  List<Recipe> _recipeResults = const [];
  List<MeatCut> _cutResults = const [];
  bool _searching = false;
  Timer? _debounce;
  int _searchToken = 0;

  List<Animal> get animals => _animals;
  bool get isLoadingAnimals => _loadingAnimals;
  String get category => _category;
  String get query => _query;
  bool get hasQuery => _query.trim().isNotEmpty;
  bool get isSearching => _searching;
  List<Recipe> get recipeResults => _recipeResults;
  List<MeatCut> get cutResults => _cutResults;

  String? get _categoryFilter =>
      _category == AnimalCategory.all ? null : _category;

  Future<void> load() => _loadAnimals();

  Future<void> setCategory(String category) async {
    if (category == _category) return;
    _category = category;
    notifyListeners();
    await Future.wait([_loadAnimals(), if (hasQuery) _runSearch()]);
  }

  /// Dipanggil setiap kali teks search bar berubah.
  void setQuery(String value) {
    _query = value;
    _debounce?.cancel();
    if (!hasQuery) {
      _searchToken++;
      _recipeResults = const [];
      _cutResults = const [];
      _searching = false;
      notifyListeners();
      return;
    }
    _searching = true;
    notifyListeners();
    _debounce = Timer(const Duration(milliseconds: 180), _runSearch);
  }

  void clearSearch() => setQuery('');

  Future<void> _loadAnimals() async {
    _animals = await _dao.getAnimals(category: _categoryFilter);
    _loadingAnimals = false;
    notifyListeners();
  }

  Future<void> _runSearch() async {
    final token = ++_searchToken;
    final query = _query;
    final results = await Future.wait([
      _dao.searchRecipes(query, category: _categoryFilter),
      _dao.searchCuts(query, category: _categoryFilter),
    ]);
    // Abaikan hasil lama bila user sudah mengetik query baru.
    if (token != _searchToken) return;
    _recipeResults = results[0] as List<Recipe>;
    _cutResults = results[1] as List<MeatCut>;
    _searching = false;
    notifyListeners();
  }

  // Query langsung untuk layar Eksplorasi & Detail.
  Future<Animal?> fetchAnimal(String id) => _dao.getAnimal(id);
  Future<List<MeatCut>> fetchCuts(String animalId) =>
      _dao.getCutsByAnimal(animalId);
  Future<List<Recipe>> fetchRecipesByCut(String cutId) =>
      _dao.getRecipesByCut(cutId);
  Future<Recipe?> fetchRecipe(String id) => _dao.getRecipe(id);

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
