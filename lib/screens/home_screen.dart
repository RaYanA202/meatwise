import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../data/seed_catalog.dart';
import '../models/meat_cut.dart';
import '../providers/catalog_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_navigator.dart';
import '../widgets/animal_card.dart';
import '../widgets/common.dart';
import '../widgets/meatwise_logo.dart';
import '../widgets/meatwise_search_bar.dart';
import '../widgets/recipe_list_tile.dart';

/// 02 · Beranda
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch(CatalogProvider catalog) {
    _searchController.clear();
    catalog.clearSearch();
  }

  Future<void> _openCut(MeatCut cut) async {
    final catalog = context.read<CatalogProvider>();
    final animal = await catalog.fetchAnimal(cut.animalId);
    if (!mounted || animal == null) return;
    FocusManager.instance.primaryFocus?.unfocus();
    await AppNavigator.openExplore(context, animal, initialCutId: cut.id);
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogProvider>();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverList.list(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: MeatWiseLogo(height: 34),
                ),
                const SizedBox(height: 22),
                Text(
                  'Mau masak apa hari ini?',
                  style: AppTextStyles.displayTitle,
                ),
                const SizedBox(height: 6),
                Text(
                  'Pilih hewan dan bagian dagingnya, MeatWise carikan '
                  'resep yang pas.',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 18),
                MeatWiseSearchBar(
                  controller: _searchController,
                  onChanged: catalog.setQuery,
                  onClear: () => _clearSearch(catalog),
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AnimalCategory.filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = AnimalCategory.filters[index];
                  return MeatWiseChip(
                    label: filter,
                    selected: catalog.category == filter,
                    onTap: () => catalog.setCategory(filter),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 26)),
          if (catalog.hasQuery)
            ..._buildSearchResults(catalog)
          else
            ..._buildAnimalSection(catalog),
          const SliverToBoxAdapter(child: SizedBox(height: 28)),
        ],
      ),
    );
  }

  List<Widget> _buildAnimalSection(CatalogProvider catalog) {
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Pilih Hewan',
            pill: '${catalog.animals.length} Kategori',
          ),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 14)),
      if (catalog.isLoadingAnimals)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          ),
        )
      else
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: catalog.animals.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final animal = catalog.animals[index];
              return AnimalCard(
                animal: animal,
                onTap: () => AppNavigator.openExplore(context, animal),
              );
            },
          ),
        ),
    ];
  }

  List<Widget> _buildSearchResults(CatalogProvider catalog) {
    final recipes = catalog.recipeResults;
    final cuts = catalog.cutResults;
    final isEmpty = recipes.isEmpty && cuts.isEmpty;

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(
          // Selama debounce/query berjalan tampilkan "Mencari..." agar tidak
          // berkedip "0 Resep" sebelum hasil SQLite datang.
          child: SectionHeader(
            title: 'Hasil Pencarian',
            pill: catalog.isSearching
                ? 'Mencari...'
                : '${recipes.length} Resep',
          ),
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 14)),
      if (isEmpty && !catalog.isSearching)
        SliverToBoxAdapter(child: _EmptySearch(query: catalog.query.trim())),
      if (cuts.isNotEmpty)
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('POTONGAN', style: AppTextStyles.caption),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final cut in cuts)
                      _CutResultChip(cut: cut, onTap: () => _openCut(cut)),
                  ],
                ),
              ],
            ),
          ),
        ),
      if (recipes.isNotEmpty) ...[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          sliver: SliverToBoxAdapter(
            child: Text('RESEP', style: AppTextStyles.caption),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: recipes.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return RecipeListTile(
                recipe: recipe,
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  AppNavigator.openRecipe(context, recipe.id);
                },
              );
            },
          ),
        ),
      ],
    ];
  }
}

class _CutResultChip extends StatelessWidget {
  const _CutResultChip({required this.cut, required this.onTap});

  final MeatCut cut;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceCard,
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.borderSubtle),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.accentCrimson,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(cut.name, style: AppTextStyles.label),
              Text(
                ' · ${cut.animalName ?? ''}',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  const _EmptySearch({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 28, 32, 12),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceCard,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: const Icon(
              LucideIcons.searchX,
              size: 28,
              color: AppColors.accentCream,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Tidak ada hasil untuk "$query"',
            textAlign: TextAlign.center,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 6),
          Text(
            'Cari berdasarkan resep, potongan, atau bahan, misalnya "iga", '
            '"fillet", "santan", atau "jahe". Kamu juga bisa mengubah filter '
            'kategori.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
