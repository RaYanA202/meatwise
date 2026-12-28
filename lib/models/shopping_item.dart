/// Baris tabel `shopping_items`.
class ShoppingItem {
  const ShoppingItem({
    this.id,
    this.recipeId,
    this.recipeTitle,
    this.servingsLabel,
    required this.itemText,
    this.isChecked = false,
    required this.createdAt,
  });

  /// `null` sebelum di-INSERT (AUTOINCREMENT).
  final int? id;

  /// `null` untuk item yang ditambah manual oleh user.
  final String? recipeId;
  final String? recipeTitle;
  final String? servingsLabel;
  final String itemText;
  final bool isChecked;
  final DateTime createdAt;

  bool get isManual => recipeId == null;

  ShoppingItem copyWith({String? itemText, bool? isChecked}) => ShoppingItem(
    id: id,
    recipeId: recipeId,
    recipeTitle: recipeTitle,
    servingsLabel: servingsLabel,
    itemText: itemText ?? this.itemText,
    isChecked: isChecked ?? this.isChecked,
    createdAt: createdAt,
  );

  factory ShoppingItem.fromMap(Map<String, Object?> map) => ShoppingItem(
    id: map['id']! as int,
    recipeId: map['recipe_id'] as String?,
    recipeTitle: map['recipe_title'] as String?,
    servingsLabel: map['servings_label'] as String?,
    itemText: map['item_text']! as String,
    isChecked: (map['is_checked']! as int) == 1,
    createdAt: DateTime.parse(map['created_at']! as String),
  );

  Map<String, Object?> toMap() => {
    'id': ?id,
    'recipe_id': recipeId,
    'recipe_title': recipeTitle,
    'servings_label': servingsLabel,
    'item_text': itemText,
    'is_checked': isChecked ? 1 : 0,
    'created_at': createdAt.toIso8601String(),
  };
}

/// Kumpulan item belanja yang berasal dari satu resep (atau item manual).
class ShoppingGroup {
  const ShoppingGroup({
    required this.recipeId,
    required this.recipeTitle,
    required this.servingsLabel,
    required this.items,
  });

  final String? recipeId;
  final String? recipeTitle;
  final String? servingsLabel;
  final List<ShoppingItem> items;

  bool get isManual => recipeId == null;
  int get checkedCount => items.where((item) => item.isChecked).length;

  /// Contoh: `DARI: AYAM BAKAR MADU (4 PORSI)`.
  String get headerLabel {
    if (isManual) return 'TAMBAHAN MANUAL';
    final servings = servingsLabel == null ? '' : ' ($servingsLabel)';
    return 'DARI: ${recipeTitle ?? 'Resep'}$servings'.toUpperCase();
  }
}
