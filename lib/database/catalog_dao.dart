import '../models/animal.dart';
import '../models/meat_cut.dart';
import '../models/recipe.dart';
import 'database_helper.dart';
import 'db_schema.dart';

/// READ-only query untuk data katalog: hewan, potongan, resep & pencarian.
class CatalogDao {
  CatalogDao(this._helper);

  final DatabaseHelper _helper;

  static const String _recipeSelect =
      '''
      SELECT r.*, c.name AS cut_name, a.name AS animal_name
      FROM ${DbTables.recipes} r
      JOIN ${DbTables.cuts} c ON c.id = r.cut_id
      JOIN ${DbTables.animals} a ON a.id = r.animal_id
      ''';

  /// `SELECT * FROM animals [WHERE category = ?]`.
  Future<List<Animal>> getAnimals({String? category}) async {
    final db = await _helper.database;
    final rows = await db.query(
      DbTables.animals,
      where: category == null ? null : 'category = ?',
      whereArgs: category == null ? null : [category],
      orderBy: 'rowid',
    );
    return rows.map(Animal.fromMap).toList();
  }

  Future<Animal?> getAnimal(String id) async {
    final db = await _helper.database;
    final rows = await db.query(
      DbTables.animals,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : Animal.fromMap(rows.first);
  }

  Future<List<MeatCut>> getCutsByAnimal(String animalId) async {
    final db = await _helper.database;
    final rows = await db.query(
      DbTables.cuts,
      where: 'animal_id = ?',
      whereArgs: [animalId],
      orderBy: 'rowid',
    );
    return rows.map(MeatCut.fromMap).toList();
  }

  Future<List<Recipe>> getRecipesByCut(String cutId) async {
    final db = await _helper.database;
    final rows = await db.rawQuery(
      '$_recipeSelect WHERE r.cut_id = ? ORDER BY r.code',
      [cutId],
    );
    return rows.map(Recipe.fromMap).toList();
  }

  Future<Recipe?> getRecipe(String id) async {
    final db = await _helper.database;
    final rows = await db.rawQuery('$_recipeSelect WHERE r.id = ? LIMIT 1', [
      id,
    ]);
    return rows.isEmpty ? null : Recipe.fromMap(rows.first);
  }

  /// Cari resep berdasarkan judul, nama potongan, nama hewan, atau BAHAN.
  ///
  /// Setiap kata kunci harus cocok (AND); tiap kata boleh cocok ke salah satu
  /// kolom (OR). Urutan relevansi:
  ///  0. semua kata ada di judul resep,
  ///  1. semua kata ada di judul / potongan / hewan,
  ///  2. sisanya (minimal satu kata hanya cocok di daftar bahan),
  /// lalu urutan hewan (`a.rowid`) dan kode resep.
  Future<List<Recipe>> searchRecipes(String query, {String? category}) async {
    final patterns = _terms(query).map(_likePattern).toList();
    if (patterns.isEmpty) return const [];

    const title = r"r.title LIKE ? ESCAPE '\'";
    const catalog =
        r"(r.title LIKE ? ESCAPE '\' OR c.name LIKE ? ESCAPE '\' "
        r"OR a.name LIKE ? ESCAPE '\')";
    const anyColumn =
        r"(r.title LIKE ? ESCAPE '\' OR c.name LIKE ? ESCAPE '\' "
        r"OR a.name LIKE ? ESCAPE '\' OR r.ingredients_json LIKE ? ESCAPE '\')";

    String all(String clause) =>
        List.filled(patterns.length, clause).join(' AND ');
    List<String> repeat(int times) => [
      for (final pattern in patterns) ...List.filled(times, pattern),
    ];

    final where = [all(anyColumn), if (category != null) 'a.category = ?'];
    final db = await _helper.database;
    final rows = await db.rawQuery(
      '$_recipeSelect WHERE ${where.join(' AND ')} '
      'ORDER BY CASE WHEN ${all(title)} THEN 0 '
      'WHEN ${all(catalog)} THEN 1 ELSE 2 END, a.rowid, r.code',
      [...repeat(4), ?category, ...repeat(1), ...repeat(3)],
    );
    return rows.map(Recipe.fromMap).toList();
  }

  /// Cari potongan berdasarkan nama potongan atau nama hewan.
  Future<List<MeatCut>> searchCuts(String query, {String? category}) async {
    final terms = _terms(query);
    if (terms.isEmpty) return const [];

    final where = <String>[];
    final args = <Object?>[];
    for (final term in terms) {
      where.add(r"(c.name LIKE ? ESCAPE '\' OR a.name LIKE ? ESCAPE '\')");
      final pattern = _likePattern(term);
      args.addAll([pattern, pattern]);
    }
    if (category != null) {
      where.add('a.category = ?');
      args.add(category);
    }

    final db = await _helper.database;
    final rows = await db.rawQuery('''
      SELECT c.*, a.name AS animal_name
      FROM ${DbTables.cuts} c
      JOIN ${DbTables.animals} a ON a.id = c.animal_id
      WHERE ${where.join(' AND ')}
      ORDER BY a.rowid, c.rowid
      ''', args);
    return rows.map(MeatCut.fromMap).toList();
  }

  /// Jumlah baris per tabel (dipakai untuk verifikasi seeding).
  Future<Map<String, int>> tableCounts() async {
    final db = await _helper.database;
    final result = <String, int>{};
    for (final table in [
      DbTables.animals,
      DbTables.cuts,
      DbTables.recipes,
      DbTables.favorites,
      DbTables.shoppingItems,
    ]) {
      final rows = await db.rawQuery('SELECT COUNT(*) AS n FROM $table');
      result[table] = rows.first['n']! as int;
    }
    return result;
  }

  static List<String> _terms(String query) => query
      .trim()
      .split(RegExp(r'\s+'))
      // Kata tanpa huruf/angka (mis. `,` atau `"`) diabaikan agar tidak
      // mencocokkan tanda baca JSON pada kolom ingredients_json.
      .where((term) => _hasLetterOrDigit.hasMatch(term))
      .toList();

  static final RegExp _hasLetterOrDigit = RegExp(
    r'[\p{L}\p{N}]',
    unicode: true,
  );

  /// Escape karakter wildcard LIKE agar input user diperlakukan literal.
  static String _likePattern(String term) {
    final escaped = term
        .replaceAll(r'\', r'\\')
        .replaceAll('%', r'\%')
        .replaceAll('_', r'\_');
    return '%$escaped%';
  }
}
