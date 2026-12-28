import 'package:sqflite/sqflite.dart';

import '../data/seed_catalog.dart';
import '../data/seed_recipe.dart';
import '../data/seed_recipes_ayam.dart';
import '../data/seed_recipes_bebek.dart';
import '../data/seed_recipes_ikan.dart';
import '../data/seed_recipes_sapi.dart';
import '../models/animal.dart';
import 'db_schema.dart';

/// Mengisi data katalog (4 hewan, 21 potongan, 63 resep).
///
/// Tabel `favorites` dan `shopping_items` sengaja TIDAK diisi:
/// keduanya hanya berisi data yang dibuat user.
abstract final class DbSeeder {
  static List<SeedRecipe> get allRecipes => [
    ...seedRecipesAyam,
    ...seedRecipesSapi,
    ...seedRecipesIkan,
    ...seedRecipesBebek,
  ];

  /// [animalIds] membatasi seeding ke hewan tertentu (dipakai migrasi).
  /// [conflictAlgorithm] `ignore` membuat seeding aman dijalankan ulang:
  /// baris yang sudah ada dilewati, bukan ditimpa.
  static Future<void> seed(
    DatabaseExecutor db, {
    Set<String>? animalIds,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    bool included(String animalId) =>
        animalIds == null || animalIds.contains(animalId);

    final cutToAnimal = {for (final cut in seedCuts) cut.id: cut.animalId};
    final recipes = allRecipes;

    final batch = db.batch();
    for (final seed in seedAnimals.where((a) => included(a.id))) {
      final cutCount = seedCuts.where((c) => c.animalId == seed.id).length;
      final recipeCount = recipes
          .where((r) => cutToAnimal[r.cutId] == seed.id)
          .length;
      batch.insert(
        DbTables.animals,
        Animal(
          id: seed.id,
          name: seed.name,
          category: seed.category,
          cutCount: cutCount,
          recipeCount: recipeCount,
          cutsPreview: seed.cutsPreview,
          imageAsset: seed.imageAsset,
        ).toMap(),
        conflictAlgorithm: conflictAlgorithm,
      );
    }

    for (final cut in seedCuts.where((c) => included(c.animalId))) {
      batch.insert(
        DbTables.cuts,
        cut.toMap(),
        conflictAlgorithm: conflictAlgorithm,
      );
    }

    for (final seed in recipes) {
      final animalId = cutToAnimal[seed.cutId];
      if (animalId == null) {
        throw StateError('Resep ${seed.code} memakai cut_id tidak dikenal.');
      }
      if (!included(animalId)) continue;
      batch.insert(
        DbTables.recipes,
        seed.toRecipe(animalId: animalId).toMap(),
        conflictAlgorithm: conflictAlgorithm,
      );
    }

    await batch.commit(noResult: true);
  }
}
