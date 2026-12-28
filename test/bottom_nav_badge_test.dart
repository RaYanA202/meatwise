import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meatwise/providers/shell_provider.dart';
import 'package:meatwise/widgets/meatwise_bottom_nav.dart';

const _countBadge = ValueKey('nav-badge-count');
const _doneBadge = ValueKey('nav-badge-done');

Widget _host({int favorites = 0, int remaining = 0, bool allChecked = false}) {
  return MaterialApp(
    home: Scaffold(
      bottomNavigationBar: MeatWiseBottomNav(
        current: ShellTab.home,
        onSelected: (_) {},
        favoritesCount: favorites,
        shoppingRemainingCount: remaining,
        shoppingAllChecked: allChecked,
      ),
    ),
  );
}

/// Pump + tunggu font Plus Jakarta Sans (dari assets/google_fonts) selesai
/// dimuat agar tidak ada frame tertunda setelah test selesai.
Future<void> _pump(WidgetTester tester, Widget widget) async {
  await tester.pumpWidget(widget);
  await tester.runAsync(GoogleFonts.pendingFonts);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('tidak ada badge saat Favorit & Belanja = 0', (tester) async {
    await _pump(tester, _host());

    expect(find.byKey(_countBadge), findsNothing);
    expect(find.byKey(_doneBadge), findsNothing);
    expect(find.text('Favorit'), findsOneWidget);
    expect(find.text('Belanja'), findsOneWidget);
  });

  testWidgets('badge angka muncul saat > 0 (maks. 99+)', (tester) async {
    await _pump(tester, _host(favorites: 3, remaining: 120));

    expect(find.byKey(_countBadge), findsNWidgets(2));
    expect(find.text('3'), findsOneWidget);
    expect(find.text('99+'), findsOneWidget);
    expect(find.byKey(_doneBadge), findsNothing);
    expect(
      find.bySemanticsLabel('Belanja, 120 item belum dibeli'),
      findsOneWidget,
    );
  });

  testWidgets('centang cream saat semua belanjaan sudah dibeli', (
    tester,
  ) async {
    await _pump(tester, _host(remaining: 0, allChecked: true));

    expect(find.byKey(_doneBadge), findsOneWidget);
    expect(find.byKey(_countBadge), findsNothing);
  });

  testWidgets('badge hilang lagi saat angkanya kembali 0', (tester) async {
    await _pump(tester, _host(favorites: 1, remaining: 2));
    expect(find.byKey(_countBadge), findsNWidgets(2));

    await _pump(tester, _host());
    expect(find.byKey(_countBadge), findsNothing);
  });
}
