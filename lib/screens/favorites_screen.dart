import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/favorite_recipe.dart';
import '../providers/favorites_provider.dart';
import '../providers/shell_provider.dart';
import '../theme/app_colors.dart';
import '../utils/app_navigator.dart';
import '../utils/app_snackbar.dart';
import '../widgets/common.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_list_tile.dart';

/// 05 · Favorit (kosong saat aplikasi pertama kali dibuka).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _remove(BuildContext context, FavoriteRecipe favorite) async {
    final favorites = context.read<FavoritesProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final removed = await favorites.remove(favorite.recipe.id);
    if (removed == null) return;
    AppSnackBar.show(
      messenger,
      message: '"${removed.recipe.title}" dihapus dari Favorit.',
      actionLabel: 'Urungkan',
      onAction: () => favorites.restore(removed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final items = favorites.favorites;

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: ScreenHeader(
              title: 'Favorit',
              pill: CountPill('${favorites.count} Resep'),
            ),
          ),
          Expanded(
            child: favorites.isLoading
                ? const Center(child: CircularProgressIndicator())
                : items.isEmpty
                ? EmptyState(
                    icon: LucideIcons.heart,
                    title: 'Belum Ada Resep Favorit',
                    message:
                        'Tekan ikon hati di halaman Detail Resep untuk '
                        'menyimpan resep yang ingin kamu masak nanti.',
                    actionLabel: 'Jelajahi Resep',
                    onAction: () =>
                        context.read<ShellProvider>().goTo(ShellTab.home),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final favorite = items[index];
                      return RecipeListTile(
                        key: ValueKey(favorite.recipe.id),
                        recipe: favorite.recipe,
                        thumbnailSize: 76,
                        onTap: () => AppNavigator.openRecipe(
                          context,
                          favorite.recipe.id,
                        ),
                        trailing: IconButton(
                          tooltip: 'Hapus dari Favorit',
                          onPressed: () => _remove(context, favorite),
                          icon: const Icon(
                            Icons.favorite_rounded,
                            color: AppColors.accentCrimson,
                            size: 22,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
