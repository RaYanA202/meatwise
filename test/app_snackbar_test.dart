import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meatwise/utils/app_snackbar.dart';

void main() {
  late ScaffoldMessengerState messenger;

  Future<void> pumpHost(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              messenger = ScaffoldMessenger.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
  }

  testWidgets('SnackBar dengan aksi hilang otomatis setelah 4 detik', (
    tester,
  ) async {
    await pumpHost(tester);
    var undoCount = 0;

    AppSnackBar.show(
      messenger,
      message: '"Chicken Katsu" dihapus dari Favorit.',
      actionLabel: 'Urungkan',
      onAction: () => undoCount++,
    );
    await tester.pumpAndSettle();

    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.persist, isFalse);
    expect(snackBar.duration, const Duration(seconds: 4));
    expect(find.text('Urungkan'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(SnackBar), findsOneWidget);

    await tester.pump(const Duration(seconds: 1, milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
    expect(undoCount, 0);
  });

  testWidgets('SnackBar baru langsung menggantikan yang lama', (tester) async {
    await pumpHost(tester);

    AppSnackBar.show(messenger, message: 'Pesan lama', actionLabel: 'A');
    AppSnackBar.show(
      messenger,
      message: 'Pesan baru',
      actionLabel: 'Lihat Belanja',
      onAction: () {},
    );
    await tester.pumpAndSettle();

    expect(find.text('Pesan lama'), findsNothing);
    expect(find.text('Pesan baru'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4, milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing, reason: 'antrean kosong');
  });
}
