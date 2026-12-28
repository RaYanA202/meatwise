import 'seed_recipe.dart';

/// 15 resep bebek (5 potongan x 3 resep).
const List<SeedRecipe> seedRecipesBebek = [
  // -------------------------------------------------------------- DADA
  SeedRecipe(
    code: 'B01',
    cutId: 'bebek_dada',
    title: 'Pan-Seared Duck Breast Saus Jeruk',
    minutes: 35,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b01_pan_seared_duck_breast.png',
    ingredients: [
      '2 pcs dada bebek fillet berkulit (± 500 g / 5 ons)',
      '1 sdt (5 g) garam laut',
      '½ sdt (2 g) lada hitam tumbuk kasar',
      '2 tangkai thyme segar',
      '2 siung (15 g) bawang merah, cincang halus',
      '200 ml air perasan jeruk sunkist/valencia segar',
      '1 sdt parutan kulit jeruk (orange zest)',
      '2 sdm (30 g) madu murni',
      '100 ml kaldu ayam/bebek & 2 sdm (30 ml) cuka apel',
      '1 sdm (15 g) mentega tawar dingin & 1 buah jeruk segar iris',
    ],
    steps: [
      'Keringkan dada bebek dengan tisu dapur, kerat tipis bagian '
          'kulitnya membentuk pola garis silang (diamond score) tanpa '
          'menembus daging, lalu bumbui kedua sisi dengan garam dan lada '
          'hitam.',
      'Letakkan dada bebek dengan sisi kulit menghadap ke bawah di atas '
          'wajan dingin tanpa minyak, lalu nyalakan api kecil–sedang selama '
          '7–9 menit hingga lemak bebek mencair dan kulitnya garing keemasan.',
      'Tuang dan sisihkan sebagian besar lemak cair dari wajan (sisakan '
          '± 1 sdm), balik dada bebek, masukkan thyme, lalu masak sisi '
          'daging selama 3–4 menit hingga medium-rare/medium yang juicy.',
      'Angkat dada bebek ke talenan dan istirahatkan (resting) selama 8 '
          'menit agar sari daging menyebar merata dan tidak keluar saat '
          'diiris.',
      'Tumis bawang merah di wajan yang sama selama 1 menit, tuang air '
          'jeruk, kulit jeruk, madu, cuka apel, dan kaldu; masak api sedang '
          '6–7 menit hingga menyusut kental, matikan api lalu aduk masuk '
          'mentega dingin hingga mengilap.',
      'Iris dada bebek melintang setebal ± 1 cm, tata di atas piring, '
          'siram saus jeruk karamel, dan hias dengan irisan jeruk segar '
          'serta tangkai thyme.',
    ],
    tip:
        'Selalu mulai memanggang dada bebek dari wajan dingin tanpa minyak '
        'agar lemak di bawah kulit meleleh perlahan secara maksimal dan '
        'menghasilkan kulit setipis keripik yang renyah.',
  ),
  SeedRecipe(
    code: 'B02',
    cutId: 'bebek_dada',
    title: 'Bebek Panggang Madu Kulit Krispi',
    minutes: 55,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b02_bebek_panggang_madu.png',
    ingredients: [
      '2 pcs dada bebek berkulit (± 500 g / 5 ons)',
      '3 siung (15 g) bawang putih, parut halus',
      '1 ruas (15 g) jahe segar, parut halus',
      '1 sdt (3 g) bubuk ngohiong (five-spice powder)',
      '2 sdm (30 ml) kecap asin & 1 sdm (15 ml) saus tiram',
      '½ sdt lada putih bubuk',
      '3 sdm (45 g) madu murni',
      '2 sdm (30 g) saus hoisin (+ 2 sdm ekstra untuk pendamping)',
      '1 sdm (15 ml) kecap manis & 1 sdm (15 ml) air jeruk nipis',
      '1 sdt (5 ml) minyak wijen',
      '1 sdt (4 g) wijen putih sangrai & 1 batang (15 g) daun bawang iris '
          'tipis',
    ],
    steps: [
      'Kerat tipis permukaan kulit dada bebek, siram kulitnya dengan 200 '
          'ml air mendidih agar mengencang, lalu tepuk hingga benar-benar '
          'kering menggunakan tisu dapur.',
      'Lumurkan bawang putih, jahe, bubuk ngohiong, kecap asin, saus '
          'tiram, dan lada putih hanya pada sisi dagingnya saja (biarkan '
          'sisi kulit tetap kering), lalu simpan di kulkas 30 menit.',
      'Aduk rata madu, 2 sdm saus hoisin, kecap manis, air jeruk nipis, '
          'dan minyak wijen di dalam mangkuk kecil sebagai glasir karamel.',
      'Panggang dada bebek di wajan anti-lengket dengan sisi kulit di '
          'bawah pada api kecil–sedang selama 6 menit hingga lemaknya keluar '
          'dan kulit mulai kecokelatan.',
      'Pindahkan ke atas rak kawat di loyang oven, olesi kulit dengan '
          'glasir madu, lalu panggang di oven suhu 200°C selama 10–12 menit '
          '(oles sekali lagi di menit ke-6) hingga kulit cokelat mahoni '
          'mengilap.',
      'Istirahatkan 5 menit sebelum diiris melintang, lalu sajikan '
          'dengan taburan wijen sangrai, irisan daun bawang, dan saus hoisin '
          'di sisi piring.',
    ],
    tip:
        'Menyiram kulit bebek dengan air mendidih lalu mengeringkannya '
        'sebelum dipanggang adalah kunci teknik Kanton agar kulit bebek '
        'mengembang tipis, mengilap, dan renyah tahan lama.',
  ),
  SeedRecipe(
    code: 'B03',
    cutId: 'bebek_dada',
    title: 'Dada Bebek Goreng Sambal Matah',
    minutes: 50,
    difficulty: 'Mudah',
    servings: 4,
    image: 'b03_dada_bebek_sambal_matah.png',
    ingredients: [
      '2 pcs dada bebek berkulit (± 500 g / 5 ons)',
      '1 buah jeruk nipis & 1½ sdt (8 g) garam',
      '5 siung bawang putih, 4 bawang merah, 15 g kunyit, 15 g jahe, & 1 sdt '
          'ketumbar (haluskan)',
      '2 batang serai memarkan, 4 lembar daun jeruk, & 2 lembar daun salam',
      '350 ml air untuk mengungkep & 500 ml minyak goreng',
      '12 siung (100 g / 1 ons) bawang merah segar, iris tipis',
      '3 batang bagian putih serai muda, iris sangat tipis',
      '15 buah (45 g) cabai rawit merah, iris serong tipis',
      '6 lembar daun jeruk purut, buang tulang daun lalu iris halus',
      '½ sdt (3 g) terasi bakar, ½ sdt garam, & ¼ sdt gula pasir',
      '5 sdm (75 ml) minyak kelapa murni & 2 buah jeruk limau',
    ],
    steps: [
      'Lumuri dada bebek dengan air jeruk nipis dan ½ sdt garam selama '
          '10 menit untuk menghilangkan bau amis, lalu bilas bersih.',
      'Ungkep dada bebek bersama bumbu halus, serai geprek, 4 lembar '
          'daun jeruk, daun salam, 1 sdt garam, dan 350 ml air pada api '
          'kecil–sedang selama 25 menit hingga empuk dan air habis; angkat '
          'dan tiriskan.',
      'Campurkan irisan bawang merah, serai tipis, cabai rawit, irisan '
          'daun jeruk, terasi bakar yang sudah dihancurkan, ½ sdt garam, dan '
          'gula pasir di dalam mangkuk tahan panas.',
      'Panaskan 5 sdm minyak kelapa hingga benar-benar panas berasap '
          'tipis, siramkan langsung ke mangkuk sambal matah, aduk rata lalu '
          'kucuri perasan 1 buah jeruk limau.',
      'Goreng dada bebek ungkep dalam minyak panas dengan api sedang '
          'selama 4–5 menit hingga kulitnya garing cokelat keemasan, lalu '
          'angkat dan tiriskan.',
      'Iris dada bebek goreng setebal ± 1,5 cm, tata di atas piring '
          'bersama tumpukan sambal matah segar dan belahan jeruk limau.',
    ],
    tip:
        'Gunakan minyak kelapa asli yang dipanaskan sampai benar-benar panas '
        'saat menyiram irisan bawang merah dan serai agar aroma khas sambal '
        'matah Bali langsung keluar tanpa membuat bawang layu berlebihan.',
  ),
  // --------------------------------------------------------- PAHA ATAS
  SeedRecipe(
    code: 'B04',
    cutId: 'bebek_paha_atas',
    title: 'Bebek Bumbu Hitam Khas Madura',
    minutes: 75,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b04_bebek_bumbu_hitam_madura.png',
    ingredients: [
      '4 pcs paha atas bebek bertulang (± 650 g / 6,5 ons)',
      '1 buah jeruk nipis (untuk marinasi awal)',
      '12 siung (100 g / 1 ons) bawang merah & 7 siung (35 g) bawang putih',
      '5 butir (20 g) kemiri sangrai & 2 buah kluwek (ambil isi hitamnya)',
      '1 sdm (8 g) ketumbar sangrai, 1 sdt merica butiran, & 1 sdt jintan '
          'sangrai',
      '20 g kunyit, 20 g jahe, 30 g lengkuas, & 10 buah cabai rawit merah',
      '3 batang serai geprek, 6 lembar daun jeruk, & 3 lembar daun salam',
      '2 sdm (30 ml) air asam jawa, 1½ sdt garam, & 1 sdt (6 g) gula merah',
      '500 ml air untuk mengungkep',
      '120 ml minyak goreng khusus untuk mematangkan bumbu hitam',
      '1 buah (120 g) timun segar iris & 1 ikat (30 g) daun kemangi',
      '3 sdm (50 g / ½ ons) sambal pencit (sambal cabai merah dengan cacahan '
          'mangga muda)',
    ],
    steps: [
      'Lumuri 4 pcs paha atas bebek dengan air jeruk nipis selama 15 '
          'menit lalu bilas bersih; haluskan bawang merah, bawang putih, '
          'kemiri, kluwek, ketumbar, merica, jintan, kunyit, jahe, lengkuas, '
          'dan cabai rawit.',
      'Tumis bumbu halus dengan 3 sdm minyak bersama serai, daun jeruk, '
          'dan daun salam hingga harum, lalu masukkan bebek, air asam jawa, '
          'garam, gula merah, dan 500 ml air.',
      'Ungkep dengan api kecil tertutup selama 40–45 menit sampai paha '
          'atas bebek empuk sempurna dan kuah menyusut kental, lalu angkat '
          'potongan bebek dan tiriskan.',
      'Tuang 100 ml minyak goreng ke dalam sisa bumbu ungkep di wajan, '
          'masak terus dengan api sangat kecil sambil diaduk rutin selama '
          '15–20 menit hingga bumbu terkaramelisasi hitam pekat berminyak '
          'dan harum rempah.',
      'Goreng paha atas bebek dalam minyak panas terpisah selama 3–4 '
          'menit saja hingga kulit luarnya garing keemasan, lalu angkat.',
      'Tata paha atas bebek di piring, siram melimpah dengan bumbu hitam '
          'berminyak, lalu sajikan bersama irisan timun, daun kemangi, dan '
          'sambal pencit.',
    ],
    tip:
        'Rahasia warna hitam gurih khas Madura bukan dari kecap, melainkan '
        'dari seluruh rempah sisa ungkepan dan sedikit kluwek yang digoreng '
        'perlahan dalam minyak dengan api sangat kecil sambil terus diaduk '
        'agar tidak pahit.',
  ),
  SeedRecipe(
    code: 'B05',
    cutId: 'bebek_paha_atas',
    title: 'Itiak Lado Mudo (Bebek Cabai Hijau)',
    minutes: 70,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b05_itiak_lado_mudo.png',
    ingredients: [
      '4 pcs paha atas bebek bertulang (± 650 g / 6,5 ons)',
      '150 g (1,5 ons) cabai hijau keriting segar',
      '50 g (½ ons / ± 20 buah) cabai rawit hijau',
      '10 siung (85 g) bawang merah & 5 siung (25 g) bawang putih',
      '2 buah (80 g) tomat hijau kecil',
      '25 g jahe segar & 25 g lengkuas muda',
      '1 lembar daun kunyit ikat simpul & 5 lembar daun jeruk',
      '2 batang serai memarkan & 2 lembar daun salam',
      '2 keping asam kandis & ½ sdt ketumbar bubuk',
      '350 ml air (atau air kelapa muda) & 80 ml minyak kelapa/goreng',
      '1½ sdt (8 g) garam & ½ sdt kaldu bubuk',
    ],
    steps: [
      'Panggang sebentar permukaan kulit paha atas bebek di atas api '
          'kompor selama 1 menit untuk membakar sisa bulu halus dan '
          'menghilangkan aroma prengus khas Koto Gadang, lalu cuci bersih.',
      'Rebus cabai hijau keriting dan cabai rawit hijau selama 2 menit '
          'dalam air mendidih dengan sejumput garam agar warnanya tetap '
          'hijau cerah, lalu ulek kasar bersama bawang merah, bawang putih, '
          'tomat hijau, jahe, dan lengkuas.',
      'Susun paha atas bebek di dalam wajan tebal, masukkan seluruh '
          'bumbu lado mudo ulek kasar, daun kunyit, daun jeruk, serai, daun '
          'salam, asam kandis, ketumbar, garam, dan kaldu bubuk.',
      'Tuang 80 ml minyak dan 350 ml air, aduk rata, lalu tutup wajan '
          'dan masak menggunakan api kecil–sedang selama 35–40 menit hingga '
          'daging paha bebek empuk.',
      'Buka tutup wajan, kecilkan api, lalu masak lagi selama 10 menit '
          'sambil sesekali diaduk pelan hingga air habis dan minyak hijau '
          'harum terpisah membalut potongan bebek.',
      'Koreksi rasa gurih, pedas, dan segar asamnya, lalu tata paha atas '
          'bebek berlumur sambal cabai hijau di atas piring saji.',
    ],
    tip:
        'Membakar singkat kulit bebek di atas api terbuka sebelum dimasak '
        '(singang) adalah teknik asli Bukittinggi yang memberi aroma smoky '
        'tipis sekaligus menuntaskan bau amis bebek secara alami.',
  ),
  SeedRecipe(
    code: 'B06',
    cutId: 'bebek_paha_atas',
    title: 'Bebek Betutu Khas Bali',
    minutes: 90,
    difficulty: 'Sulit',
    servings: 4,
    image: 'b06_bebek_betutu_bali.png',
    ingredients: [
      '4 pcs paha atas bebek bertulang (± 650 g / 6,5 ons)',
      '1 buah jeruk nipis (untuk mencuci bebek)',
      '10 siung (85 g) bawang merah & 6 siung (30 g) bawang putih',
      '3 batang serai (ambil bagian putihnya, iris halus)',
      '30 g lengkuas, 30 g kunyit bakar, 20 g jahe, & 15 g kencur',
      '8 buah (40 g) cabai merah keriting & 8 buah (25 g) cabai rawit merah',
      '4 butir kemiri sangrai & 1 sdt (5 g) terasi bakar',
      '1 sdt ketumbar sangrai, ½ sdt merica hitam, ¼ sdt pala bubuk, & 2 '
          'cengkeh',
      '5 lembar daun jeruk & 3 lembar daun salam',
      '4 sdm (60 ml) minyak kelapa & 450 ml air',
      '1½ sdt (8 g) garam & 1 sdt (6 g) gula merah sisir',
      '50 g (½ ons) kacang tanah goreng & 3 sdm sambal matah segar',
    ],
    steps: [
      'Bersihkan paha atas bebek dengan perasan jeruk nipis dan sedikit '
          'garam selama 10 menit, bilas bersih lalu tiriskan.',
      'Cincang halus atau ulek kasar bawang merah, bawang putih, irisan '
          'serai, lengkuas, kunyit, jahe, kencur, cabai keriting, cabai '
          'rawit, kemiri, dan terasi membentuk bumbu base genep bertekstur '
          'khas Bali.',
      'Panaskan 4 sdm minyak kelapa, tumis bumbu base genep bersama '
          'ketumbar, merica, pala, cengkeh, daun jeruk, dan daun salam '
          'selama 7–8 menit hingga matang berminyak dan harum semerbak.',
      'Balurkan setengah bagian bumbu tumis ke seluruh permukaan paha '
          'atas bebek sambil dipijat ringan agar meresap ke bawah kulit.',
      'Masukkan bebek beserta sisa bumbu ke dalam panci/wajan, tuang 450 '
          'ml air, garam, dan gula merah; tutup rapat dan masak dengan api '
          'kecil selama 50–60 menit hingga daging sangat empuk.',
      'Buka tutup panci, masak 8–10 menit hingga kuah menyusut pekat '
          'berminyak menempel di kulit bebek, lalu sajikan bersama kacang '
          'tanah goreng dan sambal matah.',
    ],
    tip:
        'Jangan memblender bumbu base genep sampai terlalu halus dan berair; '
        'tekstur rempah rimpang yang dicincang kasar (rajang) membuat bumbu '
        'menempel cantik pada kulit bebek dan aromanya jauh lebih keluar.',
  ),
  // -------------------------------------------------------- PAHA BAWAH
  SeedRecipe(
    code: 'B07',
    cutId: 'bebek_paha_bawah',
    title: 'Bebek Goreng Kremes Lengkuas',
    minutes: 65,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b07_bebek_goreng_kremes.png',
    ingredients: [
      '4 pcs paha bawah / pentung bebek (± 560–600 g / 5,6–6 ons)',
      '150 g (1,5 ons) lengkuas muda segar, parut kasar memanjang',
      '8 siung bawang merah, 5 siung bawang putih, & 4 butir kemiri sangrai',
      '20 g kunyit, 15 g jahe, & 1 sdm (8 g) ketumbar sangrai',
      '2 batang serai geprek, 3 lembar daun salam, & 5 lembar daun jeruk',
      '500 ml air kelapa (atau air biasa) & 1½ sdt (8 g) garam',
      '60 g tepung tapioka (kanji) & 20 g tepung beras (untuk kremes)',
      '1 butir kuning telur & ½ sdt baking powder',
      '700 ml minyak goreng',
      '3 sdm (50 g / ½ ons) sambal terasi merah matang',
      '1 buah (100 g / 1 ons) timun iris & segenggam daun kemangi segar',
    ],
    steps: [
      'Haluskan bawang merah, bawang putih, kemiri, kunyit, jahe, dan '
          'ketumbar, lalu ungkep 4 pcs paha bawah bebek bersama bumbu halus, '
          '150 g lengkuas parut, serai, daun salam, daun jeruk, garam, dan '
          '500 ml air selama 35–40 menit api kecil hingga empuk.',
      'Angkat paha bawah bebek, serok dan tiriskan ampas parutan '
          'lengkuasnya, lalu saring 200 ml sisa air kaldu ungkepan dan '
          'biarkan hingga benar-benar dingin.',
      'Campurkan 200 ml air kaldu ungkepan dingin dengan tepung tapioka, '
          'tepung beras, kuning telur, dan baking powder, lalu aduk rata '
          'hingga menjadi adonan kremes yang encer dan licin.',
      'Goreng paha bawah bebek di dalam minyak panas banyak dengan api '
          'sedang selama 5 menit hingga kulitnya cokelat keemasan garing, '
          'tiriskan; goreng juga ampas parutan lengkuas selama 2–3 menit '
          'hingga renyah keemasan.',
      'Kucurkan adonan kremes dengan gerakan memutar dari ketinggian ± '
          '20 cm di atas minyak panas hingga mengembang bersarang, lipat '
          'perlahan di tengah, goreng sampai kuning keemasan lalu tiriskan.',
      'Tata paha bawah bebek goreng di piring, taburi melimpah dengan '
          'serundeng lengkuas dan remahan kremes renyah, lalu sajikan '
          'bersama sambal terasi, irisan timun, dan kemangi.',
    ],
    tip:
        'Pastikan air sisa ungkepan sudah benar-benar bersuhu ruang sebelum '
        'dicampur tepung tapioka dan baking powder, serta kucurkan ke minyak '
        'yang benar-benar panas agar kremesan langsung mekar bersarang dan '
        'tidak menggumpal.',
  ),
  SeedRecipe(
    code: 'B08',
    cutId: 'bebek_paha_bawah',
    title: 'Bebek Masak Palekko Khas Bugis',
    minutes: 60,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b08_bebek_palekko_bugis.png',
    ingredients: [
      '4 pcs paha bawah bebek (± 600 g / 6 ons), potong 3 bagian per pcs '
          'bersama tulangnya',
      '3 sdm (45 ml) air asam jawa kental & 1 sdt garam',
      '10 siung (85 g) bawang merah & 6 siung (30 g) bawang putih',
      '20 buah (60 g) cabai rawit merah/oranye (+ 10 buah utuh)',
      '6 buah (30 g) cabai merah keriting',
      '25 g kunyit segar, 15 g jahe, & 25 g lengkuas muda',
      '1 sdt (4 g) merica butiran',
      '3 batang serai (2 memarkan, 1 iris tipis bagian putihnya)',
      '6 lembar daun jeruk purut, sobek-sobek',
      '300 ml air, 4 sdm (60 ml) minyak goreng, 1 sdt garam, & ½ sdt gula '
          'merah',
    ],
    steps: [
      'Remas-remas potongan paha bawah bebek dengan air asam jawa kental '
          'dan 1 sdt garam, lalu diamkan selama 15 menit agar bau amis '
          'hilang dan rasa asam segar meresap.',
      'Haluskan bawang merah, bawang putih, 20 cabai rawit, cabai '
          'keriting, kunyit, jahe, lengkuas, dan merica butiran.',
      'Panaskan 4 sdm minyak goreng, tumis bumbu halus bersama serai '
          'geprek dan daun jeruk pada api sedang selama 6–7 menit hingga '
          'matang wangi dan pecah minyak.',
      'Masukkan potongan bebek beserta sisa air asam marinasinya, aduk '
          'rata selama 3 menit hingga daging berubah warna dan terbalut '
          'bumbu kuning-merah pedas.',
      'Tuang 300 ml air, tambahkan 1 sdt garam dan gula merah, lalu '
          'tutup wajan dan masak dengan api kecil–sedang selama 30–35 menit '
          'hingga daging paha bawah empuk.',
      'Masukkan 10 cabai rawit utuh dan irisan serai tipis, buka tutup '
          'wajan dan masak 5–7 menit hingga kuah menyusut kental nyemek '
          'berminyak, lalu sajikan hangat.',
    ],
    tip:
        'Ciri khas Nasu Palekko Bugis terletak pada potongan daging bebek '
        'berukuran sedang yang diremas air asam pekat sebelum ditumis '
        'bersama cabai rawit dan merica melimpah sehingga pedasnya tajam '
        'namun segar.',
  ),
  SeedRecipe(
    code: 'B09',
    cutId: 'bebek_paha_bawah',
    title: 'Duck Leg Confit Bawang Putih & Thyme',
    minutes: 150,
    difficulty: 'Sulit',
    servings: 4,
    image: 'b09_duck_leg_confit.png',
    ingredients: [
      '4 pcs paha bawah bebek utuh (± 600 g / 6 ons)',
      '1½ sdm (22 g) garam laut kasar (coarse sea salt)',
      '1 sdt (4 g) lada hitam tumbuk kasar & 1 sdt (5 g) gula pasir',
      '4 siung bawang putih geprek & 2 lembar bay leaf',
      '6 tangkai thyme segar (4 untuk confit, 2 untuk sajian)',
      '450 ml lemak bebek cair (duck fat) atau minyak zaitun light / kanola',
      '1 bonggol (± 10–12 siung / 60 g) bawang putih utuh berkulit',
      '400 g (4 ons / ± 8–10 butir) kentang baby, belah dua',
      '½ sdt garam halus & ¼ sdt lada hitam untuk kentang panggang',
    ],
    steps: [
      'Lumuri seluruh permukaan 4 pcs paha bawah bebek dengan garam '
          'kasar, lada hitam, gula pasir, bawang putih geprek, bay leaf, dan '
          '2 tangkai thyme; simpan tertutup di kulkas minimal 2–6 jam (dry '
          'curing).',
      'Bilas cepat permukaan paha bebek dengan air dingin untuk membuang '
          'sisa kristal garam berlebih, lalu tepuk hingga benar-benar kering '
          'memakai tisu dapur.',
      'Susun paha bebek rapat dalam panci tebal/loyang dalam bersama '
          '10–12 siung bawang putih utuh dan 2 tangkai thyme, lalu tuang 450 '
          'ml lemak bebek/minyak hingga seluruh daging terendam.',
      'Masak sangat perlahan (slow poach) di oven suhu 135°C atau di '
          'atas api kompor paling kecil selama 120 menit (minyak hanya '
          'bergelembung sangat halus, tidak boleh mendidih keras) hingga '
          'daging sangat empuk.',
      'Angkat paha bebek dan bawang putih karamel; baluri belahan '
          'kentang baby dengan 2 sdm lemak bekas confit, garam, dan lada, '
          'lalu panggang di oven 210°C (atau wajan) selama 20 menit hingga '
          'keemasan.',
      'Panggang paha bebek di wajan panas dengan sisi kulit di bawah '
          'selama 5–7 menit hingga kulitnya ekstra garing kecokelatan, lalu '
          'sajikan bersama kentang panggang, bawang putih karamel, dan thyme '
          'segar.',
    ],
    tip:
        'Jaga suhu lemak confit tetap rendah (sekitar 120–135°C, hanya '
        'tampak gelembung kecil sesekali) supaya jaringan kolagen paha bawah '
        'meleleh lembut tanpa membuat serat daging mengeras.',
  ),
  // ------------------------------------------------------------- SAYAP
  SeedRecipe(
    code: 'B10',
    cutId: 'bebek_sayap',
    title: 'Sayap Bebek Masak Kecap Rempah',
    minutes: 55,
    difficulty: 'Mudah',
    servings: 4,
    image: 'b10_sayap_bebek_kecap_rempah.png',
    ingredients: [
      '7 pcs sayap bebek utuh (± 700 g / 7 ons), potong dua di persendian',
      '1 ruas (25 g) jahe segar, iris tipis melebar',
      '6 siung (50 g) bawang merah iris tipis & 5 siung (25 g) bawang putih '
          'geprek',
      '2 butir bunga lawang (pekak), 4 cm kayu manis batang, & 3 butir '
          'cengkeh',
      '5 sdm (75 ml) kecap manis',
      '2 sdm (30 ml) kecap asin & 1 sdm (15 ml) saus tiram',
      '1 sdm (15 g) gula merah / gula batu & ½ sdt lada putih bubuk',
      '2 sdm (30 ml) minyak goreng & 450 ml air',
      '½ sdt garam',
      '1 batang (15 g) daun bawang hijau, iris tipis untuk taburan',
    ],
    steps: [
      'Rebus potongan sayap bebek dalam air mendidih bersama 2 iris jahe '
          'selama 5 menit (blanching) untuk mengangkat buih kotoran dan '
          'lemak berlebih, lalu angkat dan bilas bersih.',
      'Panaskan 2 sdm minyak goreng di wajan, tumis bawang merah, bawang '
          'putih, sisa irisan jahe, bunga lawang, kayu manis, dan cengkeh '
          'selama 2–3 menit hingga harum.',
      'Masukkan potongan sayap bebek, aduk di atas api sedang selama 2 '
          'menit hingga permukaan kulitnya sedikit mengencang.',
      'Tambahkan kecap manis, kecap asin, saus tiram, gula merah, lada '
          'putih, dan garam; aduk rata selama 1 menit hingga kecap sedikit '
          'terkaramelisasi membalut sayap.',
      'Tuang 450 ml air, tutup wajan, dan masak dengan api kecil–sedang '
          'selama 30–35 menit sampai daging dan kulit sayap empuk sempurna.',
      'Buka tutup wajan, besarkan api sedikit selama 5–7 menit hingga '
          'kuah menyusut kental mengilap seperti glasir cokelat gelap, lalu '
          'tata di piring dengan taburan irisan daun bawang.',
    ],
    tip:
        'Merebus singkat (blanching) sayap bebek selama 5 menit sebelum '
        'ditumis kecap membuat kuah kecap hasil akhirnya jauh lebih jernih, '
        'mengilap bersih, dan bebas aroma amis.',
  ),
  SeedRecipe(
    code: 'B11',
    cutId: 'bebek_sayap',
    title: 'Sayap Bebek Bacem Karamel',
    minutes: 65,
    difficulty: 'Mudah',
    servings: 4,
    image: 'b11_sayap_bebek_bacem.png',
    ingredients: [
      '7 pcs sayap bebek utuh (± 700 g / 7 ons), potong dua & cuci dengan 1 '
          'jeruk nipis',
      '8 siung (65 g) bawang merah & 5 siung (25 g) bawang putih',
      '1 sdm (8 g) ketumbar sangrai, 3 butir kemiri sangrai, & ½ sdt jintan',
      '80 g (0,8 ons) gula merah / gula aren gelap, sisir halus',
      '3 sdm (45 ml) kecap manis & 2 sdm (30 ml) air asam jawa',
      '500 ml air kelapa tua',
      '30 g lengkuas memarkan, 4 lembar daun salam, & 2 batang serai geprek',
      '1½ sdt (8 g) garam',
      '400 ml minyak goreng (untuk menggoreng singkat)',
      '2 sdm (15 g) bawang merah goreng renyah & 8–10 buah cabai rawit hijau '
          'utuh',
    ],
    steps: [
      'Haluskan bawang merah, bawang putih, ketumbar sangrai, kemiri, '
          'dan jintan hingga lembut.',
      'Susun potongan sayap bebek di dalam wajan/panci lebar, lalu '
          'masukkan bumbu halus, lengkuas, daun salam, serai, gula merah '
          'sisir, kecap manis, air asam jawa, garam, dan 500 ml air kelapa.',
      'Masak dengan api kecil–sedang dalam keadaan tertutup selama 40 '
          'menit hingga sayap bebek empuk dan bumbu manis-gurih meresap '
          'sampai ke tulang.',
      'Buka tutup wajan dan lanjutkan memasak selama 10 menit sambil '
          'sesekali dibalik pelan hingga air kelapa menyusut habis menjadi '
          'lapisan karamel kental; angkat dan angin-anginkan 10 menit.',
      'Panaskan minyak dengan api sedang–kecil, goreng sayap bebek bacem '
          'sangat singkat selama 1–1,5 menit saja per sisi hingga berwarna '
          'cokelat mahoni mengilap tanpa gosong, lalu tiriskan.',
      'Tata sayap bebek bacem di piring saji, taburi bawang merah goreng '
          'renyah, dan lengkapi dengan cabai rawit hijau utuh di sisinya.',
    ],
    tip:
        'Gunakan air kelapa asli dan goreng baceman dengan api sedang–kecil '
        'tidak lebih dari 90 detik per sisi, karena kandungan gula aren dan '
        'air kelapa yang tinggi sangat cepat terkaramelisasi di minyak panas.',
  ),
  SeedRecipe(
    code: 'B12',
    cutId: 'bebek_sayap',
    title: 'Sayap Bebek Rica-Rica Kemangi',
    minutes: 55,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b12_sayap_bebek_rica_rica.png',
    ingredients: [
      '7 pcs sayap bebek utuh (± 700 g / 7 ons), potong dua di sendi',
      '1 buah jeruk nipis & 1½ sdt (8 g) garam',
      '15 buah (75 g) cabai merah keriting & 15 buah (45 g) cabai rawit merah',
      '10 siung (85 g) bawang merah & 5 siung (25 g) bawang putih',
      '20 g jahe segar & 15 g kunyit segar',
      '2 batang serai (1 memarkan, 1 iris serong halus bagian putihnya)',
      '6 lembar daun jeruk sobek-sobek & 1 lembar daun pandan kecil simpul',
      '4 sdm (60 ml) minyak goreng & 350 ml air',
      '½ sdt gula pasir & ½ sdt kaldu bubuk',
      '2 ikat (± 50 g / ½ ons) daun kemangi segar, petik daunnya',
    ],
    steps: [
      'Lumuri potongan sayap bebek dengan air jeruk nipis dan ½ sdt '
          'garam selama 10 menit, bilas bersih, lalu rebus 10 menit dalam '
          'air mendidih dan tiriskan.',
      'Ulek kasar atau chopper kasar cabai merah keriting, cabai rawit '
          'merah, bawang merah, bawang putih, jahe, dan kunyit.',
      'Panaskan 4 sdm minyak goreng, tumis bumbu rica ulek kasar bersama '
          'serai, daun jeruk, dan daun pandan pada api sedang selama 6 menit '
          'hingga matang merah berminyak.',
      'Masukkan potongan sayap bebek, aduk rata selama 2 menit hingga '
          'seluruh kulit sayap terbalut bumbu pedas.',
      'Tuang 350 ml air, bumbui 1 sdt garam, gula pasir, dan kaldu '
          'bubuk; masak dengan api kecil–sedang tertutup selama 25 menit '
          'lalu buka tutup hingga kuah menyusut pekat berminyak.',
      'Matikan api, masukkan daun kemangi segar, aduk cepat 20–30 detik '
          'saja hingga kemangi harum namun tetap hijau segar, lalu segera '
          'sajikan.',
    ],
    tip:
        'Masukkan daun kemangi sesaat sebelum diangkat ketika api sudah '
        'dimatikan supaya daunnya tidak menghitam dan aroma segarnya tetap '
        'kuat menyatu dengan minyak pedas rica-rica.',
  ),
  // ------------------------------------------------------------- LEHER
  SeedRecipe(
    code: 'B13',
    cutId: 'bebek_leher',
    title: 'Leher Bebek Goreng Sambal Korek',
    minutes: 55,
    difficulty: 'Mudah',
    servings: 4,
    image: 'b13_leher_bebek_sambal_korek.png',
    ingredients: [
      '5–6 batang leher bebek bersih berkulit (± 600 g / 6 ons), potong ruas '
          '3–4 cm',
      '1 buah jeruk nipis (untuk mencuci leher bebek)',
      '6 siung bawang putih, 6 siung bawang merah, & 3 butir kemiri sangrai',
      '15 g kunyit, 15 g jahe, & 1 sdt (4 g) ketumbar sangrai',
      '2 batang serai geprek, 4 lembar daun jeruk, & 2 lembar daun salam',
      '400 ml air & 1½ sdt (8 g) garam (untuk mengungkep)',
      '600 ml minyak goreng',
      '25 buah (75 g / 0,75 ons) cabai rawit merah & oranye segar',
      '5 siung (25 g) bawang putih mentah, ¾ sdt garam, & ¼ sdt kaldu bubuk',
      '1 buah (100 g / 1 ons) timun segar iris & 1 ikat kecil daun kemangi',
    ],
    steps: [
      'Bersihkan potongan ruas leher bebek dari sisa lemak/saluran di '
          'dalamnya, lumuri air jeruk nipis selama 10 menit, lalu bilas '
          'bersih.',
      'Haluskan 6 bawang putih, bawang merah, kemiri, kunyit, jahe, dan '
          'ketumbar, lalu ungkep leher bebek bersama bumbu halus, serai, '
          'daun jeruk, daun salam, 1½ sdt garam, dan 400 ml air selama 35 '
          'menit api kecil hingga empuk dan air habis.',
      'Panaskan minyak goreng cukup banyak, goreng ruas leher bebek pada '
          'api sedang selama 5–6 menit hingga kulitnya kering renyah '
          'berwarna cokelat keemasan, lalu tiriskan.',
      'Ulek kasar 25 cabai rawit merah, 5 siung bawang putih mentah, ¾ '
          'sdt garam, dan kaldu bubuk di atas cobek batu.',
      'Ambil 5 sdm (75 ml) minyak panas mendidih langsung dari wajan '
          'bekas menggoreng bebek, siramkan ke atas ulekan sambal korek, '
          'lalu tekan-aduk dengan ulekan hingga harum.',
      'Sajikan ruas leher bebek goreng garing di piring bersama sambal '
          'korek berminyak, irisan timun, dan daun kemangi segar.',
    ],
    tip:
        'Menyiram sambal korek menggunakan minyak panas bekas menggoreng '
        'leher bebek memberikan rasa gurih kaldu dan rempah ungkep yang jauh '
        'lebih sedap dibanding memakai minyak baru.',
  ),
  SeedRecipe(
    code: 'B14',
    cutId: 'bebek_leher',
    title: 'Leher Bebek Mercon Pedas',
    minutes: 55,
    difficulty: 'Mudah',
    servings: 4,
    image: 'b14_leher_bebek_mercon.png',
    ingredients: [
      '5–6 batang leher bebek bersih berkulit (± 600 g / 6 ons), potong ruas '
          '3–4 cm',
      '1 liter air, 2 lembar daun salam, 20 g jahe geprek, & 1 sdt garam',
      '25 buah (75 g) cabai rawit merah (ulek kasar) + 15 buah cabai rawit '
          'utuh',
      '12 buah (60 g) cabai merah keriting',
      '10 siung (85 g) bawang merah & 5 siung (25 g) bawang putih',
      '15 g jahe & 10 g kencur segar',
      '2 batang serai memarkan & 6 lembar daun jeruk sobek-sobek',
      '5 sdm (75 ml) minyak goreng & 200 ml air kaldu sisa rebusan leher',
      '1 sdm (15 ml) kecap manis & 1 sdt (6 g) gula merah sisir',
      '1 sdt (5 g) garam & ½ sdt kaldu bubuk',
    ],
    steps: [
      'Rebus potongan ruas leher bebek dalam 1 liter air bersama daun '
          'salam, jahe geprek, dan 1 sdt garam selama 35 menit (atau 15 '
          'menit presto) hingga empuk; tiriskan leher dan saring 200 ml air '
          'kaldunya.',
      'Ulek kasar atau giling kasar 25 cabai rawit merah, cabai merah '
          'keriting, bawang merah, bawang putih, 15 g jahe, dan kencur.',
      'Panaskan 5 sdm minyak goreng, tumis sambal mercon kasar bersama '
          'serai dan daun jeruk pada api sedang selama 6–7 menit hingga '
          'benar-benar matang dan minyak berubah merah menyala.',
      'Masukkan ruas leher bebek yang sudah empuk beserta 15 cabai rawit '
          'utuh, aduk rata selama 2 menit.',
      'Tuang 200 ml air kaldu rebusan, tambahkan kecap manis, gula '
          'merah, 1 sdt garam, dan kaldu bubuk.',
      'Masak di atas api sedang–kecil selama 12–15 menit sambil diaduk '
          'hingga kuah menyusut kental berminyak pekat meresap ke sela '
          'tulang leher, lalu sajikan hangat.',
    ],
    tip:
        'Pastikan bumbu cabai mercon ditumis sampai benar-benar pecah minyak '
        'sebelum kaldu dituang, supaya rasa pedasnya bulat, gurih, dan tidak '
        'berbau cabai mentah (langu).',
  ),
  SeedRecipe(
    code: 'B15',
    cutId: 'bebek_leher',
    title: 'Krengsengan Leher Bebek Petis',
    minutes: 60,
    difficulty: 'Sedang',
    servings: 4,
    image: 'b15_krengsengan_leher_bebek.png',
    ingredients: [
      '5–6 batang leher bebek bersih berkulit (± 600 g / 6 ons), potong ruas '
          '3–4 cm',
      '20 g jahe geprek & 800 ml air (untuk rebusan awal)',
      '8 siung (65 g) bawang merah, 5 siung (25 g) bawang putih, & 4 butir '
          'kemiri sangrai',
      '1 sdt (4 g) merica butiran, ¼ sdt pala bubuk, & 10 g jahe',
      '2 sdm penuh (35 g) petis udang hitam khas Jawa Timur',
      '5 sdm (75 ml) kecap manis',
      '2 lembar daun jeruk, 3 sdm (45 ml) minyak goreng, & 450 ml air',
      '10 buah (30 g) cabai rawit merah (5 iris serong, 5 utuh)',
      '1 buah (80 g) tomat merah segar, potong wedges kecil',
      '1 sdt (5 g) garam, ½ sdt gula pasir, & 2 sdm (15 g) bawang merah '
          'goreng',
    ],
    steps: [
      'Rebus potongan ruas leher bebek dalam 800 ml air mendidih bersama '
          '20 g jahe geprek selama 15 menit untuk membuang lemak kotor dan '
          'bau amis, lalu angkat dan tiriskan.',
      'Haluskan bawang merah, bawang putih, kemiri sangrai, merica, '
          'pala, dan 10 g jahe, lalu tumis dengan 3 sdm minyak bersama daun '
          'jeruk hingga matang harum kekuningan.',
      'Kecilkan api, masukkan 2 sdm petis udang hitam dan 5 sdm kecap '
          'manis langsung ke dalam tumisan bumbu, lalu aduk selama 1 menit '
          'hingga petis larut berbuih dan terkaramelisasi wangi.',
      'Masukkan ruas leher bebek, aduk hingga seluruh permukaannya '
          'terbalut bumbu petis cokelat pekat, lalu tuang 450 ml air, garam, '
          'dan gula pasir.',
      'Tutup wajan dan masak dengan api kecil–sedang selama 25–30 menit '
          'hingga daging di sela tulang leher empuk dan kuah menyusut kental '
          'pekat.',
      'Masukkan cabai rawit merah dan potongan tomat, masak 2–3 menit '
          'saja agar tomat tetap segar, lalu sajikan hangat dengan taburan '
          'bawang merah goreng.',
    ],
    tip:
        'Ikut menumis petis udang sebentar di dalam minyak bumbu panas '
        'sebelum menuang air membuat aroma petis jauh lebih harum gurih dan '
        'kuah krengsengan langsung mengental alami.',
  ),
];
