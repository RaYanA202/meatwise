import 'package:flutter_test/flutter_test.dart';
import 'package:meatwise/database/db_seeder.dart';
import 'package:meatwise/utils/ingredient_scaler.dart';

String scale(String text, int base, int target) =>
    scaleIngredient(text, baseServings: base, targetServings: target);

void main() {
  group('Porsi sama / tidak valid', () {
    test('mengembalikan string asli persis', () {
      const text = '2 pcs dada bebek (± 500 g / 5 ons), potong 3 cm';
      expect(identical(scale(text, 4, 4), text), isTrue);
      expect(scale(text, 0, 4), text);
      expect(scale(text, 4, 0), text);
    });
  });

  group('Bilangan bulat & desimal', () {
    test('2x, 0.5x, 1.5x', () {
      expect(scale('500 g tepung terigu', 2, 4), '1 kg tepung terigu');
      expect(scale('500 g tepung terigu', 4, 2), '250 g tepung terigu');
      expect(scale('400 g fillet ikan', 2, 3), '600 g fillet ikan');
      expect(scale('8 siung bawang merah', 4, 8), '16 siung bawang merah');
      expect(scale('8 siung bawang merah', 4, 2), '4 siung bawang merah');
      expect(scale('2 buah tomat', 2, 3), '3 buah tomat');
    });

    test('desimal koma & titik Indonesia', () {
      expect(scale('1,5 liter santan', 6, 12), '3 liter santan');
      expect(scale('1,5 liter santan', 6, 3), '750 ml santan');
      expect(scale('1,5 sdt garam', 2, 3), '2¼ sdt garam');
      expect(scale('2.5 sdm kecap', 2, 4), '5 sdm kecap');
      expect(scale('2.5 sdm kecap', 2, 1), '1¼ sdm kecap');
    });

    test('± dan pembulatan gram besar', () {
      expect(scale('(± 400 g)', 2, 4), '(± 800 g)');
      expect(scale('325 g daging', 4, 6), '488 g daging');
      // 22,5 g -> dibulatkan ke bilangan bulat terdekat (>= 20 g).
      expect(scale('15 g kunyit', 4, 6), '23 g kunyit');
      expect(scale('15 g kunyit', 4, 2), '7,5 g kunyit');
    });
  });

  group('Pecahan Unicode', () {
    test('½, ¼, 1½', () {
      expect(scale('½ sdt merica', 2, 4), '1 sdt merica');
      expect(scale('½ sdt merica', 4, 2), '¼ sdt merica');
      expect(scale('½ sdt merica', 2, 3), '¾ sdt merica');
      expect(scale('¼ butir pala', 4, 8), '1 butir pala');
      expect(scale('1½ sdt garam', 4, 8), '3 sdt garam');
      expect(scale('1½ sdt garam', 4, 2), '¾ sdt garam');
      expect(scale('1½ sdt garam', 4, 6), '2¼ sdt garam');
    });

    test('hasil desimal dibalik ke pecahan rapi', () {
      expect(scale('1 sdt garam', 3, 1), '⅓ sdt garam');
      expect(scale('1 sdt garam', 2, 5), '2½ sdt garam');
      expect(scale('1 buah jeruk nipis', 4, 1), '¼ buah jeruk nipis');
      expect(scale('1 sdm air asam jawa', 5, 6), '1,2 sdm air asam jawa');
    });
  });

  group('Rentang', () {
    test('5–6 dan 560–600', () {
      expect(scale('5–6 batang leher bebek', 4, 8), '10–12 batang leher bebek');
      expect(scale('5–6 batang leher bebek', 4, 2), '2½–3 batang leher bebek');
      expect(scale('± 560–600 g', 4, 2), '± 280–300 g');
      expect(scale('± 560–600 g', 4, 6), '± 840–900 g');
      expect(scale('5,6–6 ons', 4, 2), '2,8–3 ons');
      expect(scale('10–12 siung', 4, 2), '5–6 siung');
    });

    test('rentang yang sama setelah dibulatkan diringkas', () {
      expect(scale('2–2 sdm', 2, 4), '4 sdm');
    });
  });

  group('Takaran ganda dalam satu baris', () {
    test('(± 500 g / 5 ons)', () {
      const text = '2 pcs dada bebek fillet berkulit (± 500 g / 5 ons)';
      expect(
        scale(text, 4, 2),
        '1 pcs dada bebek fillet berkulit (± 250 g / 2,5 ons)',
      );
      expect(
        scale(text, 4, 6),
        '3 pcs dada bebek fillet berkulit (± 750 g / 7,5 ons)',
      );
    });

    test('dua bahan dalam satu baris', () {
      expect(
        scale(
          '10 siung (85 g) bawang merah & 5 siung (25 g) bawang putih',
          4,
          8,
        ),
        '20 siung (170 g) bawang merah & 10 siung (50 g) bawang putih',
      );
    });
  });

  group('Angka non-takaran tidak berubah', () {
    test('cm / mm / dimensi', () {
      expect(
        scale('500 g dada ayam fillet, potong dadu 2 cm', 3, 6),
        '1 kg dada ayam fillet, potong dadu 2 cm',
      );
      expect(
        scale('5–6 batang leher bebek, potong ruas 3–4 cm', 4, 8),
        '10–12 batang leher bebek, potong ruas 3–4 cm',
      );
      expect(scale('4 cm kayu manis', 5, 10), '4 cm kayu manis');
      expect(
        scale('750 g daging, potong tebal 1,5 cm', 5, 10),
        '1,5 kg daging, potong tebal 1,5 cm',
      );
      expect(
        scale('1 kg daging, potong 5x5 cm', 6, 12),
        '2 kg daging, potong 5x5 cm',
      );
      expect(scale('irisan 3 mm', 2, 4), 'irisan 3 mm');
    });

    test('suhu, durasi, instruksi potong, berat per buah', () {
      expect(
        scale('1 liter minyak, panaskan 170°C selama 10 menit', 2, 4),
        '2 liter minyak, panaskan 170°C selama 10 menit',
      );
      expect(scale('200°C', 2, 4), '200°C');
      expect(scale('2 buah tomat, potong 4', 5, 10), '4 buah tomat, potong 4');
      expect(
        scale('1 kg sayap ayam, potong 2 bagian', 3, 6),
        '2 kg sayap ayam, potong 2 bagian',
      );
      expect(
        scale('2 potong has dalam sapi @200 g, tebal 3 cm', 2, 4),
        '4 potong has dalam sapi @200 g, tebal 3 cm',
      );
    });
  });

  group('Satuan utuh (tidak bisa dibagi)', () {
    test('lembar / butir minimal 1 & bilangan bulat', () {
      expect(scale('2 lembar daun salam', 3, 1), '1 lembar daun salam');
      expect(scale('3 butir cengkeh', 4, 6), '5 butir cengkeh');
      expect(scale('1 butir telur', 2, 1), '1 butir telur');
    });
  });

  group('Seluruh 63 resep MeatWise', () {
    final recipes = DbSeeder.allRecipes;
    final number = RegExp(r'\d+(?:[.,]\d+)*[½¼¾⅓⅔⅛]?|[½¼¾⅓⅔⅛]');
    final longDecimal = RegExp(r'\d,\d{2,}');

    // Rentang yang ujungnya sama setelah dibulatkan boleh diringkas.
    final range = RegExp(r'#\s*[–-]\s*#');
    String skeleton(String text) =>
        text.replaceAll(number, '#').replaceAll(range, '#');

    test('tanpa NaN/Infinity/desimal panjang & teks tetap utuh', () {
      expect(recipes, hasLength(63));
      var checked = 0;
      for (final recipe in recipes) {
        for (final target in [1, 2, 4, 6, 8]) {
          for (final ingredient in recipe.ingredients) {
            final scaled = scale(ingredient, recipe.servings, target);
            final reason =
                '${recipe.code} ${recipe.servings}->$target: $scaled';
            expect(scaled, isNot(contains('NaN')), reason: reason);
            expect(scaled, isNot(contains('Infinity')), reason: reason);
            expect(scaled, isNot(contains('null')), reason: reason);
            expect(scaled.trim(), isNotEmpty, reason: reason);
            if (!longDecimal.hasMatch(ingredient)) {
              expect(longDecimal.hasMatch(scaled), isFalse, reason: reason);
            }
            // Hanya angka (dan g<->kg / ml<->liter) yang boleh berubah.
            final normalized = skeleton(scaled)
                .replaceAll('# kg', '# g')
                .replaceAll('# liter', '# ml');
            final original = skeleton(ingredient)
                .replaceAll('# kg', '# g')
                .replaceAll('# liter', '# ml');
            expect(normalized, original, reason: reason);
            checked++;
          }
        }
      }
      expect(checked, greaterThan(3000));
    });

    test('kembali ke porsi asli = teks resep asli', () {
      for (final recipe in recipes) {
        for (final ingredient in recipe.ingredients) {
          expect(
            scale(ingredient, recipe.servings, recipe.servings),
            ingredient,
          );
        }
      }
    });
  });
}
