import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/animal.dart';
import '../providers/shell_provider.dart';
import '../screens/explore_screen.dart';
import '../screens/recipe_detail_screen.dart';

/// Navigasi antar layar di satu tempat.
abstract final class AppNavigator {
  static Future<void> openExplore(
    BuildContext context,
    Animal animal, {
    String? initialCutId,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ExploreScreen(animal: animal, initialCutId: initialCutId),
      ),
    );
  }

  static Future<void> openRecipe(BuildContext context, String recipeId) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RecipeDetailScreen(recipeId: recipeId),
      ),
    );
  }

  /// Tutup semua layar di atas Main Shell lalu pindah ke tab tertentu.
  static void goToTab(BuildContext context, ShellTab tab) =>
      tabJumper(context, tab)();

  /// Versi yang aman dipakai di aksi SnackBar: dependensi diambil sekarang,
  /// sehingga tetap jalan walau layar asal sudah ditutup.
  static VoidCallback tabJumper(BuildContext context, ShellTab tab) {
    final shell = context.read<ShellProvider>();
    final navigator = Navigator.of(context);
    return () {
      shell.goTo(tab);
      navigator.popUntil((route) => route.isFirst);
    };
  }
}
