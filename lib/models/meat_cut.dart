/// Baris tabel `cuts` (bagian/potongan daging pada satu hewan).
class MeatCut {
  const MeatCut({
    required this.id,
    required this.animalId,
    required this.name,
    required this.badge,
    required this.description,
    required this.hotspotX,
    required this.hotspotY,
    this.animalName,
  });

  final String id;
  final String animalId;
  final String name;
  final String badge;
  final String description;

  /// Koordinat proporsional (0.0 - 1.0) terhadap ilustrasi 2D.
  final double hotspotX;
  final double hotspotY;

  /// Terisi bila query melakukan JOIN ke tabel `animals`.
  final String? animalName;

  factory MeatCut.fromMap(Map<String, Object?> map) => MeatCut(
    id: map['id']! as String,
    animalId: map['animal_id']! as String,
    name: map['name']! as String,
    badge: map['badge']! as String,
    description: map['description']! as String,
    hotspotX: (map['hotspot_x']! as num).toDouble(),
    hotspotY: (map['hotspot_y']! as num).toDouble(),
    animalName: map['animal_name'] as String?,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'animal_id': animalId,
    'name': name,
    'badge': badge,
    'description': description,
    'hotspot_x': hotspotX,
    'hotspot_y': hotspotY,
  };
}
