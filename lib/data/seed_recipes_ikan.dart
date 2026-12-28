import 'seed_recipe.dart';

/// 12 resep ikan (4 potongan x 3 resep).
const List<SeedRecipe> seedRecipesIkan = [
  // ----------------------------------------------------------- KEPALA
  SeedRecipe(
    code: 'I01',
    cutId: 'ikan_kepala',
    title: 'Gulai Kepala Kakap Khas Padang',
    minutes: 75,
    difficulty: 'Sedang',
    servings: 4,
    image: 'i01_gulai_kepala_kakap_padang.png',
    ingredients: [
      '1 buah kepala ikan kakap merah (± 1 kg), belah dua',
      '1 buah jeruk nipis',
      '1 liter santan sedang',
      '12 buah cabai merah keriting, haluskan',
      '10 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '3 cm kunyit, haluskan',
      '3 cm jahe, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '2 buah asam kandis',
      '2 buah tomat, potong',
      '1½ sdt garam',
    ],
    steps: [
      'Lumuri kepala ikan dengan air jeruk nipis dan garam, diamkan 15 menit '
          'lalu bilas.',
      'Tumis bumbu halus bersama serai dan daun jeruk hingga matang dan '
          'harum.',
      'Tuang santan dan masukkan asam kandis, masak sambil diaduk hingga '
          'mendidih.',
      'Masukkan kepala ikan, masak dengan api kecil 20–25 menit tanpa '
          'terlalu sering diaduk.',
      'Tambahkan tomat dan sisa garam, masak 5 menit.',
      'Sajikan hangat dengan nasi putih.',
    ],
    tip:
        'Goyangkan panci alih-alih mengaduk supaya kepala ikan tidak hancur di '
        'dalam kuah gulai.',
  ),
  SeedRecipe(
    code: 'I02',
    cutId: 'ikan_kepala',
    title: 'Sup Kepala Ikan Salmon Kuah Bening Asam Segar',
    minutes: 40,
    difficulty: 'Mudah',
    servings: 3,
    image: 'i02_sup_kepala_salmon_asam_segar.png',
    ingredients: [
      '2 buah kepala ikan salmon (± 800 g), belah',
      '1 buah jeruk nipis',
      '10 buah belimbing wuluh, potong',
      '2 buah tomat, potong',
      '5 buah cabai rawit utuh',
      '5 siung bawang merah, iris',
      '3 siung bawang putih, iris',
      '3 cm jahe, iris',
      '1 batang serai, memarkan',
      '3 lembar daun jeruk',
      '1 batang daun bawang, iris',
      '1 sdt garam',
    ],
    steps: [
      'Cuci kepala salmon, lumuri air jeruk nipis lalu bilas untuk mengurangi '
          'amis.',
      'Tumis bawang merah, bawang putih, dan jahe hingga harum.',
      'Tuang 1,2 liter air, masukkan serai dan daun jeruk, lalu didihkan.',
      'Masukkan kepala salmon dan belimbing wuluh, masak 10–12 menit dengan '
          'api sedang.',
      'Tambahkan tomat, cabai rawit, dan garam; masak 3 menit.',
      'Taburi daun bawang dan sajikan selagi panas.',
    ],
    tip:
        'Masukkan kepala salmon saat kuah sudah mendidih agar dagingnya tidak '
        'hancur dan kuah tetap bening.',
  ),
  SeedRecipe(
    code: 'I03',
    cutId: 'ikan_kepala',
    title: 'Kepala Ikan Bakar Kecap Bumbu Jimbaran',
    minutes: 50,
    difficulty: 'Sedang',
    servings: 3,
    image: 'i03_kepala_ikan_bakar_jimbaran.png',
    ingredients: [
      '1 buah kepala ikan kakap (± 800 g), belah dua',
      '1 buah jeruk nipis',
      '4 sdm kecap manis',
      '1 sdm mentega, lelehkan',
      '6 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '5 buah cabai merah keriting, haluskan',
      '3 butir kemiri, haluskan',
      '2 cm kunyit, haluskan',
      '1 sdt terasi bakar',
      '1 sdt gula merah',
      '1 sdt garam',
      '2 sdm minyak goreng',
    ],
    steps: [
      'Lumuri kepala ikan dengan air jeruk nipis dan garam, diamkan 15 menit.',
      'Tumis bumbu halus dan terasi hingga harum dan matang, lalu campur '
          'dengan kecap manis, gula merah, dan mentega leleh.',
      'Lumuri kepala ikan dengan setengah bumbu, diamkan 15 menit.',
      'Bakar kepala ikan di atas bara atau grill dengan api sedang, sisi '
          'dalam lebih dulu.',
      'Balik dan olesi sisa bumbu berulang kali hingga matang dan berkaramel, '
          'sekitar 20 menit.',
      'Sajikan dengan sambal matah dan plecing kangkung.',
    ],
    tip:
        'Olesi alat pemanggang dengan minyak dan gunakan jepitan ikan agar '
        'kepala ikan tidak lengket saat dibalik.',
  ),
  // ---------------------------------------------------- DAGING FILLET
  SeedRecipe(
    code: 'I04',
    cutId: 'ikan_fillet',
    title: 'Ikan Fillet Goreng Tepung Saus Asam Manis',
    minutes: 35,
    difficulty: 'Mudah',
    servings: 3,
    image: 'i04_fillet_goreng_asam_manis.png',
    ingredients: [
      '400 g fillet ikan dori atau kakap, potong 3 cm',
      '1 butir telur, kocok lepas',
      '100 g tepung serbaguna',
      '2 sdm maizena (1 sdt untuk pengental saus)',
      '1 buah bawang bombay, potong',
      '1 buah paprika merah, potong',
      '100 g nanas, potong',
      '1 buah wortel, iris korek api',
      '4 sdm saus tomat',
      '2 sdm saus sambal',
      '1 sdm gula pasir',
      '1 sdt garam',
      '½ sdt merica bubuk',
      '500 ml minyak goreng',
    ],
    steps: [
      'Bumbui fillet dengan sebagian garam dan merica, celup ke telur lalu '
          'gulingkan ke campuran tepung serbaguna dan maizena.',
      'Goreng fillet dalam minyak panas hingga kuning keemasan dan renyah, '
          'tiriskan.',
      'Tumis bawang bombay hingga harum, masukkan wortel dan paprika.',
      'Tuang saus tomat, saus sambal, gula, sisa garam, dan 150 ml air; '
          'didihkan.',
      'Masukkan nanas dan larutan 1 sdt maizena, masak hingga saus '
          'mengental.',
      'Siram saus di atas ikan goreng sesaat sebelum disajikan.',
    ],
    tip:
        'Goreng fillet dua kali (double fry) supaya lapisan tepung tetap renyah '
        'meski disiram saus.',
  ),
  SeedRecipe(
    code: 'I05',
    cutId: 'ikan_fillet',
    title: 'Ikan Fillet Kukus Jahe Kecap Asin',
    minutes: 25,
    difficulty: 'Mudah',
    servings: 2,
    image: 'i05_fillet_kukus_jahe_kecap_asin.png',
    ingredients: [
      '2 potong fillet ikan kakap atau dori (± 300 g)',
      '4 cm jahe, iris korek api',
      '2 batang daun bawang, iris panjang',
      '1 buah cabai merah, iris',
      '3 sdm kecap asin',
      '1 sdm saus tiram',
      '1 sdt gula pasir',
      '½ sdt garam',
      '1 sdm minyak wijen',
      '2 sdm minyak goreng',
    ],
    steps: [
      'Lumuri fillet dengan garam, letakkan di piring tahan panas, lalu '
          'taburi separuh jahe.',
      'Kukus ikan dalam kukusan yang sudah panas selama 8–10 menit.',
      'Campur kecap asin, saus tiram, gula, dan 2 sdm air panas sebagai '
          'saus.',
      'Buang air yang keluar dari ikan, lalu siram ikan dengan saus.',
      'Taburi sisa jahe, daun bawang, dan cabai merah di atas ikan.',
      'Panaskan minyak goreng dan minyak wijen hingga berasap, siramkan ke '
          'atas ikan hingga berdesis.',
    ],
    tip:
        'Jangan mengukus terlalu lama. Fillet matang sempurna saat dagingnya '
        'putih buram dan mudah terkelupas.',
  ),
  SeedRecipe(
    code: 'I06',
    cutId: 'ikan_fillet',
    title: 'Ikan Fillet Sambal Matah Crispy',
    minutes: 30,
    difficulty: 'Mudah',
    servings: 3,
    image: 'i06_fillet_sambal_matah_crispy.png',
    ingredients: [
      '400 g fillet ikan dori atau tuna',
      '1 buah jeruk nipis',
      '100 g tepung bumbu serbaguna',
      '10 siung bawang merah, iris tipis',
      '10 buah cabai rawit, iris',
      '3 batang serai (bagian putih), iris tipis',
      '4 lembar daun jeruk, iris halus',
      '1 sdt terasi bakar',
      '1 buah jeruk limau',
      '1½ sdt garam',
      '4 sdm minyak kelapa',
      '500 ml minyak goreng',
    ],
    steps: [
      'Lumuri fillet dengan air jeruk nipis dan 1 sdt garam, diamkan 10 menit.',
      'Balut fillet dengan tepung bumbu, lalu goreng hingga kering keemasan.',
      'Campur bawang merah, cabai rawit, serai, dan daun jeruk di mangkuk.',
      'Tambahkan terasi bakar, sisa garam, dan perasan jeruk limau; remas '
          'perlahan.',
      'Siram dengan minyak kelapa panas, aduk rata.',
      'Tata ikan crispy di piring dan beri sambal matah di atasnya.',
    ],
    tip:
        'Panaskan minyak kelapa hingga berasap tipis agar aroma sambal matah '
        'lebih harum khas Bali.',
  ),
  // ------------------------------------------------------------ PERUT
  SeedRecipe(
    code: 'I07',
    cutId: 'ikan_perut',
    title: 'Pindang Perut Ikan Patin Kuah Kuning',
    minutes: 45,
    difficulty: 'Sedang',
    servings: 4,
    image: 'i07_pindang_perut_patin_kuning.png',
    ingredients: [
      '600 g perut ikan patin, potong-potong',
      '1 buah jeruk nipis',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '4 cm kunyit, haluskan',
      '2 cm jahe, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '3 cm lengkuas, memarkan',
      '2 buah tomat hijau, potong',
      '10 buah cabai rawit utuh',
      '2 sdm air asam jawa',
      '1 ikat daun kemangi',
      '1½ sdt garam',
    ],
    steps: [
      'Lumuri perut patin dengan air jeruk nipis dan garam, diamkan 15 menit '
          'lalu bilas.',
      'Tumis bumbu halus bersama serai, daun jeruk, dan lengkuas hingga '
          'harum.',
      'Tuang 1,2 liter air dan air asam jawa, lalu didihkan.',
      'Masukkan potongan patin, masak dengan api sedang 10–15 menit.',
      'Tambahkan tomat hijau, cabai rawit, dan sisa garam; masak 5 menit.',
      'Matikan api, masukkan kemangi, lalu sajikan.',
    ],
    tip:
        'Perut patin sangat lembut. Masukkan setelah kuah mendidih dan jangan '
        'diaduk keras agar tidak hancur.',
  ),
  SeedRecipe(
    code: 'I08',
    cutId: 'ikan_perut',
    title: 'Perut Ikan Salmon Panggang Teriyaki',
    minutes: 30,
    difficulty: 'Mudah',
    servings: 2,
    image: 'i08_perut_salmon_panggang_teriyaki.png',
    ingredients: [
      '400 g perut ikan salmon (salmon belly)',
      '4 sdm kecap asin Jepang (shoyu)',
      '2 sdm mirin',
      '1 sdm madu',
      '1 cm jahe, parut',
      '1 siung bawang putih, parut',
      '½ sdt garam',
      '1 sdt wijen sangrai',
      '1 batang daun bawang, iris',
    ],
    steps: [
      'Campur shoyu, mirin, madu, jahe, dan bawang putih untuk saus teriyaki.',
      'Taburi salmon dengan sedikit garam, lalu marinasi dengan setengah '
          'saus selama 15 menit.',
      'Panaskan oven atau air fryer ke 200°C, atau gunakan teflon anti '
          'lengket.',
      'Panggang salmon belly 8–10 menit hingga lemaknya berdesis dan '
          'permukaannya kecokelatan.',
      'Masak sisa saus di panci kecil hingga mengental, lalu oleskan ke '
          'salmon.',
      'Taburi wijen dan daun bawang, sajikan dengan nasi hangat.',
    ],
    tip:
        'Panggang sisi kulit lebih dulu. Lemak dari perut salmon akan keluar '
        'dan membuat kulitnya garing.',
  ),
  SeedRecipe(
    code: 'I09',
    cutId: 'ikan_perut',
    title: 'Perut Ikan Goreng Sambal Dabu-Dabu',
    minutes: 30,
    difficulty: 'Mudah',
    servings: 3,
    image: 'i09_perut_goreng_sambal_dabu_dabu.png',
    ingredients: [
      '500 g perut ikan patin atau tuna, potong',
      '1 buah jeruk nipis',
      '½ sdt kunyit bubuk',
      '10 buah cabai rawit merah, iris',
      '6 siung bawang merah, iris',
      '2 buah tomat merah, potong dadu kecil',
      '2 buah jeruk kasturi',
      '5 lembar daun kemangi',
      '1½ sdt garam',
      '3 sdm minyak kelapa',
      '500 ml minyak goreng',
    ],
    steps: [
      'Lumuri perut ikan dengan air jeruk nipis, 1 sdt garam, dan kunyit '
          'bubuk; diamkan 15 menit.',
      'Goreng ikan dalam minyak panas hingga kering kecokelatan, tiriskan.',
      'Campur cabai rawit, bawang merah, tomat, dan kemangi di mangkuk.',
      'Tambahkan sisa garam dan perasan jeruk kasturi, aduk rata.',
      'Siram campuran sambal dengan minyak kelapa panas.',
      'Sajikan ikan goreng dengan sambal dabu-dabu di atasnya.',
    ],
    tip:
        'Tutup wajan saat menggoreng karena perut ikan berlemak tinggi dan '
        'minyaknya mudah meletup.',
  ),
  // ------------------------------------------------------------- EKOR
  SeedRecipe(
    code: 'I10',
    cutId: 'ikan_ekor',
    title: 'Pesmol Ekor Ikan Nila / Kakap Bumbu Kuning',
    minutes: 45,
    difficulty: 'Sedang',
    servings: 4,
    image: 'i10_pesmol_ekor_bumbu_kuning.png',
    ingredients: [
      '600 g potongan ekor ikan nila atau kakap',
      '1 buah jeruk nipis',
      '8 siung bawang merah utuh, kupas',
      '10 buah cabai rawit utuh',
      '5 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '4 cm kunyit, haluskan',
      '2 cm jahe, haluskan',
      '1 batang serai, memarkan',
      '2 lembar daun salam',
      '1 sdm cuka masak',
      '1 sdt gula pasir',
      '1½ sdt garam',
      '500 ml minyak goreng',
    ],
    steps: [
      'Lumuri ekor ikan dengan jeruk nipis dan 1 sdt garam, lalu goreng '
          'hingga kering dan tiriskan.',
      'Tumis bumbu halus bersama serai dan daun salam hingga harum.',
      'Masukkan bawang merah utuh dan cabai rawit, tumis sebentar.',
      'Tuang 300 ml air, cuka, gula, dan sisa garam; masak hingga mendidih.',
      'Masukkan ekor ikan goreng, masak 5–7 menit hingga bumbu meresap dan '
          'kuah agak menyusut.',
      'Sajikan dengan nasi hangat.',
    ],
    tip:
        'Bawang merah dan cabai rawit utuh adalah ciri khas pesmol Sunda. '
        'Masukkan utuh agar teksturnya tetap renyah.',
  ),
  SeedRecipe(
    code: 'I11',
    cutId: 'ikan_ekor',
    title: 'Ekor Ikan Tenggiri Masak Tauco Pedas',
    minutes: 40,
    difficulty: 'Sedang',
    servings: 3,
    image: 'i11_ekor_tenggiri_masak_tauco.png',
    ingredients: [
      '500 g ekor ikan tenggiri, potong 3 cm',
      '1 buah jeruk nipis',
      '3 sdm tauco Medan',
      '8 buah cabai merah besar, iris serong',
      '10 buah cabai rawit',
      '1 buah tomat hijau, potong',
      '6 siung bawang merah, iris',
      '4 siung bawang putih, iris',
      '2 cm lengkuas, memarkan',
      '2 lembar daun salam',
      '1 sdm gula merah',
      '½ sdt garam',
      '500 ml minyak goreng',
    ],
    steps: [
      'Lumuri ikan dengan jeruk nipis dan garam, goreng setengah kering lalu '
          'tiriskan.',
      'Tumis bawang merah, bawang putih, lengkuas, dan daun salam hingga '
          'harum.',
      'Masukkan tauco, aduk hingga aromanya keluar.',
      'Tambahkan cabai merah, cabai rawit, gula merah, dan 250 ml air; '
          'didihkan.',
      'Masukkan ikan dan tomat hijau, masak 5–7 menit hingga kuah menyusut.',
      'Koreksi rasa, lalu sajikan.',
    ],
    tip: 'Tauco sudah cukup asin. Cicipi kuah dulu sebelum menambahkan garam.',
  ),
  SeedRecipe(
    code: 'I12',
    cutId: 'ikan_ekor',
    title: 'Ekor Ikan Bakar Bumbu Rica-Rica',
    minutes: 45,
    difficulty: 'Sedang',
    servings: 3,
    image: 'i12_ekor_ikan_bakar_rica_rica.png',
    ingredients: [
      '600 g ekor ikan kakap atau tuna',
      '1 buah jeruk nipis',
      '12 buah cabai merah keriting, haluskan',
      '10 buah cabai rawit merah, haluskan',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '4 cm jahe, haluskan',
      '1 buah tomat',
      '2 batang serai, iris',
      '4 lembar daun jeruk, iris halus',
      '1 ikat daun kemangi',
      '1 sdt garam',
      '1 sdt gula pasir',
      '3 sdm minyak goreng',
    ],
    steps: [
      'Lumuri ekor ikan dengan air jeruk nipis dan garam, diamkan 15 menit.',
      'Haluskan tomat bersama bumbu, lalu tumis dengan serai dan daun jeruk '
          'hingga matang dan harum; bumbui gula.',
      'Ambil setengah bumbu, lumurkan ke ikan, diamkan 10 menit.',
      'Bakar ikan di atas grill atau teflon 8–10 menit per sisi sambil '
          'dioles bumbu.',
      'Masukkan kemangi ke sisa bumbu rica, aduk sebentar.',
      'Siram ikan bakar dengan sisa bumbu rica dan sajikan.',
    ],
    tip:
        'Bumbu rica khas Manado wajib pedas dan harum jahe. Tambah jahe bila '
        'ingin rasa lebih hangat.',
  ),
];
