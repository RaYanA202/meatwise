import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meatwise/database/catalog_dao.dart';
import 'package:meatwise/database/database_helper.dart';
import 'package:meatwise/database/favorite_dao.dart';
import 'package:meatwise/database/shopping_dao.dart';
import 'package:meatwise/models/recipe.dart';
import 'package:meatwise/providers/favorites_provider.dart';
import 'package:meatwise/providers/shopping_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _expectedFreshCounts = {
  'animals': 4,
  'cuts': 21,
  'recipes': 63,
  'favorites': 0,
  'shopping_items': 0,
};

String _code(String prefix, int i) => '$prefix${'$i'.padLeft(2, '0')}';

final _allRecipeCodes = {
  for (var i = 1; i <= 15; i++) _code('A', i),
  for (var i = 1; i <= 21; i++) _code('S', i),
  for (var i = 1; i <= 12; i++) _code('I', i),
  for (var i = 1; i <= 15; i++) _code('B', i),
};

void main() {
  late DatabaseHelper helper;
  late CatalogDao catalog;

  setUpAll(sqfliteFfiInit);

  setUp(() {
    helper = DatabaseHelper(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    catalog = CatalogDao(helper);
  });

  tearDown(() => helper.close());

  group('Seeding onCreate', () {
    test('4 hewan, 21 potongan, 63 resep; favorit & belanja kosong', () async {
      expect(await catalog.tableCounts(), _expectedFreshCounts);
    });

    test('metadata hewan sesuai kartu Beranda', () async {
      final animals = await catalog.getAnimals();
      expect(animals.map((a) => a.metaLine), [
        'Unggas · 5 Bagian · 15 Resep',
        'Daging Merah · 7 Bagian · 21 Resep',
        'Seafood · 4 Bagian · 12 Resep',
        'Unggas · 5 Bagian · 15 Resep',
      ]);
      expect(animals.map((a) => a.name), ['Ayam', 'Sapi', 'Ikan', 'Bebek']);
      expect(
        (await catalog.getAnimals(category: 'Seafood')).single.name,
        'Ikan',
      );
      expect(
        (await catalog.getAnimals(category: 'Unggas')).map((a) => a.name),
        ['Ayam', 'Bebek'],
      );
      final bebek = (await catalog.getAnimal('bebek'))!;
      expect(bebek.cutsPreview, 'Dada, Paha, Sayap, Leher');
      expect(bebek.imageAsset, 'assets/images/anatomy/bebek_2d_cream.png');
      expect(bebek.highlightAsset, 'assets/images/anatomy/bebek_2d_red.png');
    });

    test('setiap potongan punya tepat 3 resep & hotspot 0..1', () async {
      for (final animal in await catalog.getAnimals()) {
        final cuts = await catalog.getCutsByAnimal(animal.id);
        expect(cuts, hasLength(animal.cutCount));
        for (final cut in cuts) {
          expect(cut.hotspotX, inInclusiveRange(0, 1));
          expect(cut.hotspotY, inInclusiveRange(0, 1));
          expect(await catalog.getRecipesByCut(cut.id), hasLength(3));
        }
      }
      final ikan = await catalog.getCutsByAnimal('ikan');
      expect(ikan.first.name, 'Kepala');
      expect(ikan.first.hotspotX, 0.264);
      expect(ikan.first.hotspotY, 0.480);

      final bebek = await catalog.getCutsByAnimal('bebek');
      expect(
        {for (final c in bebek) c.id: (c.hotspotX, c.hotspotY)},
        {
          'bebek_dada': (0.32, 0.57),
          'bebek_paha_atas': (0.56, 0.64),
          'bebek_paha_bawah': (0.57, 0.73),
          'bebek_sayap': (0.55, 0.52),
          'bebek_leher': (0.34, 0.32),
        },
      );
    });

    test('isi resep lengkap & file gambar benar-benar ada', () async {
      final codes = <String>{};
      for (final animal in await catalog.getAnimals()) {
        for (final cut in await catalog.getCutsByAnimal(animal.id)) {
          for (final recipe in await catalog.getRecipesByCut(cut.id)) {
            codes.add(recipe.code);
            expect(
              recipe.ingredients.length,
              greaterThanOrEqualTo(5),
              reason: recipe.code,
            );
            expect(
              recipe.steps.length,
              inInclusiveRange(5, 6),
              reason: recipe.code,
            );
            expect(recipe.chefTip, isNotEmpty);
            expect(recipe.animalId, animal.id);
            expect(
              File(recipe.imageAsset).existsSync(),
              isTrue,
              reason: '${recipe.code} -> ${recipe.imageAsset}',
            );
          }
        }
        expect(File(animal.imageAsset).existsSync(), isTrue);
        expect(File(animal.highlightAsset).existsSync(), isTrue);
      }
      expect(codes, _allRecipeCodes);
      expect(codes, hasLength(63));
    });
  });

  group('Pencarian SQLite', () {
    test('cocok ke judul, potongan, dan hewan (multi kata)', () async {
      final iga = await catalog.searchRecipes('iga');
      expect(iga.map((r) => r.code), containsAll(['S19', 'S20', 'S21']));

      final ayamMadu = await catalog.searchRecipes('ayam madu');
      expect(ayamMadu.first.code, 'A01');

      final paha = await catalog.searchCuts('paha');
      expect(paha.map((c) => '${c.name} · ${c.animalName}'), [
        'Paha Atas · Ayam',
        'Paha Bawah · Ayam',
        'Paha Belakang · Sapi',
        'Paha Atas · Bebek',
        'Paha Bawah · Bebek',
      ]);
    });

    test('potongan & resep Bebek bisa ditemukan', () async {
      final cuts = await catalog.searchCuts('bebek');
      expect(cuts.map((c) => c.name), [
        'Dada',
        'Paha Atas',
        'Paha Bawah',
        'Sayap',
        'Leher',
      ]);
      expect((await catalog.searchCuts('leher')).single.animalName, 'Bebek');

      final recipes = await catalog.searchRecipes('bebek');
      expect(recipes, hasLength(15));
      expect(recipes.every((r) => r.animalName == 'Bebek'), isTrue);

      final betutu = await catalog.searchRecipes('betutu');
      expect(betutu.single.code, 'B06');
      expect(betutu.single.cutName, 'Paha Atas');

      final unggasSayap = await catalog.searchRecipes(
        'sayap',
        category: 'Unggas',
      );
      expect(unggasSayap.map((r) => r.animalId).toSet(), {'ayam', 'bebek'});
    });

    test('mencari berdasarkan nama bahan', () async {
      final kluwek = await catalog.searchRecipes('kluwek');
      expect(kluwek.map((r) => r.code), unorderedEquals(['S10', 'S19', 'B04']));
      expect(
        kluwek.map((r) => r.title),
        contains('Bebek Bumbu Hitam Khas Madura'),
      );

      final thyme = await catalog.searchRecipes('thyme');
      expect(
        thyme.map((r) => r.code),
        unorderedEquals(['B01', 'B09', 'S01', 'S17']),
      );
      // "Duck Leg Confit Bawang Putih & Thyme" cocok di judul -> teratas.
      expect(thyme.first.code, 'B09');
      expect(
        thyme.map((r) => r.title),
        containsAll([
          'Pan-Seared Duck Breast Saus Jeruk',
          'Garlic Butter Seared Tenderloin Steak',
        ]),
      );

      expect((await catalog.searchRecipes('petis')).single.code, 'B15');
      expect(
        (await catalog.searchRecipes('kluwek', category: 'Unggas')).single.code,
        'B04',
      );
    });

    test('urutan relevansi: judul > potongan/hewan > bahan', () async {
      int rank(Recipe recipe, List<String> terms) {
        bool has(String? text, String term) =>
            (text ?? '').toLowerCase().contains(term);
        if (terms.every((t) => has(recipe.title, t))) return 0;
        if (terms.every(
          (t) =>
              has(recipe.title, t) ||
              has(recipe.cutName, t) ||
              has(recipe.animalName, t),
        )) {
          return 1;
        }
        return 2;
      }

      for (final query in ['madu', 'sapi', 'jahe', 'bebek madu', 'santan']) {
        final terms = query.split(' ');
        final results = await catalog.searchRecipes(query);
        expect(results, isNotEmpty, reason: query);
        final ranks = results.map((r) => rank(r, terms)).toList();
        expect(ranks, [...ranks]..sort(), reason: '$query -> $ranks');
      }

      final madu = await catalog.searchRecipes('madu');
      expect(madu.take(2).map((r) => r.code), ['A01', 'B02']);
      expect(madu.length, greaterThan(2), reason: 'cocok juga lewat bahan');

      final sapi = await catalog.searchRecipes('sapi');
      expect(sapi.take(21).every((r) => r.animalId == 'sapi'), isTrue);
    });

    test('filter kategori & wildcard di-escape', () async {
      final fillet = await catalog.searchRecipes('fillet', category: 'Seafood');
      expect(fillet, isNotEmpty);
      expect(fillet.every((r) => r.animalId == 'ikan'), isTrue);

      expect(await catalog.searchRecipes('%'), isEmpty);
      expect(await catalog.searchRecipes('   '), isEmpty);
      // Tanda baca saja tidak boleh mencocokkan struktur JSON bahan.
      expect(await catalog.searchRecipes('","'), isEmpty);
      expect(await catalog.searchRecipes('['), isEmpty);
    });
  });

  group('Favorit (INSERT / DELETE)', () {
    test('toggle, urutan terbaru di atas, dan undo', () async {
      final favorites = FavoritesProvider(FavoriteDao(helper));
      await favorites.load();
      expect(favorites.count, 0);

      expect(await favorites.toggle('a01'), isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      expect(await favorites.toggle('s04'), isTrue);
      expect(favorites.favorites.map((f) => f.recipe.id), ['s04', 'a01']);
      expect(favorites.favorites.first.recipe.cutName, 'Paha Belakang');

      final removed = await favorites.remove('s04');
      expect(favorites.isFavorite('s04'), isFalse);
      await favorites.restore(removed!);
      expect(favorites.favorites.map((f) => f.recipe.id), ['s04', 'a01']);

      expect(await favorites.toggle('a01'), isFalse);
      expect(favorites.count, 1);

      expect(await favorites.toggle('b09'), isTrue);
      final duck = favorites.favorites.first.recipe;
      expect(duck.title, 'Duck Leg Confit Bawang Putih & Thyme');
      expect(duck.metaLine, 'Paha Bawah · Bebek · 2,5 jam · 4 Porsi');
    });
  });

  group('Daftar Belanja (CRUD)', () {
    test('batch insert tanpa duplikat, update, delete, undo, clear', () async {
      final shopping = ShoppingProvider(ShoppingDao(helper));
      await shopping.load();
      expect(shopping.isEmpty, isTrue);

      final katsu = (await catalog.getRecipe('a07'))!;
      final rendang = (await catalog.getRecipe('s04'))!;

      expect(await shopping.addFromRecipe(katsu), katsu.ingredients.length);
      expect(await shopping.addFromRecipe(katsu), 0, reason: 'anti duplikat');
      await shopping.addFromRecipe(rendang);
      await shopping.addManual('  2 bungkus kerupuk  ');

      expect(shopping.groups.map((g) => g.headerLabel), [
        'DARI: CHICKEN KATSU (2 PORSI)',
        'DARI: WEST SUMATRAN BEEF RENDANG (6 PORSI)',
        'TAMBAHAN MANUAL',
      ]);
      expect(shopping.groups.last.items.single.itemText, '2 bungkus kerupuk');

      final first = shopping.items.first;
      await shopping.toggle(first);
      expect(shopping.checkedCount, 1);

      await shopping.updateText(first, '3 potong dada ayam fillet');
      expect(shopping.items.first.itemText, '3 potong dada ayam fillet');
      expect(shopping.items.first.isChecked, isTrue);

      final total = shopping.totalCount;
      final target = shopping.items[1];
      await shopping.delete(target);
      expect(shopping.totalCount, total - 1);
      await shopping.restore(target);
      expect(shopping.items[1].id, target.id);

      await shopping.clearAll();
      expect(shopping.isEmpty, isTrue);
      expect((await catalog.tableCounts())['shopping_items'], 0);
    });

    test('bahan hasil Kalkulator Porsi + perbarui porsi (replace)', () async {
      final shopping = ShoppingProvider(ShoppingDao(helper));
      await shopping.load();
      final katsu = (await catalog.getRecipe('a07'))!; // resep asli 2 porsi
      final rendang = (await catalog.getRecipe('s04'))!;

      expect(shopping.hasRecipe('a07'), isFalse);
      expect(
        await shopping.addFromRecipe(katsu, servings: 4),
        katsu.ingredients.length,
      );
      await shopping.addFromRecipe(rendang);
      await shopping.addManual('2 bungkus kerupuk');

      expect(shopping.hasRecipe('a07'), isTrue);
      expect(shopping.recipeServingsLabel('a07'), '4 Porsi');
      expect(shopping.recipeServingsLabel('s04'), '6 Porsi');
      expect(
        shopping.groups.first.items.first.itemText,
        '4 potong dada ayam fillet (± 800 g)',
      );

      final written = await shopping.addFromRecipe(
        katsu,
        servings: 6,
        replaceExisting: true,
      );
      expect(written, katsu.ingredients.length);
      expect(shopping.recipeServingsLabel('a07'), '6 Porsi');
      // Satu grup per resep & posisi grup tetap (tidak pindah ke bawah).
      expect(shopping.groups.map((g) => g.headerLabel), [
        'DARI: CHICKEN KATSU (6 PORSI)',
        'DARI: WEST SUMATRAN BEEF RENDANG (6 PORSI)',
        'TAMBAHAN MANUAL',
      ]);
      expect(
        shopping.items.where((item) => item.recipeId == 'a07'),
        hasLength(katsu.ingredients.length),
      );
      expect(
        shopping.groups.first.items.first.itemText,
        '6 potong dada ayam fillet (± 1,2 kg)',
      );
      expect(shopping.uncheckedCount, shopping.totalCount);
    });

    test('replace mempertahankan centang item yang teksnya sama', () async {
      final shopping = ShoppingProvider(ShoppingDao(helper));
      final ayamBakar = (await catalog.getRecipe('a01'))!; // 4 porsi
      await shopping.addFromRecipe(ayamBakar);

      final jahe = shopping.items.firstWhere(
        (item) => item.itemText == '2 cm jahe, haluskan',
      );
      final paha = shopping.items.first;
      await shopping.toggle(jahe);
      await shopping.toggle(shopping.items.first);
      expect(shopping.checkedCount, 2);

      await shopping.addFromRecipe(
        ayamBakar,
        servings: 8,
        replaceExisting: true,
      );
      final byText = {for (final i in shopping.items) i.itemText: i};
      expect(byText['2 cm jahe, haluskan']!.isChecked, isTrue);
      expect(paha.itemText, '8 potong paha atas ayam (± 1 kg)');
      expect(byText['16 potong paha atas ayam (± 2 kg)']!.isChecked, isFalse);
      expect(shopping.checkedCount, 1);
    });

    test('bahan resep Bebek masuk utuh ke Daftar Belanja', () async {
      final shopping = ShoppingProvider(ShoppingDao(helper));
      final betutu = (await catalog.getRecipe('b06'))!;

      expect(await shopping.addFromRecipe(betutu), 12);
      expect(shopping.items.map((item) => item.itemText), betutu.ingredients);
      expect(
        shopping.groups.single.headerLabel,
        'DARI: BEBEK BETUTU KHAS BALI (4 PORSI)',
      );
    });
  });

  group('Migrasi database v1 -> v2', () {
    late Directory tempDir;

    setUp(() => tempDir = Directory.systemTemp.createTempSync('meatwise_'));
    tearDown(() => tempDir.deleteSync(recursive: true));

    test('menambah Bebek tanpa menghapus favorit & belanja user', () async {
      final path = '${tempDir.path}/meatwise.db';

      // Siapkan file database yang menyerupai instalasi v1: tanpa Bebek,
      // dengan 1 favorit dan 2 item belanja milik user.
      final v1Helper = DatabaseHelper(factory: databaseFactoryFfi, path: path);
      final db = await v1Helper.database;
      for (final table in ['recipes', 'cuts']) {
        await db.delete(table, where: 'animal_id = ?', whereArgs: ['bebek']);
      }
      await db.delete('animals', where: 'id = ?', whereArgs: ['bebek']);
      await db.setVersion(1);
      await FavoriteDao(v1Helper).add('a01');
      final rendang = (await CatalogDao(v1Helper).getRecipe('s04'))!;
      await ShoppingDao(v1Helper).addRecipeIngredients(rendang);
      await ShoppingDao(v1Helper).addManual('2 bungkus kerupuk');
      final itemsBefore = await ShoppingDao(v1Helper).getAll();
      expect(await CatalogDao(v1Helper).tableCounts(), {
        'animals': 3,
        'cuts': 16,
        'recipes': 48,
        'favorites': 1,
        'shopping_items': rendang.ingredients.length + 1,
      });
      await v1Helper.close();

      // Buka ulang dengan DatabaseHelper versi 2 -> onUpgrade berjalan.
      final v2Helper = DatabaseHelper(factory: databaseFactoryFfi, path: path);
      final upgraded = await v2Helper.database;
      expect(await upgraded.getVersion(), 2);

      final v2Catalog = CatalogDao(v2Helper);
      expect(await v2Catalog.tableCounts(), {
        ..._expectedFreshCounts,
        'favorites': 1,
        'shopping_items': rendang.ingredients.length + 1,
      });
      expect(
        (await v2Catalog.getAnimal('bebek'))!.metaLine,
        'Unggas · 5 Bagian · 15 Resep',
      );
      expect(await v2Catalog.getCutsByAnimal('bebek'), hasLength(5));
      expect(await FavoriteDao(v2Helper).isFavorite('a01'), isTrue);

      final itemsAfter = await ShoppingDao(v2Helper).getAll();
      expect(
        itemsAfter.map((i) => (i.id, i.itemText, i.recipeId)),
        itemsBefore.map((i) => (i.id, i.itemText, i.recipeId)),
      );
      await v2Helper.close();
    });
  });
}
