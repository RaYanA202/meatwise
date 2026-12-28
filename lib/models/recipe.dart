import 'dart:convert';

import '../utils/formatters.dart';

/// Baris tabel `recipes`. Bahan & langkah disimpan sebagai JSON array.
class Recipe {
  const Recipe({
    required this.id,
    required this.cutId,
    required this.animalId,
    required this.code,
    required this.title,
    required this.durationMinutes,
    required this.difficulty,
    required this.servings,
    required this.ingredients,
    required this.steps,
    required this.chefTip,
    required this.imageAsset,
    this.cutName,
    this.animalName,
  });

  final String id;
  final String cutId;
  final String animalId;
  final String code;
  final String title;
  final int durationMinutes;

  /// `Mudah`, `Sedang`, atau `Sulit`.
  final String difficulty;
  final int servings;
  final List<String> ingredients;
  final List<String> steps;
  final String chefTip;
  final String imageAsset;

  /// Terisi bila query melakukan JOIN ke `cuts` / `animals`.
  final String? cutName;
  final String? animalName;

  String get durationLabel => formatDuration(durationMinutes);
  String get servingsLabel => servingsLabelFor(servings);

  /// Label porsi yang konsisten di seluruh app & SQLite, mis. `4 Porsi`.
  static String servingsLabelFor(int servings) => '$servings Porsi';

  /// Contoh: `Paha Atas · Ayam · 45 menit · 4 Porsi`.
  String get metaLine =>
      [?cutName, ?animalName, durationLabel, servingsLabel].join(' · ');

  factory Recipe.fromMap(Map<String, Object?> map) => Recipe(
    id: map['id']! as String,
    cutId: map['cut_id']! as String,
    animalId: map['animal_id']! as String,
    code: map['code']! as String,
    title: map['title']! as String,
    durationMinutes: map['duration_minutes']! as int,
    difficulty: map['difficulty']! as String,
    servings: map['servings']! as int,
    ingredients: _decodeList(map['ingredients_json']),
    steps: _decodeList(map['steps_json']),
    chefTip: map['chef_tip']! as String,
    imageAsset: map['image_asset']! as String,
    cutName: map['cut_name'] as String?,
    animalName: map['animal_name'] as String?,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'cut_id': cutId,
    'animal_id': animalId,
    'code': code,
    'title': title,
    'duration_minutes': durationMinutes,
    'difficulty': difficulty,
    'servings': servings,
    'ingredients_json': jsonEncode(ingredients),
    'steps_json': jsonEncode(steps),
    'chef_tip': chefTip,
    'image_asset': imageAsset,
  };

  static List<String> _decodeList(Object? raw) {
    if (raw is! String || raw.isEmpty) return const [];
    return (jsonDecode(raw) as List<dynamic>).cast<String>();
  }
}
