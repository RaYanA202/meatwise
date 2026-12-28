import 'recipe.dart';

/// Hasil JOIN `favorites` + `recipes` (+ `cuts`, `animals`).
class FavoriteRecipe {
  const FavoriteRecipe({required this.recipe, required this.createdAt});

  final Recipe recipe;
  final DateTime createdAt;

  factory FavoriteRecipe.fromMap(Map<String, Object?> map) => FavoriteRecipe(
    recipe: Recipe.fromMap(map),
    createdAt: DateTime.parse(map['favorited_at']! as String),
  );
}
