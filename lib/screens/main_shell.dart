import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../providers/shell_provider.dart';
import '../providers/shopping_provider.dart';
import '../utils/app_snackbar.dart';
import '../widgets/meatwise_bottom_nav.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'shopping_list_screen.dart';

/// Main Shell: 3 tab (Beranda, Favorit, Belanja) + bottom navigation.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late final ShellProvider _shell;

  @override
  void initState() {
    super.initState();
    _shell = context.read<ShellProvider>()..addListener(_onTabChanged);
  }

  /// ShellProvider hanya memberi notifikasi saat tab benar-benar berganti.
  /// Semua jalur pindah tab (bottom nav, "Jelajahi Resep", tombol back,
  /// aksi "Lihat Favorit/Belanja") lewat sini, jadi SnackBar milik tab lama
  /// tidak ikut terbawa ke tab baru.
  void _onTabChanged() {
    if (mounted) AppSnackBar.dismiss(ScaffoldMessenger.of(context));
  }

  @override
  void dispose() {
    _shell.removeListener(_onTabChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shell = context.watch<ShellProvider>();
    // select -> shell hanya rebuild saat angka badge benar-benar berubah.
    final favoritesCount = context.select<FavoritesProvider, int>(
      (favorites) => favorites.count,
    );
    final (shoppingTotal, shoppingRemaining) = context
        .select<ShoppingProvider, (int, int)>(
          (shopping) => (shopping.totalCount, shopping.uncheckedCount),
        );

    return PopScope(
      // Tombol back Android di tab lain kembali ke Beranda dulu.
      canPop: shell.tab == ShellTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) shell.goTo(ShellTab.home);
      },
      child: Scaffold(
        body: IndexedStack(
          index: shell.tab.index,
          children: const [
            HomeScreen(),
            FavoritesScreen(),
            ShoppingListScreen(),
          ],
        ),
        bottomNavigationBar: MeatWiseBottomNav(
          current: shell.tab,
          favoritesCount: favoritesCount,
          shoppingRemainingCount: shoppingRemaining,
          shoppingAllChecked: shoppingTotal > 0 && shoppingRemaining == 0,
          onSelected: (tab) {
            FocusManager.instance.primaryFocus?.unfocus();
            shell.goTo(tab);
          },
        ),
      ),
    );
  }
}
