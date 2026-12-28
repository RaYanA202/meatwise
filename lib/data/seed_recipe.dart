import '../models/recipe.dart';
import 'asset_paths.dart';

/// Bentuk ringkas data resep untuk seeding awal database.
class SeedRecipe {
  const SeedRecipe({
    required this.code,
    required this.cutId,
    required this.title,
    required this.minutes,
    required this.difficulty,
    required this.servings,
    required this.image,
    required this.ingredients,
    required this.steps,
    required this.tip,
  });

  final String code;
  final String cutId;
  final String title;
  final int minutes;
  final String difficulty;
  final int servings;

  /// Nama file di `assets/images/recipes/`.
  final String image;
  final List<String> ingredients;
  final List<String> steps;
  final String tip;

  Recipe toRecipe({required String animalId}) => Recipe(
    id: code.toLowerCase(),
    cutId: cutId,
    animalId: animalId,
    code: code,
    title: title,
    durationMinutes: minutes,
    difficulty: difficulty,
    servings: servings,
    ingredients: ingredients,
    steps: steps,
    chefTip: tip,
    imageAsset: '${AssetPaths.recipesDir}$image',
  );
}
