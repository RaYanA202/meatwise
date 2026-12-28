import '../models/meat_cut.dart';
import 'asset_paths.dart';

/// Data master hewan. `cut_count` & `recipe_count` dihitung saat seeding
/// supaya selalu konsisten dengan isi tabel `cuts` dan `recipes`.
class SeedAnimal {
  const SeedAnimal({
    required this.id,
    required this.name,
    required this.category,
    required this.cutsPreview,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final String category;
  final String cutsPreview;
  final String imageAsset;
}

abstract final class AnimalCategory {
  static const String all = 'Semua';
  static const String poultry = 'Unggas';
  static const String redMeat = 'Daging Merah';
  static const String seafood = 'Seafood';

  static const List<String> filters = [all, poultry, redMeat, seafood];
}

const List<SeedAnimal> seedAnimals = [
  SeedAnimal(
    id: 'ayam',
    name: 'Ayam',
    category: AnimalCategory.poultry,
    cutsPreview: 'Dada, Sayap, Paha, Ceker',
    imageAsset: AssetPaths.ayam,
  ),
  SeedAnimal(
    id: 'sapi',
    name: 'Sapi',
    category: AnimalCategory.redMeat,
    cutsPreview: 'Has Dalam, Iga, Sandung Lamur',
    imageAsset: AssetPaths.sapi,
  ),
  SeedAnimal(
    id: 'ikan',
    name: 'Ikan',
    category: AnimalCategory.seafood,
    cutsPreview: 'Kepala, Fillet, Perut, Ekor',
    imageAsset: AssetPaths.ikan,
  ),
  SeedAnimal(
    id: 'bebek',
    name: 'Bebek',
    category: AnimalCategory.poultry,
    cutsPreview: 'Dada, Paha, Sayap, Leher',
    imageAsset: AssetPaths.bebek,
  ),
];

/// 21 potongan. Urutan list = urutan tampil (chip & bottom sheet).
const List<MeatCut> seedCuts = [
  // ---------------------------------------------------------------- AYAM
  MeatCut(
    id: 'ayam_dada',
    animalId: 'ayam',
    name: 'Dada',
    badge: 'Tinggi Protein',
    description:
        'Bagian dada rendah lemak dan tinggi protein. Teksturnya padat dan '
        'cepat matang, cocok digoreng tepung, disuwir, atau dibuat sate.',
    hotspotX: 0.32,
    hotspotY: 0.54,
  ),
  MeatCut(
    id: 'ayam_sayap',
    animalId: 'ayam',
    name: 'Sayap',
    badge: 'Renyah & Berbumbu',
    description:
        'Sayap berkulit banyak dengan daging tipis di antara tulang. Renyah '
        'saat digoreng dan paling nikmat dibalur saus berbumbu.',
    hotspotX: 0.52,
    hotspotY: 0.50,
  ),
  MeatCut(
    id: 'ayam_paha_atas',
    animalId: 'ayam',
    name: 'Paha Atas',
    badge: 'Juicy & Gurih',
    description:
        'Paha atas punya kadar lemak lebih tinggi sehingga dagingnya juicy '
        'dan gurih. Tetap lembap meski dibakar atau dimasak lama.',
    hotspotX: 0.53,
    hotspotY: 0.63,
  ),
  MeatCut(
    id: 'ayam_paha_bawah',
    animalId: 'ayam',
    name: 'Paha Bawah',
    badge: 'Empuk & Praktis',
    description:
        'Paha bawah (drumstick) berdaging empuk dengan satu tulang besar. '
        'Praktis dipegang, pas untuk digoreng, disemur, atau dimasak berkuah.',
    hotspotX: 0.55,
    hotspotY: 0.71,
  ),
  MeatCut(
    id: 'ayam_ceker',
    animalId: 'ayam',
    name: 'Ceker',
    badge: 'Kaya Kolagen',
    description:
        'Ceker kaya kolagen dan gelatin. Setelah dimasak lama teksturnya '
        'kenyal-lembut dan membuat kuah terasa kental serta gurih.',
    hotspotX: 0.56,
    hotspotY: 0.86,
  ),
  // ---------------------------------------------------------------- SAPI
  MeatCut(
    id: 'sapi_has_dalam',
    animalId: 'sapi',
    name: 'Has Dalam',
    badge: 'Paling Empuk',
    description:
        'Has dalam (tenderloin) adalah bagian paling empuk karena ototnya '
        'jarang bekerja. Ideal dimasak cepat seperti steak, tumis, dan sate.',
    hotspotX: 0.65,
    hotspotY: 0.40,
  ),
  MeatCut(
    id: 'sapi_paha_belakang',
    animalId: 'sapi',
    name: 'Paha Belakang',
    badge: 'Padat & Serat Panjang',
    description:
        'Paha belakang berserat panjang, padat, dan rendah lemak. Cocok '
        'untuk rendang, dendeng, dan empal yang dimasak perlahan.',
    hotspotX: 0.78,
    hotspotY: 0.43,
  ),
  MeatCut(
    id: 'sapi_buntut',
    animalId: 'sapi',
    name: 'Buntut',
    badge: 'Kaldu Kaya & Kolagen',
    description:
        'Buntut berupa ruas tulang berbalut daging dan kolagen. Dimasak lama '
        'menghasilkan kaldu pekat dan daging yang mudah lepas dari tulang.',
    hotspotX: 0.89,
    hotspotY: 0.49,
  ),
  MeatCut(
    id: 'sapi_sandung_lamur',
    animalId: 'sapi',
    name: 'Sandung Lamur',
    badge: 'Berlemak Gurih',
    description:
        'Sandung lamur (brisket) dari dada bawah, berlapis lemak yang gurih. '
        'Paling nikmat direbus atau di-braise lama hingga lemaknya lumer.',
    hotspotX: 0.56,
    hotspotY: 0.53,
  ),
  MeatCut(
    id: 'sapi_sengkel',
    animalId: 'sapi',
    name: 'Sengkel',
    badge: 'Kaya Urat & Kaldu',
    description:
        'Sengkel (shank) dari bagian kaki, kaya urat dan jaringan ikat. Saat '
        'direbus lama berubah kenyal dan membuat kaldu sangat gurih.',
    hotspotX: 0.38,
    hotspotY: 0.60,
  ),
  MeatCut(
    id: 'sapi_sampil',
    animalId: 'sapi',
    name: 'Sampil',
    badge: 'Cocok Masak Lama',
    description:
        'Sampil (chuck) dari bagian bahu dengan marbling ringan. Teksturnya '
        'agak liat sehingga pas untuk semur, stew, dan sup yang dimasak lama.',
    hotspotX: 0.40,
    hotspotY: 0.39,
  ),
  MeatCut(
    id: 'sapi_iga',
    animalId: 'sapi',
    name: 'Iga',
    badge: 'Gurih Bertulang',
    description:
        'Iga adalah daging di antara tulang rusuk dengan lapisan lemak gurih. '
        'Tulangnya menambah rasa pada sup, bakaran, maupun gorengan.',
    hotspotX: 0.53,
    hotspotY: 0.39,
  ),
  // ---------------------------------------------------------------- IKAN
  MeatCut(
    id: 'ikan_kepala',
    animalId: 'ikan',
    name: 'Kepala',
    badge: 'Kaya Kolagen',
    description:
        'Kepala ikan kaya kolagen, lemak, dan daging pipi yang lembut. '
        'Favorit untuk gulai dan sup karena membuat kuah gurih.',
    hotspotX: 0.264,
    hotspotY: 0.480,
  ),
  MeatCut(
    id: 'ikan_fillet',
    animalId: 'ikan',
    name: 'Daging Fillet',
    badge: 'Praktis Tanpa Duri',
    description:
        'Fillet adalah daging ikan tanpa tulang dan duri. Praktis, cepat '
        'matang, dan cocok digoreng, dikukus, maupun dipanggang.',
    hotspotX: 0.492,
    hotspotY: 0.440,
  ),
  MeatCut(
    id: 'ikan_perut',
    animalId: 'ikan',
    name: 'Perut',
    badge: 'Lembut & Kaya Omega-3',
    description:
        'Perut ikan berlemak dengan tekstur paling lembut dan kaya asam lemak '
        'omega-3. Lezat dipanggang, digoreng, atau dimasak berkuah.',
    hotspotX: 0.512,
    hotspotY: 0.560,
  ),
  MeatCut(
    id: 'ikan_ekor',
    animalId: 'ikan',
    name: 'Ekor',
    badge: 'Padat & Kenyal',
    description:
        'Bagian ekor berdaging padat dan kenyal dengan sedikit duri. Bentuknya '
        'kokoh sehingga tidak mudah hancur saat dibakar atau dimasak berbumbu.',
    hotspotX: 0.720,
    hotspotY: 0.500,
  ),
  // --------------------------------------------------------------- BEBEK
  MeatCut(
    id: 'bebek_dada',
    animalId: 'bebek',
    name: 'Dada',
    badge: 'Tebal & Kulit Krispi',
    description:
        'Daging dada bebek tebal dan kaya rasa dengan lapisan lemak khas di '
        'bawah kulit. Paling nikmat dipanggang hingga kulitnya garing '
        'sementara bagian dalamnya tetap juicy.',
    hotspotX: 0.32,
    hotspotY: 0.57,
  ),
  MeatCut(
    id: 'bebek_paha_atas',
    animalId: 'bebek',
    name: 'Paha Atas',
    badge: 'Empuk & Kaya Rasa',
    description:
        'Paha atas bebek bertekstur daging gelap yang gurih dan lembap. '
        'Tidak mudah kering meski dimasak lama dengan rempah pekat khas '
        'Nusantara.',
    hotspotX: 0.56,
    hotspotY: 0.64,
  ),
  MeatCut(
    id: 'bebek_paha_bawah',
    animalId: 'bebek',
    name: 'Paha Bawah',
    badge: 'Padat & Tahan Masak Lama',
    description:
        'Paha bawah (pentung) berotot padat dan kaya kolagen di sekitar '
        'tulang. Menjadi sangat lembut saat diungkep lama untuk goreng '
        'kremes, palekko, atau teknik confit.',
    hotspotX: 0.57,
    hotspotY: 0.73,
  ),
  MeatCut(
    id: 'bebek_sayap',
    animalId: 'bebek',
    name: 'Sayap',
    badge: 'Kenyal & Meresap Bumbu',
    description:
        'Sayap bebek lebih besar dan kenyal dibanding sayap ayam dengan '
        'kulit yang gurih. Cocok dimasak perlahan bersama kecap rempah, '
        'dibacem karamel, atau rica-rica pedas.',
    hotspotX: 0.55,
    hotspotY: 0.52,
  ),
  MeatCut(
    id: 'bebek_leher',
    animalId: 'bebek',
    name: 'Leher',
    badge: 'Gurih & Kulit Tebal',
    description:
        'Bagian favorit kuliner bebek Nusantara dengan kulit tebal dan '
        'daging gurih di sela ruas tulang. Sangat menyerap bumbu untuk '
        'digoreng sambal korek, tumis mercon, atau krengsengan petis.',
    hotspotX: 0.34,
    hotspotY: 0.32,
  ),
];
