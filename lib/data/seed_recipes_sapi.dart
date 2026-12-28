import 'seed_recipe.dart';

/// 21 resep sapi (7 potongan x 3 resep).
const List<SeedRecipe> seedRecipesSapi = [
  // -------------------------------------------------------- HAS DALAM
  SeedRecipe(
    code: 'S01',
    cutId: 'sapi_has_dalam',
    title: 'Garlic Butter Seared Tenderloin Steak',
    minutes: 30,
    difficulty: 'Sedang',
    servings: 2,
    image: 's01_tenderloin_steak.png',
    ingredients: [
      '2 potong has dalam sapi @200 g, tebal 3 cm',
      '1 sdt garam kasar',
      '1 sdt lada hitam tumbuk kasar',
      '2 sdm minyak zaitun',
      '40 g mentega tawar',
      '5 siung bawang putih, geprek',
      '3 tangkai rosemary atau thyme segar',
      '150 g buncis atau asparagus',
    ],
    steps: [
      'Keluarkan daging dari kulkas 30 menit sebelum dimasak, lalu keringkan '
          'dengan tisu dapur.',
      'Bumbui seluruh permukaan daging dengan garam kasar dan lada hitam.',
      'Panaskan wajan besi hingga berasap, tuang minyak, lalu sear daging '
          '3 menit per sisi tanpa digeser.',
      'Kecilkan api, masukkan mentega, bawang putih, dan rosemary; siram '
          'daging dengan mentega leleh (basting) selama 1–2 menit.',
      'Angkat dan istirahatkan daging 5 menit di atas talenan.',
      'Iris melawan serat, sajikan dengan buncis tumis dan saus mentega dari '
          'wajan.',
    ],
    tip:
        'Untuk medium-rare, angkat steak saat suhu inti 54°C. Suhu akan naik '
        '2–3°C selama daging diistirahatkan.',
  ),
  SeedRecipe(
    code: 'S02',
    cutId: 'sapi_has_dalam',
    title: 'Black Pepper Beef Stir-Fry',
    minutes: 25,
    difficulty: 'Mudah',
    servings: 3,
    image: 's02_black_pepper_stir_fry.png',
    ingredients: [
      '300 g has dalam sapi, iris tipis melawan serat',
      '1 sdm kecap asin',
      '1 sdt maizena',
      '1 buah bawang bombay, potong kotak',
      '1 buah paprika hijau, potong kotak',
      '3 siung bawang putih, cincang',
      '1½ sdt lada hitam tumbuk kasar',
      '2 sdm saus tiram',
      '1 sdm kecap manis',
      '2 sdm minyak goreng',
    ],
    steps: [
      'Marinasi daging dengan kecap asin dan maizena selama 10 menit.',
      'Panaskan minyak dengan api besar, tumis daging sebentar hingga '
          'berubah warna, lalu angkat.',
      'Tumis bawang putih dan lada hitam hingga harum.',
      'Masukkan bawang bombay dan paprika, tumis 1 menit hingga setengah '
          'layu.',
      'Kembalikan daging, tambahkan saus tiram, kecap manis, dan 50 ml air; '
          'aduk cepat hingga saus mengental.',
      'Angkat dan sajikan segera dengan nasi hangat.',
    ],
    tip:
        'Masak dengan api besar dan waktu singkat. Has dalam yang ditumis '
        'terlalu lama justru menjadi keras.',
  ),
  SeedRecipe(
    code: 'S03',
    cutId: 'sapi_has_dalam',
    title: 'Sweet Soy Marinated Beef Satay',
    minutes: 50,
    difficulty: 'Sedang',
    servings: 4,
    image: 's03_sweet_soy_satay.png',
    ingredients: [
      '500 g has dalam sapi, potong dadu 2 cm',
      '5 sdm kecap manis',
      '1 sdm air asam jawa',
      '6 siung bawang merah (3 dihaluskan, 3 diiris)',
      '3 siung bawang putih, haluskan',
      '1 sdt ketumbar sangrai',
      '1 sdm gula merah',
      '1 sdt garam',
      '2 buah cabai rawit, iris',
      '1 sdm minyak goreng',
      '25 tusuk sate',
    ],
    steps: [
      'Campurkan daging dengan bumbu halus, ketumbar, gula merah, garam, '
          '3 sdm kecap manis, air asam jawa, dan minyak; marinasi minimal '
          '30 menit.',
      'Tusuk daging, masing-masing 4 potong per tusuk.',
      'Campur sisa kecap manis dengan sedikit minyak sebagai olesan.',
      'Bakar sate di atas bara api sedang sambil dibolak-balik dan dioles '
          'bumbu, sekitar 8 menit.',
      'Angkat ketika permukaan sate berkaramel dan sedikit gosong di tepi.',
      'Sajikan dengan kecap manis, irisan cabai rawit, dan bawang merah.',
    ],
    tip:
        'Rendam tusuk sate dalam air 30 menit sebelum dipakai agar tidak mudah '
        'terbakar.',
  ),
  // ---------------------------------------------------- PAHA BELAKANG
  SeedRecipe(
    code: 'S04',
    cutId: 'sapi_paha_belakang',
    title: 'West Sumatran Beef Rendang',
    minutes: 240,
    difficulty: 'Sulit',
    servings: 6,
    image: 's04_beef_rendang.png',
    ingredients: [
      '1 kg daging sapi paha belakang, potong 5x5 cm',
      '1,5 liter santan dari 3 butir kelapa',
      '150 g cabai merah keriting, haluskan',
      '12 siung bawang merah, haluskan',
      '8 siung bawang putih, haluskan',
      '5 cm lengkuas, haluskan',
      '4 cm jahe, haluskan',
      '3 cm kunyit, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '1 lembar daun kunyit, simpulkan',
      '2 buah asam kandis',
      '1 sdt garam',
    ],
    steps: [
      'Masukkan santan, bumbu halus, serai, daun jeruk, daun kunyit, dan '
          'asam kandis ke wajan besar; masak sambil diaduk hingga mendidih.',
      'Masukkan daging, masak dengan api sedang sambil terus diaduk agar '
          'santan tidak pecah.',
      'Setelah sekitar 1 jam santan mulai menyusut dan berminyak; kecilkan '
          'api.',
      'Lanjutkan memasak 2–3 jam sambil sesekali diaduk hingga bumbu '
          'mengering dan berwarna cokelat kehitaman.',
      'Bumbui dengan garam, aduk hingga bumbu menempel di daging.',
      'Angkat dan diamkan sebelum disajikan agar bumbu makin meresap.',
    ],
    tip:
        'Kunci rendang adalah api kecil dan kesabaran mengaduk, sehingga bumbu '
        'berkaramel tanpa gosong.',
  ),
  SeedRecipe(
    code: 'S05',
    cutId: 'sapi_paha_belakang',
    title: 'Crispy Spiced Beef Jerky with Red Chili',
    minutes: 120,
    difficulty: 'Sulit',
    servings: 4,
    image: 's05_crispy_beef_jerky.png',
    ingredients: [
      '500 g daging sapi paha belakang',
      '2 lembar daun salam',
      '1½ sdt garam',
      '1 sdt ketumbar bubuk',
      '150 g cabai merah keriting, giling kasar',
      '8 siung bawang merah, cincang',
      '3 siung bawang putih, cincang',
      '1 sdm air jeruk nipis',
      '1 sdt gula pasir',
      '750 ml minyak goreng',
    ],
    steps: [
      'Rebus daging bersama daun salam selama 45 menit hingga empuk, '
          'tiriskan dan dinginkan.',
      'Iris daging tipis melebar searah serat (± 3 mm), lalu pukul-pukul '
          'agar lebih lebar.',
      'Lumuri irisan daging dengan 1 sdt garam dan ketumbar, angin-anginkan '
          '30 menit hingga permukaannya kering.',
      'Goreng daging dalam minyak panas hingga kering dan renyah, tiriskan.',
      'Tumis cabai giling, bawang merah, dan bawang putih dengan sedikit '
          'minyak hingga matang; bumbui gula, sisa garam, dan air jeruk nipis.',
      'Siramkan balado di atas dendeng renyah sesaat sebelum disajikan.',
    ],
    tip:
        'Siram balado tepat sebelum disantap supaya dendeng tetap kriuk dan '
        'tidak lembek.',
  ),
  SeedRecipe(
    code: 'S06',
    cutId: 'sapi_paha_belakang',
    title: 'Sweet Coriander Fried Beef',
    minutes: 90,
    difficulty: 'Sedang',
    servings: 5,
    image: 's06_sweet_coriander_beef.png',
    ingredients: [
      '750 g daging sapi paha belakang, potong tebal 1,5 cm',
      '60 g gula merah, sisir',
      '1½ sdm ketumbar sangrai, haluskan',
      '8 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '½ sdt jinten',
      '2 lembar daun salam',
      '2 cm lengkuas, memarkan',
      '1 sdm air asam jawa',
      '1 sdt garam',
      '500 ml minyak goreng',
    ],
    steps: [
      'Rebus daging bersama bumbu halus, jinten, daun salam, lengkuas, dan '
          '800 ml air dengan api kecil selama 45 menit.',
      'Masukkan gula merah, asam jawa, dan garam; masak hingga air menyusut '
          'dan daging empuk.',
      'Angkat daging, geprek perlahan dengan ulekan hingga seratnya '
          'merenggang.',
      'Rendam kembali daging di sisa bumbu selama 15 menit.',
      'Goreng daging dalam minyak panas hingga kecokelatan, jangan terlalu '
          'kering.',
      'Sajikan dengan nasi hangat dan sambal terasi.',
    ],
    tip:
        'Potong daging melawan serat sebelum direbus agar empal empuk dan mudah '
        'digeprek.',
  ),
  // ----------------------------------------------------------- BUNTUT
  SeedRecipe(
    code: 'S07',
    cutId: 'sapi_buntut',
    title: 'Classic Indonesian Oxtail Soup',
    minutes: 180,
    difficulty: 'Sedang',
    servings: 5,
    image: 's07_oxtail_soup.png',
    ingredients: [
      '1 kg buntut sapi, potong per ruas',
      '2 buah wortel, potong bulat',
      '2 buah kentang, potong dadu besar',
      '2 buah tomat, potong 4',
      '2 batang daun bawang, iris',
      '2 batang seledri, iris',
      '5 siung bawang putih, geprek',
      '3 sdm bawang merah goreng',
      '3 cm kayu manis',
      '3 butir cengkeh',
      '¼ butir pala, geprek',
      '1½ sdt garam',
      '½ sdt merica bubuk',
    ],
    steps: [
      'Rebus buntut 10 menit, buang airnya, lalu bilas bersih.',
      'Didihkan 2 liter air, masukkan buntut, kayu manis, cengkeh, dan pala; '
          'masak api kecil 2 jam hingga empuk.',
      'Tumis bawang putih hingga harum, masukkan ke kuah bersama bawang '
          'merah goreng.',
      'Masukkan wortel dan kentang, masak 15 menit hingga empuk.',
      'Bumbui garam dan merica, lalu tambahkan tomat, daun bawang, dan '
          'seledri.',
      'Sajikan panas dengan emping, sambal, dan perasan jeruk nipis.',
    ],
    tip:
        'Dinginkan kuah semalam di kulkas lalu buang lapisan lemak beku di '
        'permukaannya agar kuah lebih bersih dan ringan.',
  ),
  SeedRecipe(
    code: 'S08',
    cutId: 'sapi_buntut',
    title: 'Honey Soy Grilled Oxtail',
    minutes: 180,
    difficulty: 'Sulit',
    servings: 4,
    image: 's08_honey_soy_oxtail.png',
    ingredients: [
      '1 kg buntut sapi, potong per ruas',
      '4 sdm kecap manis',
      '2 sdm madu',
      '1 sdm kecap asin',
      '1 sdm mentega, lelehkan',
      '2 cm jahe, memarkan',
      '2 lembar daun salam',
      '6 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '½ sdt merica butiran',
      '1 sdt garam',
    ],
    steps: [
      'Rebus buntut dengan 1,5 liter air, jahe, daun salam, dan garam '
          'selama 2 jam hingga empuk; tiriskan dan simpan kaldunya.',
      'Tumis bumbu halus dan merica hingga harum, masukkan buntut dan '
          '200 ml kaldu.',
      'Tambahkan kecap manis dan kecap asin, masak hingga kuah menyusut dan '
          'mengental.',
      'Campur madu dengan mentega leleh sebagai olesan.',
      'Bakar buntut di atas grill atau teflon sambil dioles campuran madu '
          'hingga berkaramel.',
      'Sajikan dengan sup bening dari sisa kaldu dan sambal kecap.',
    ],
    tip:
        'Pakai panci presto selama 45 menit untuk mempersingkat waktu merebus '
        'buntut tanpa mengurangi keempukannya.',
  ),
  SeedRecipe(
    code: 'S09',
    cutId: 'sapi_buntut',
    title: 'Spicy Green Chili Oxtail',
    minutes: 180,
    difficulty: 'Sedang',
    servings: 4,
    image: 's09_green_chili_oxtail.png',
    ingredients: [
      '1 kg buntut sapi, potong per ruas',
      '150 g cabai hijau keriting, giling kasar',
      '10 buah cabai rawit hijau utuh',
      '2 buah tomat hijau, potong-potong',
      '10 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '2 cm jahe, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '1 sdt garam',
      '1 sdt gula pasir',
      '4 sdm minyak goreng',
    ],
    steps: [
      'Rebus buntut dengan 1,5 liter air selama 2 jam hingga empuk, sisihkan '
          '300 ml kaldunya.',
      'Tumis bumbu halus bersama serai dan daun jeruk hingga harum.',
      'Masukkan cabai hijau giling, masak hingga matang dan tidak langu.',
      'Masukkan buntut rebus dan kaldu, lalu bumbui garam dan gula.',
      'Tambahkan cabai rawit utuh dan tomat hijau, masak 15 menit hingga '
          'bumbu meresap.',
      'Angkat dan sajikan dengan nasi hangat.',
    ],
    tip:
        'Rebus sebentar cabai hijau sebelum digiling agar warnanya tetap hijau '
        'cerah dan tidak kusam.',
  ),
  // ---------------------------------------------------- SANDUNG LAMUR
  SeedRecipe(
    code: 'S10',
    cutId: 'sapi_sandung_lamur',
    title: 'Black Nut Beef Brisket Soup',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 6,
    image: 's10_black_nut_brisket_soup.png',
    ingredients: [
      '750 g sandung lamur sapi, potong dadu',
      '5 butir kluwek, ambil isinya',
      '10 siung bawang merah, haluskan',
      '6 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '2 cm kunyit, haluskan',
      '2 cm jahe, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '1½ sdt garam',
      '100 g tauge pendek',
      '2 batang daun bawang, iris',
    ],
    steps: [
      'Rebus sandung lamur dalam 2 liter air dengan api kecil selama 1,5 jam '
          'hingga empuk; buang buihnya.',
      'Haluskan bumbu bersama isi kluwek.',
      'Tumis bumbu halus, serai, dan daun jeruk hingga harum dan matang.',
      'Masukkan tumisan bumbu ke rebusan daging, aduk rata.',
      'Bumbui garam, masak lagi 30 menit dengan api kecil hingga bumbu '
          'meresap.',
      'Taburi daun bawang, sajikan dengan tauge, telur asin, dan sambal.',
    ],
    tip:
        'Pilih kluwek yang isinya hitam legam dan tidak pahit. Cicipi sedikit '
        'sebelum dipakai.',
  ),
  SeedRecipe(
    code: 'S11',
    cutId: 'sapi_sandung_lamur',
    title: 'Creamy Coconut Milk Beef Soup',
    minutes: 120,
    difficulty: 'Sedang',
    servings: 5,
    image: 's11_creamy_coconut_beef_soup.png',
    ingredients: [
      '750 g sandung lamur sapi',
      '500 ml santan sedang',
      '200 ml susu cair full cream',
      '8 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '2 cm jahe, haluskan',
      '2 batang serai, memarkan',
      '3 lembar daun jeruk',
      '3 cm kayu manis',
      '1½ sdt garam',
      '2 buah tomat, potong',
      '2 sdm bawang goreng',
    ],
    steps: [
      'Rebus sandung lamur dalam 1,5 liter air sekitar 1 jam hingga empuk, '
          'angkat dan potong-potong; saring kaldunya.',
      'Tumis bumbu halus bersama serai, daun jeruk, dan kayu manis hingga '
          'harum.',
      'Masukkan tumisan bumbu dan daging ke dalam kaldu, lalu didihkan.',
      'Tuang santan dan susu, masak dengan api kecil sambil diaduk agar '
          'santan tidak pecah.',
      'Bumbui garam, masak 15 menit hingga kuah gurih.',
      'Sajikan dengan tomat, bawang goreng, emping, dan perasan jeruk nipis.',
    ],
    tip:
        'Tambahkan susu cair di akhir agar kuah lebih creamy namun tidak '
        'terlalu berat.',
  ),
  SeedRecipe(
    code: 'S12',
    cutId: 'sapi_sandung_lamur',
    title: 'Slow-Braised Sweet Soy Beef Brisket',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 5,
    image: 's12_braised_sweet_soy_brisket.png',
    ingredients: [
      '800 g sandung lamur sapi, potong tebal',
      '6 sdm kecap manis',
      '2 sdm kecap asin',
      '1 buah bawang bombay, iris',
      '8 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '4 cm kayu manis',
      '2 butir bunga lawang',
      '3 butir cengkeh',
      '2 lembar daun salam',
      '1 sdt garam',
    ],
    steps: [
      'Sear potongan sandung lamur di wajan panas hingga semua sisi '
          'kecokelatan, sisihkan.',
      'Tumis bawang bombay dan bumbu halus hingga harum dan matang.',
      'Masukkan kayu manis, bunga lawang, cengkeh, dan daun salam.',
      'Kembalikan daging, tambahkan kecap manis, kecap asin, 800 ml air, dan '
          'garam.',
      'Tutup panci, masak dengan api sangat kecil selama 2 jam hingga daging '
          'sangat empuk.',
      'Buka tutup dan masak hingga kuah mengental mengilap, iris lalu '
          'sajikan.',
    ],
    tip:
        'Iris sandung lamur melawan serat setelah matang supaya tiap potongnya '
        'lembut dan lemaknya lumer.',
  ),
  // ---------------------------------------------------------- SENGKEL
  SeedRecipe(
    code: 'S13',
    cutId: 'sapi_sengkel',
    title: 'Clear Spiced Beef Shank Soup',
    minutes: 150,
    difficulty: 'Mudah',
    servings: 5,
    image: 's13_clear_spiced_shank_soup.png',
    ingredients: [
      '750 g sengkel sapi, potong dadu',
      '2 buah wortel, potong',
      '2 buah kentang, potong',
      '2 batang daun bawang, iris',
      '2 batang seledri, iris',
      '5 siung bawang putih, geprek',
      '2 cm jahe, memarkan',
      '3 cm kayu manis',
      '3 butir cengkeh',
      '1½ sdt garam',
      '½ sdt merica bubuk',
      '2 sdm bawang goreng',
    ],
    steps: [
      'Rebus sengkel 10 menit, buang airnya, lalu bilas.',
      'Didihkan 2 liter air baru, masukkan sengkel, jahe, kayu manis, dan '
          'cengkeh; masak api kecil 1,5–2 jam.',
      'Tumis bawang putih hingga kuning harum, masukkan ke kuah.',
      'Masukkan wortel dan kentang, masak hingga empuk.',
      'Bumbui garam dan merica, tambahkan daun bawang dan seledri.',
      'Sajikan dengan taburan bawang goreng dan sambal rawit.',
    ],
    tip:
        'Sengkel kaya urat. Masak perlahan dengan api kecil agar uratnya '
        'berubah menjadi gelatin yang kenyal.',
  ),
  SeedRecipe(
    code: 'S14',
    cutId: 'sapi_sengkel',
    title: 'Tamarind Beef Shank Hotpot',
    minutes: 120,
    difficulty: 'Sedang',
    servings: 4,
    image: 's14_tamarind_shank_hotpot.png',
    ingredients: [
      '500 g sengkel sapi, potong dadu',
      '100 g buncis, potong 3 cm',
      '2 buah tomat hijau, potong',
      '10 buah cabai rawit utuh',
      '3 buah cabai merah besar, iris',
      '8 siung bawang merah, iris',
      '4 siung bawang putih, iris',
      '3 sdm air asam jawa',
      '2 lembar daun salam',
      '2 cm lengkuas, memarkan',
      '1 sdm gula merah',
      '1½ sdt garam',
    ],
    steps: [
      'Rebus sengkel dalam 1,5 liter air bersama daun salam dan lengkuas '
          'selama 1,5 jam hingga empuk.',
      'Tumis bawang merah, bawang putih, dan cabai merah iris hingga harum.',
      'Masukkan tumisan ke dalam kuah daging.',
      'Tambahkan air asam jawa, gula merah, dan garam.',
      'Masukkan buncis, tomat hijau, dan cabai rawit; masak 10 menit.',
      'Koreksi rasa asam, manis, dan gurihnya, lalu sajikan panas.',
    ],
    tip:
        'Tuang air asam jawa setelah daging empuk. Asam yang masuk terlalu awal '
        'membuat daging lebih lama empuk.',
  ),
  SeedRecipe(
    code: 'S15',
    cutId: 'sapi_sengkel',
    title: 'Rich Spiced Beef Shank Curry',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 5,
    image: 's15_spiced_shank_curry.png',
    ingredients: [
      '750 g sengkel sapi, potong dadu',
      '1 liter santan sedang',
      '10 buah cabai merah keriting, haluskan',
      '10 siung bawang merah, haluskan',
      '5 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '3 cm kunyit, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '1 lembar daun kunyit',
      '2 buah asam kandis',
      '4 cm kayu manis',
      '1½ sdt garam',
    ],
    steps: [
      'Rebus sengkel dengan 500 ml air selama 1 jam hingga setengah empuk.',
      'Tumis bumbu halus bersama serai, daun jeruk, daun kunyit, dan kayu '
          'manis hingga matang.',
      'Masukkan tumisan bumbu ke rebusan sengkel, aduk rata.',
      'Tuang santan dan masukkan asam kandis, masak api kecil sambil diaduk.',
      'Masak 45 menit hingga daging empuk dan kuah gulai mengental '
          'berminyak.',
      'Bumbui garam, sajikan dengan nasi atau roti canai.',
    ],
    tip:
        'Tumis bumbu sampai benar-benar matang dan keluar minyak supaya gulai '
        'tidak berbau langu.',
  ),
  // ----------------------------------------------------------- SAMPIL
  SeedRecipe(
    code: 'S16',
    cutId: 'sapi_sampil',
    title: 'Sweet Spiced Javanese Beef Stew',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 5,
    image: 's16_javanese_beef_stew.png',
    ingredients: [
      '750 g daging sapi sampil, potong 3 cm',
      '7 sdm kecap manis',
      '10 siung bawang merah, haluskan',
      '6 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '½ sdt merica',
      '4 cm kayu manis',
      '3 butir cengkeh',
      '¼ butir pala, parut',
      '2 lembar daun salam',
      '2 buah kentang, potong',
      '1 sdt garam',
    ],
    steps: [
      'Tumis bumbu halus dan merica bersama kayu manis, cengkeh, dan daun '
          'salam hingga harum.',
      'Masukkan daging, aduk hingga berubah warna.',
      'Tuang 1 liter air, kecap manis, pala, dan garam; masak api kecil '
          '1,5 jam.',
      'Masukkan kentang, masak 20 menit hingga empuk dan kuah mengental.',
      'Koreksi rasa manis dan gurihnya.',
      'Sajikan dengan nasi hangat dan taburan bawang goreng.',
    ],
    tip:
        'Sampil cukup berserat. Masak lama dengan api kecil agar empuk dan '
        'bumbu kecapnya meresap sampai ke dalam.',
  ),
  SeedRecipe(
    code: 'S17',
    cutId: 'sapi_sampil',
    title: 'Hearty Tomato Beef Stew',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 5,
    image: 's17_hearty_tomato_stew.png',
    ingredients: [
      '750 g daging sapi sampil, potong 3 cm',
      '2 sdm tepung terigu',
      '400 g tomat kalengan cincang',
      '2 sdm pasta tomat',
      '1 buah bawang bombay, cincang',
      '4 siung bawang putih, cincang',
      '2 buah wortel, potong',
      '2 buah kentang, potong',
      '700 ml kaldu sapi',
      '1 sdt thyme kering',
      '1½ sdt garam',
      '½ sdt lada hitam',
      '2 sdm minyak zaitun',
    ],
    steps: [
      'Lumuri daging dengan garam, lada, dan tepung; sear dalam minyak '
          'zaitun hingga kecokelatan, sisihkan.',
      'Tumis bawang bombay dan bawang putih hingga harum, tambahkan pasta '
          'tomat dan aduk 1 menit.',
      'Masukkan tomat cincang, kaldu, thyme, dan daging.',
      'Tutup panci, masak dengan api kecil selama 1,5 jam.',
      'Masukkan wortel dan kentang, masak 30 menit hingga sayuran empuk dan '
          'kuah kental.',
      'Koreksi rasa, sajikan dengan roti atau nasi hangat.',
    ],
    tip:
        'Tumis pasta tomat sebentar sebelum diberi cairan untuk menghilangkan '
        'rasa asam mentahnya.',
  ),
  SeedRecipe(
    code: 'S18',
    cutId: 'sapi_sampil',
    title: 'Traditional Cirebon Spiced Beef Soup',
    minutes: 180,
    difficulty: 'Sulit',
    servings: 6,
    image: 's18_cirebon_beef_soup.png',
    ingredients: [
      '750 g daging sapi sampil, potong dadu',
      '750 ml santan sedang',
      '10 siung bawang merah, haluskan',
      '6 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '3 cm kunyit, haluskan',
      '1 sdt ketumbar',
      '½ sdt jinten',
      '2 batang serai, memarkan',
      '3 lembar daun salam',
      '3 cm lengkuas, memarkan',
      '1½ sdt garam',
      '2 batang daun kucai, iris',
      '1 sdm cabai kering bubuk',
    ],
    steps: [
      'Rebus daging dalam 2 liter air dengan api kecil selama 1,5 jam hingga '
          'empuk.',
      'Tumis bumbu halus, ketumbar, dan jinten bersama serai, daun salam, '
          'dan lengkuas hingga matang.',
      'Masukkan tumisan bumbu ke dalam rebusan daging.',
      'Tuang santan, masak dengan api kecil sambil diaduk selama 45 menit.',
      'Bumbui garam hingga kuah terasa gurih.',
      'Sajikan dengan taburan kucai dan cabai kering bubuk.',
    ],
    tip:
        'Empal gentong aslinya dimasak di gentong tanah liat dengan kayu bakar. '
        'Gunakan api sangat kecil agar rasanya mendekati aslinya.',
  ),
  // -------------------------------------------------------------- IGA
  SeedRecipe(
    code: 'S19',
    cutId: 'sapi_iga',
    title: 'Makassar Spiced Grilled Beef Ribs',
    minutes: 180,
    difficulty: 'Sulit',
    servings: 4,
    image: 's19_makassar_grilled_ribs.png',
    ingredients: [
      '1 kg iga sapi, potong per ruas',
      '4 butir kluwek, ambil isinya',
      '10 siung bawang merah, haluskan',
      '6 siung bawang putih, haluskan',
      '4 butir kemiri, haluskan',
      '1 sdm ketumbar sangrai',
      '½ sdt jinten',
      '2 batang serai, memarkan',
      '3 lembar daun jeruk',
      '3 sdm kecap manis',
      '1 sdt gula merah',
      '1½ sdt garam',
    ],
    steps: [
      'Rebus iga dalam 2 liter air selama 2 jam hingga empuk.',
      'Tumis bumbu halus, ketumbar, jinten, dan kluwek bersama serai serta '
          'daun jeruk hingga harum.',
      'Masukkan tumisan ke rebusan iga, bumbui garam dan gula merah; masak '
          '20 menit.',
      'Angkat iga, lumuri dengan kecap manis dan sedikit kuah konro.',
      'Bakar iga di atas bara sambil dioles bumbu hingga kecokelatan dan '
          'beraroma asap.',
      'Sajikan dengan kuah konro, sambal, dan perasan jeruk nipis.',
    ],
    tip:
        'Bakar iga sebentar saja karena dagingnya sudah empuk. Tujuannya '
        'karamelisasi bumbu dan aroma asap.',
  ),
  SeedRecipe(
    code: 'S20',
    cutId: 'sapi_iga',
    title: 'Smashed Fried Beef Ribs with Sambal',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 4,
    image: 's20_smashed_fried_ribs.png',
    ingredients: [
      '1 kg iga sapi, potong per ruas',
      '11 siung bawang merah (8 untuk bumbu, 3 untuk sambal)',
      '5 siung bawang putih, haluskan',
      '3 cm kunyit, haluskan',
      '3 lembar daun salam',
      '2 batang serai, memarkan',
      '15 buah cabai rawit',
      '1 buah tomat',
      '½ sdt terasi bakar',
      '1½ sdt garam',
      '500 ml minyak goreng',
    ],
    steps: [
      'Ungkep iga dengan bumbu halus, daun salam, serai, 1 sdt garam, dan '
          '1,5 liter air selama 2 jam hingga empuk dan air menyusut.',
      'Goreng sebentar cabai rawit, 3 siung bawang merah, dan tomat untuk '
          'sambal.',
      'Ulek bahan sambal bersama terasi dan sisa garam hingga halus kasar.',
      'Goreng iga ungkep dalam minyak panas hingga permukaannya kering '
          'kecokelatan.',
      'Letakkan iga di cobek berisi sambal, lalu penyet dengan ulekan.',
      'Sajikan langsung di cobek dengan nasi hangat dan lalapan.',
    ],
    tip:
        'Ungkep iga sampai bumbu benar-benar meresap. Iga yang empuk mudah '
        'dipenyet dan dagingnya lepas dari tulang.',
  ),
  SeedRecipe(
    code: 'S21',
    cutId: 'sapi_iga',
    title: 'Tangy Spicy Beef Rib Soup',
    minutes: 150,
    difficulty: 'Sedang',
    servings: 4,
    image: 's21_tangy_spicy_rib_soup.png',
    ingredients: [
      '1 kg iga sapi, potong per ruas',
      '3 sdm air asam jawa',
      '2 buah tomat, potong',
      '10 buah cabai rawit utuh',
      '8 buah cabai merah keriting, haluskan',
      '8 siung bawang merah, haluskan',
      '4 siung bawang putih, haluskan',
      '2 cm kunyit, haluskan',
      '2 batang serai, memarkan',
      '4 lembar daun jeruk',
      '2 batang daun bawang, iris',
      '1½ sdt garam',
      '1 sdt gula pasir',
    ],
    steps: [
      'Rebus iga 10 menit lalu buang airnya, kemudian rebus kembali dalam '
          '2 liter air selama 1,5–2 jam.',
      'Tumis bumbu halus bersama serai dan daun jeruk hingga harum.',
      'Masukkan tumisan bumbu ke dalam rebusan iga.',
      'Tambahkan air asam jawa, garam, gula, dan cabai rawit utuh; masak '
          '15 menit.',
      'Masukkan tomat dan daun bawang sesaat sebelum diangkat.',
      'Sajikan panas dengan nasi putih.',
    ],
    tip:
        'Seimbangkan asam dan pedas dengan sedikit gula, dan cicipi kuah '
        'sebelum menambah asam jawa lagi.',
  ),
];
