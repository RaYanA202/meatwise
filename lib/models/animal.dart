/// Baris tabel `animals`.
class Animal {
  const Animal({
    required this.id,
    required this.name,
    required this.category,
    required this.cutCount,
    required this.recipeCount,
    required this.cutsPreview,
    required this.imageAsset,
  });

  final String id;
  final String name;

  /// `Unggas`, `Daging Merah`, atau `Seafood`.
  final String category;
  final int cutCount;
  final int recipeCount;
  final String cutsPreview;

  /// Ilustrasi line-art cream (untuk kartu Beranda & dasar Eksplorasi).
  final String imageAsset;

  /// Versi crimson dari ilustrasi yang sama, dipakai untuk efek sorot hotspot.
  String get highlightAsset => imageAsset.replaceFirst('_cream', '_red');

  /// Contoh: `Unggas · 5 Bagian · 15 Resep`.
  String get metaLine => '$category · $cutCount Bagian · $recipeCount Resep';

  factory Animal.fromMap(Map<String, Object?> map) => Animal(
    id: map['id']! as String,
    name: map['name']! as String,
    category: map['category']! as String,
    cutCount: map['cut_count']! as int,
    recipeCount: map['recipe_count']! as int,
    cutsPreview: map['cuts_preview']! as String,
    imageAsset: map['image_asset']! as String,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'name': name,
    'category': category,
    'cut_count': cutCount,
    'recipe_count': recipeCount,
    'cuts_preview': cutsPreview,
    'image_asset': imageAsset,
  };
}
