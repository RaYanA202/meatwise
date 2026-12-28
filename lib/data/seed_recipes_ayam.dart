import 'seed_recipe.dart';

/// 15 resep ayam (5 potongan x 3 resep).
const List<SeedRecipe> seedRecipesAyam = [
  // ------------------------------------------------------------- DADA
  SeedRecipe(
    code: 'A07',
    cutId: 'ayam_dada',
    title: 'Chicken Katsu',
    minutes: 30,
    difficulty: 'Mudah',
    servings: 2,
    image: 'a07_chicken_katsu.png',
    ingredients: [
      '2 potong dada ayam fillet (± 400 g)',
      '1 sdt garam',
      '½ sdt merica bubuk',
      '50 g tepung terigu',
      '1 butir telur, kocok lepas',
      '100 g tepung panir panko',
      '500 ml minyak goreng',
      '150 g kol, iris tipis',
      '3 sdm saus tonkatsu',
    ],
    steps: [
      'Belah dada ayam secara horizontal, lalu pukul-pukul dengan ulekan '
          'hingga tebalnya rata sekitar 1 cm.',
      'Lumuri ayam dengan garam dan merica, diamkan 10 menit.',
      'Gulingkan ayam ke tepung terigu, celup ke telur kocok, lalu balut '
          'rata dengan tepung panir sambil ditekan-tekan.',
      'Panaskan minyak hingga 170°C, goreng ayam dengan api sedang 4–5 menit '
          'per sisi hingga kuning keemasan.',
      'Angkat dan tiriskan di rak kawat selama 2 menit agar tetap renyah.',
      'Potong katsu melintang, sajikan bersama kol iris dan saus tonkatsu.',
    ],
    tip:
        'Simpan ayam yang sudah dibalut panir di kulkas 15 menit sebelum '
        'digoreng supaya lapisan tepung tidak mudah lepas.',
  ),
  SeedRecipe(
    code: 'A08',
    cutId: 'ayam_dada',
    title: 'Ayam Suwir Pedas Kemangi',
    minutes: 35,
    difficulty: 'Mudah',
    servings: 3,
    image: 'a08_ayam_suwir_pedas_kemangi.png',
    ingredients: [
      '400 g dada ayam',
      '2 lembar daun salam',
      '1 ikat daun kemangi, petik daunnya',
      '8 siung bawang merah',
      '4 siung bawang putih',
      '10 buah cabai rawit merah',
      '5 buah cabai merah keriting',
      '1 batang serai, memarkan',
      '1 sdt garam',
      '1 sdt gula pasir',
      '3 sdm minyak goreng',
    ],
    steps: [
      'Rebus dada ayam bersama daun salam dan sedikit garam selama 20 menit '
          'hingga matang, angkat lalu suwir-suwir.',
      'Haluskan bawang merah, bawang putih, cabai rawit, dan cabai keriting.',
      'Panaskan minyak, tumis bumbu halus bersama serai hingga harum dan '
          'matang.',
      'Masukkan ayam suwir, aduk rata, lalu tambahkan 50 ml air kaldu '
          'rebusan ayam.',
      'Bumbui dengan garam dan gula, masak hingga bumbu meresap dan agak '
          'kering.',
      'Matikan api, masukkan daun kemangi, aduk sebentar lalu sajikan.',
    ],
    tip:
        'Gunakan air kaldu bekas rebusan ayam supaya suwiran tetap lembap dan '
        'rasanya lebih gurih.',
  ),
  SeedRecipe(
    code: 'A09',
    cutId: 'ayam_dada',
    title: 'Sate Taichan',
    minutes: 40,
    difficulty: 'Sedang',
    servings: 3,
    image: 'a09_sate_taichan.png',
    ingredients: [
      '500 g dada ayam fillet, potong dadu 2 cm',
      '5 siung bawang putih (3 untuk marinasi, 2 untuk sambal)',
      '2 buah jeruk nipis',
      '1½ sdt garam',
      '2 sdm minyak goreng',
      '15 buah cabai rawit merah',
      '3 buah cabai merah keriting',
      '20 tusuk sate',
    ],
    steps: [
      'Lumuri ayam dengan 3 siung bawang putih halus, air 1 jeruk nipis, '
          '1 sdt garam, dan minyak; diamkan 20 menit.',
      'Tusuk ayam, masing-masing 4–5 potong per tusuk.',
      'Rebus cabai rawit, cabai keriting, dan 2 siung bawang putih selama '
          '3 menit, lalu haluskan bersama sisa garam.',
      'Panggang sate di atas bara atau teflon bergaris dengan api sedang '
          '8–10 menit sambil dibolak-balik.',
      'Olesi sate dengan sisa bumbu marinasi saat dipanggang agar tidak '
          'kering.',
      'Sajikan sate dengan sambal dan potongan jeruk nipis.',
    ],
    tip:
        'Jangan memanggang terlalu lama. Sate taichan terbaik berwarna putih '
        'pucat dengan sedikit gosong di tepinya sehingga tetap juicy.',
  ),
  // -------------------------------------------------------- PAHA ATAS
  SeedRecipe(
    code: 'A01',
    cutId: 'ayam_paha_atas',
    title: 'Ayam Bakar Madu',
    minutes: 60,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a01_ayam_bakar_madu.png',
    ingredients: [
      '8 potong paha atas ayam (± 1 kg)',
      '3 sdm madu',
      '3 sdm kecap manis',
      '1 sdm margarin, lelehkan',
      '1 buah jeruk nipis',
      '2 lembar daun salam',
      '6 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '3 butir kemiri sangrai, haluskan',
      '2 cm jahe, haluskan',
      '1 sdt ketumbar bubuk',
      '1 sdt garam',
    ],
    steps: [
      'Lumuri ayam dengan air jeruk nipis, diamkan 10 menit lalu bilas.',
      'Tumis bumbu halus dan daun salam hingga harum, masukkan ayam dan '
          'aduk rata.',
      'Tuang 300 ml air, masak dengan api kecil 25–30 menit hingga air '
          'menyusut dan bumbu meresap.',
      'Campur madu, kecap manis, dan margarin leleh sebagai bahan olesan.',
      'Bakar ayam di atas teflon atau arang sambil dioles campuran madu, '
          'bolak-balik hingga kecokelatan dan berkaramel.',
      'Sajikan hangat dengan nasi, lalapan, dan sambal.',
    ],
    tip:
        'Oleskan madu di tahap akhir pembakaran saja, karena madu cepat gosong '
        'bila dioles sejak awal.',
  ),
  SeedRecipe(
    code: 'A02',
    cutId: 'ayam_paha_atas',
    title: 'Ayam Teriyaki (Fillet)',
    minutes: 25,
    difficulty: 'Mudah',
    servings: 3,
    image: 'a02_ayam_teriyaki.png',
    ingredients: [
      '500 g paha atas ayam fillet, potong 2 cm',
      '4 sdm kecap asin Jepang (shoyu)',
      '2 sdm mirin',
      '1 sdm gula palem',
      '1 sdm madu',
      '3 siung bawang putih, cincang',
      '1 cm jahe, parut',
      '1 buah bawang bombay, iris',
      '1 sdt maizena, larutkan dengan 2 sdm air',
      '1 sdm minyak wijen',
      '1 sdt wijen sangrai',
    ],
    steps: [
      'Campur shoyu, mirin, gula palem, madu, dan jahe parut sebagai saus '
          'teriyaki.',
      'Marinasi ayam dengan 3 sdm saus teriyaki selama 15 menit.',
      'Panaskan minyak wijen, tumis bawang putih dan bawang bombay hingga '
          'layu.',
      'Masukkan ayam, masak dengan api besar hingga permukaannya kecokelatan.',
      'Tuang sisa saus dan larutan maizena, masak hingga saus mengental dan '
          'mengilap.',
      'Taburi wijen sangrai, sajikan dengan nasi hangat.',
    ],
    tip:
        'Pakai paha atas fillet yang masih berkulit. Lemak kulitnya membuat '
        'saus lebih mengilap dan daging tidak kering.',
  ),
  SeedRecipe(
    code: 'A03',
    cutId: 'ayam_paha_atas',
    title: 'Ayam Goreng Lengkuas',
    minutes: 70,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a03_ayam_goreng_lengkuas.png',
    ingredients: [
      '1 kg paha atas ayam',
      '200 g lengkuas, parut kasar',
      '2 batang serai, memarkan',
      '3 lembar daun salam',
      '4 lembar daun jeruk',
      '8 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '2 cm kunyit, haluskan',
      '1 sdt ketumbar',
      '1 sdt garam',
      '750 ml minyak goreng',
    ],
    steps: [
      'Tumis bumbu halus bersama serai, daun salam, dan daun jeruk hingga '
          'harum.',
      'Masukkan ayam dan lengkuas parut, aduk hingga ayam berubah warna.',
      'Tuang 700 ml air dan garam, ungkep dengan api kecil 35–40 menit '
          'hingga air habis.',
      'Pisahkan ayam dari serundeng lengkuas.',
      'Goreng ayam dalam minyak panas hingga kecokelatan, angkat.',
      'Goreng serundeng lengkuas sebentar hingga kering dan renyah, lalu '
          'taburkan di atas ayam.',
    ],
    tip:
        'Goreng serundeng dengan api kecil dan segera saring begitu kecokelatan '
        'supaya tidak pahit.',
  ),
  // ------------------------------------------------------- PAHA BAWAH
  SeedRecipe(
    code: 'A04',
    cutId: 'ayam_paha_bawah',
    title: 'Ayam Goreng Tepung Krispi',
    minutes: 45,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a04_ayam_goreng_tepung_krispi.png',
    ingredients: [
      '8 potong paha bawah ayam',
      '250 ml susu cair',
      '1 sdm air jeruk nipis',
      '1½ sdt garam',
      '200 g tepung terigu protein sedang',
      '50 g tepung maizena',
      '1 sdt bawang putih bubuk',
      '1 sdt paprika bubuk',
      '½ sdt merica bubuk',
      '½ sdt baking powder',
      '1 liter minyak goreng',
    ],
    steps: [
      'Rendam ayam dalam campuran susu, air jeruk nipis, dan 1 sdt garam '
          'minimal 30 menit di kulkas.',
      'Campur terigu, maizena, bawang putih bubuk, paprika, merica, baking '
          'powder, dan sisa garam.',
      'Angkat ayam dari rendaman, gulingkan ke tepung sambil dicubit-cubit '
          'agar keriting.',
      'Celupkan sebentar ke air es, lalu gulingkan kembali ke tepung.',
      'Goreng dalam minyak 160°C dengan api sedang-kecil 12–15 menit hingga '
          'matang sampai ke tulang.',
      'Besarkan api di menit terakhir agar kulit renyah, tiriskan dan '
          'sajikan.',
    ],
    tip:
        'Goreng dengan minyak yang merendam seluruh ayam (deep fry) supaya '
        'matang merata dan kulitnya keriting renyah.',
  ),
  SeedRecipe(
    code: 'A05',
    cutId: 'ayam_paha_bawah',
    title: 'Semur Ayam Kecap',
    minutes: 50,
    difficulty: 'Mudah',
    servings: 4,
    image: 'a05_semur_ayam_kecap.png',
    ingredients: [
      '8 potong paha bawah ayam',
      '6 sdm kecap manis',
      '1 buah tomat, potong-potong',
      '2 cm kayu manis',
      '2 butir cengkeh',
      '¼ butir pala, parut',
      '2 lembar daun salam',
      '8 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '3 butir kemiri sangrai, haluskan',
      '½ sdt merica butiran',
      '1 sdt garam',
      '1 sdm bawang goreng',
    ],
    steps: [
      'Goreng ayam setengah matang hingga kulitnya kecokelatan, tiriskan.',
      'Tumis bumbu halus bersama kayu manis, cengkeh, dan daun salam hingga '
          'harum.',
      'Masukkan ayam, kecap manis, pala, dan garam; aduk rata.',
      'Tuang 500 ml air, masak dengan api kecil 25–30 menit hingga kuah '
          'menyusut dan mengental.',
      'Tambahkan tomat 5 menit sebelum diangkat, lalu koreksi rasa.',
      'Sajikan dengan taburan bawang goreng.',
    ],
    tip:
        'Semur makin sedap bila didiamkan semalam di kulkas lalu dipanaskan '
        'kembali keesokan harinya.',
  ),
  SeedRecipe(
    code: 'A06',
    cutId: 'ayam_paha_bawah',
    title: 'Ayam Woku Kemangi',
    minutes: 45,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a06_ayam_woku_kemangi.png',
    ingredients: [
      '8 potong paha bawah ayam',
      '1 ikat daun kemangi',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk, sobek',
      '1 lembar daun kunyit, simpulkan',
      '2 buah tomat merah, potong',
      '2 batang daun bawang, iris',
      '1 buah jeruk nipis',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '10 buah cabai merah keriting, haluskan',
      '8 buah cabai rawit, haluskan',
      '3 cm kunyit, haluskan',
      '2 cm jahe, haluskan',
      '1 sdt garam',
    ],
    steps: [
      'Lumuri ayam dengan air jeruk nipis dan garam, diamkan 10 menit.',
      'Tumis bumbu halus bersama serai, daun jeruk, dan daun kunyit hingga '
          'harum dan matang.',
      'Masukkan ayam, aduk hingga berubah warna dan terbalut bumbu.',
      'Tuang 400 ml air, masak dengan api sedang 25 menit hingga ayam empuk '
          'dan kuah menyusut.',
      'Masukkan tomat dan daun bawang, masak 3 menit.',
      'Matikan api, masukkan kemangi, aduk sebentar lalu sajikan.',
    ],
    tip:
        'Masukkan kemangi paling akhir setelah api dimatikan agar aroma khas '
        'Manado-nya tetap segar.',
  ),
  // ------------------------------------------------------------ CEKER
  SeedRecipe(
    code: 'A10',
    cutId: 'ayam_ceker',
    title: 'Ceker Mercon',
    minutes: 60,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a10_ceker_mercon.png',
    ingredients: [
      '500 g ceker ayam, potong kukunya',
      '25 buah cabai rawit merah, haluskan',
      '6 buah cabai merah keriting, haluskan',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '2 cm kencur, haluskan',
      '3 lembar daun jeruk',
      '2 lembar daun salam',
      '1 batang serai, memarkan',
      '2 sdm kecap manis',
      '1 sdt garam',
      '1 sdt gula pasir',
      '3 sdm minyak goreng',
    ],
    steps: [
      'Rebus ceker 5 menit lalu buang airnya, kemudian rebus kembali dengan '
          'air baru selama 30 menit hingga empuk.',
      'Tumis bumbu halus bersama daun jeruk, daun salam, dan serai hingga '
          'matang dan berminyak.',
      'Masukkan ceker rebus, aduk hingga terbalut bumbu.',
      'Tuang 400 ml air, kecap manis, garam, dan gula.',
      'Masak dengan api kecil 15–20 menit hingga kuah menyusut dan bumbu '
          'meresap.',
      'Koreksi tingkat pedasnya, sajikan selagi hangat.',
    ],
    tip:
        'Buang air rebusan pertama untuk menghilangkan bau amis dan kotoran, '
        'sehingga ceker lebih bersih.',
  ),
  SeedRecipe(
    code: 'A11',
    cutId: 'ayam_ceker',
    title: 'Dimsum Ceker (Saus Tausi)',
    minutes: 120,
    difficulty: 'Sulit',
    servings: 3,
    image: 'a11_dimsum_ceker_tausi.png',
    ingredients: [
      '500 g ceker ayam, potong kukunya',
      '2 sdm tausi (kedelai hitam fermentasi), cincang',
      '4 siung bawang putih, cincang',
      '2 cm jahe, iris',
      '2 sdm saus tiram',
      '1 sdm kecap asin',
      '1 sdt minyak wijen',
      '1 sdt gula pasir',
      '1 buah cabai merah, iris',
      '1 sdm maizena',
      '750 ml minyak goreng',
    ],
    steps: [
      'Rebus ceker bersama jahe selama 10 menit, tiriskan dan keringkan '
          'dengan tisu dapur.',
      'Goreng ceker dalam minyak panas dengan wajan tertutup hingga '
          'kecokelatan dan kulitnya mengembang.',
      'Rendam ceker goreng dalam air es selama 1 jam hingga kulitnya '
          'berkerut.',
      'Tumis bawang putih dan tausi, lalu campurkan ke ceker bersama saus '
          'tiram, kecap asin, minyak wijen, gula, dan maizena.',
      'Tata ceker di mangkuk tahan panas, beri irisan cabai merah.',
      'Kukus dengan api sedang selama 30 menit hingga ceker sangat empuk.',
    ],
    tip:
        'Teknik goreng lalu rendam air es adalah kunci kulit ceker yang keriput '
        'dan lembut seperti di restoran dimsum.',
  ),
  SeedRecipe(
    code: 'A12',
    cutId: 'ayam_ceker',
    title: 'Sop Ceker Bening',
    minutes: 75,
    difficulty: 'Mudah',
    servings: 4,
    image: 'a12_sop_ceker_bening.png',
    ingredients: [
      '500 g ceker ayam',
      '2 buah wortel, potong bulat',
      '2 buah kentang, potong dadu',
      '1 batang daun bawang, iris',
      '1 batang seledri, iris',
      '4 siung bawang putih, geprek',
      '3 siung bawang merah, iris',
      '2 cm jahe, memarkan',
      '1 sdt garam',
      '½ sdt merica bubuk',
      '1 sdm bawang goreng',
    ],
    steps: [
      'Rebus ceker 5 menit, buang airnya, lalu bilas bersih.',
      'Didihkan 1,5 liter air, masukkan ceker dan jahe, masak dengan api '
          'kecil 40 menit hingga empuk.',
      'Tumis bawang putih dan bawang merah hingga harum, masukkan ke '
          'rebusan ceker.',
      'Masukkan wortel dan kentang, masak 15 menit hingga empuk.',
      'Bumbui dengan garam dan merica, lalu tambahkan daun bawang dan '
          'seledri.',
      'Sajikan panas dengan taburan bawang goreng.',
    ],
    tip:
        'Masak dengan api kecil dan buang buih yang muncul di permukaan agar '
        'kuah tetap bening.',
  ),
  // ------------------------------------------------------------ SAYAP
  SeedRecipe(
    code: 'A13',
    cutId: 'ayam_sayap',
    title: 'Spicy Honey Chicken Wings',
    minutes: 45,
    difficulty: 'Mudah',
    servings: 3,
    image: 'a13_spicy_honey_wings.png',
    ingredients: [
      '1 kg sayap ayam, potong 2 bagian',
      '1 sdt garam',
      '½ sdt merica bubuk',
      '3 sdm tepung maizena',
      '4 sdm madu',
      '2 sdm saus sambal',
      '1 sdm kecap asin',
      '1 sdt cabai bubuk (chili flakes)',
      '3 siung bawang putih, cincang',
      '1 sdm mentega',
      '1 sdt wijen sangrai',
    ],
    steps: [
      'Lumuri sayap dengan garam dan merica, lalu balur tipis dengan maizena.',
      'Goreng atau panggang di air fryer 200°C selama 20 menit hingga kulit '
          'renyah keemasan.',
      'Lelehkan mentega, tumis bawang putih hingga harum.',
      'Masukkan madu, saus sambal, kecap asin, dan chili flakes; masak '
          'hingga mendidih dan sedikit kental.',
      'Masukkan sayap ayam, aduk cepat hingga terbalut saus.',
      'Taburi wijen sangrai dan sajikan segera.',
    ],
    tip:
        'Aduk sayap ke dalam saus tepat sebelum disajikan supaya kulitnya '
        'tidak keburu lembek.',
  ),
  SeedRecipe(
    code: 'A14',
    cutId: 'ayam_sayap',
    title: 'Sayap Ayam Saus Mentega',
    minutes: 40,
    difficulty: 'Mudah',
    servings: 3,
    image: 'a14_sayap_saus_mentega.png',
    ingredients: [
      '800 g sayap ayam',
      '1 buah jeruk nipis',
      '1 sdt garam',
      '½ sdt merica bubuk',
      '3 sdm mentega',
      '1 buah bawang bombay, iris',
      '4 siung bawang putih, cincang',
      '3 sdm kecap inggris (Worcestershire)',
      '2 sdm kecap manis',
      '1 sdm saus tiram',
      '500 ml minyak goreng',
    ],
    steps: [
      'Lumuri sayap dengan garam, merica, dan air jeruk nipis; diamkan '
          '15 menit.',
      'Goreng sayap hingga matang dan kecokelatan, tiriskan.',
      'Lelehkan mentega, tumis bawang putih dan bawang bombay hingga harum '
          'dan layu.',
      'Masukkan kecap inggris, kecap manis, saus tiram, dan 50 ml air; aduk '
          'hingga mendidih.',
      'Masukkan sayap goreng, aduk hingga saus meresap dan mengental.',
      'Sajikan dengan nasi putih hangat.',
    ],
    tip:
        'Gunakan mentega asli (butter), bukan margarin, agar aroma saus lebih '
        'harum dan gurih.',
  ),
  SeedRecipe(
    code: 'A15',
    cutId: 'ayam_sayap',
    title: 'Sayap Bakar Bumbu Rujak',
    minutes: 60,
    difficulty: 'Sedang',
    servings: 4,
    image: 'a15_sayap_bakar_rujak.png',
    ingredients: [
      '1 kg sayap ayam',
      '200 ml santan kental',
      '2 sdm air asam jawa',
      '30 g gula merah, sisir',
      '1 batang serai, memarkan',
      '3 lembar daun jeruk',
      '2 lembar daun salam',
      '8 buah cabai merah keriting, haluskan',
      '5 buah cabai rawit, haluskan',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '3 butir kemiri, haluskan',
      '1 sdt terasi bakar',
      '1 sdt garam',
    ],
    steps: [
      'Tumis bumbu halus dan terasi bersama serai, daun jeruk, dan daun '
          'salam hingga harum.',
      'Masukkan sayap ayam, aduk hingga berubah warna.',
      'Tuang 300 ml air, santan, air asam jawa, gula merah, dan garam.',
      'Ungkep dengan api kecil 25–30 menit sambil diaduk hingga bumbu '
          'mengental.',
      'Bakar sayap di atas arang atau teflon sambil dioles sisa bumbu hingga '
          'kecokelatan.',
      'Sajikan dengan sisa bumbu rujak sebagai cocolan.',
    ],
    tip:
        'Aduk terus saat mengungkep agar santan tidak pecah dan bumbu rujak '
        'menempel tebal di sayap.',
  ),
];
