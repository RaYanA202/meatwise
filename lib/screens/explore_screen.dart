import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/animal.dart';
import '../models/meat_cut.dart';
import '../models/recipe.dart';
import '../providers/catalog_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_navigator.dart';
import '../widgets/anatomy_explorer.dart';
import '../widgets/common.dart';
import '../widgets/recipe_list_tile.dart';

/// 03 · Eksplorasi Hewan (satu layar dinamis untuk Ayam, Sapi, Ikan).
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.animal, this.initialCutId});

  final Animal animal;
  final String? initialCutId;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List<MeatCut> _cuts = const [];
  List<Recipe> _recipes = const [];

  /// Potongan yang dipilih (hotspot & chip langsung berpindah).
  String? _activeCutId;

  /// Potongan yang isinya sedang tampil di bottom sheet. Diperbarui setelah
  /// query resep selesai supaya sheet tidak berkedip.
  String? _sheetCutId;
  final Map<String, GlobalKey> _chipKeys = {};

  MeatCut? get _sheetCut {
    for (final cut in _cuts) {
      if (cut.id == _sheetCutId) return cut;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _loadCuts();
  }

  Future<void> _loadCuts() async {
    final cuts = await context.read<CatalogProvider>().fetchCuts(
      widget.animal.id,
    );
    if (!mounted || cuts.isEmpty) return;
    final initial = cuts.any((c) => c.id == widget.initialCutId)
        ? widget.initialCutId!
        : cuts.first.id;
    setState(() {
      _cuts = cuts;
      for (final cut in cuts) {
        _chipKeys[cut.id] = GlobalKey();
      }
    });
    await _selectCut(initial);
  }

  /// Sumber tunggal pemilihan potongan: dipanggil dari hotspot maupun chip.
  Future<void> _selectCut(String cutId) async {
    setState(() => _activeCutId = cutId);
    _scrollChipIntoView(cutId);
    final recipes = await context.read<CatalogProvider>().fetchRecipesByCut(
      cutId,
    );
    if (!mounted || _activeCutId != cutId) return;
    setState(() {
      _sheetCutId = cutId;
      _recipes = recipes;
    });
  }

  void _scrollChipIntoView(String cutId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chipContext = _chipKeys[cutId]?.currentContext;
      if (chipContext == null || !chipContext.mounted) return;
      Scrollable.ensureVisible(
        chipContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgCanvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final sheetHeight = (height * 0.40).clamp(250.0, 380.0);
          final sheetFraction = sheetHeight / height;

          return Stack(
            children: [
              Column(
                children: [
                  SafeArea(bottom: false, child: _buildTopBar(context)),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: AnatomyExplorer(
                        animal: widget.animal,
                        cuts: _cuts,
                        activeCutId: _activeCutId,
                        onCutSelected: (cut) => _selectCut(cut.id),
                      ),
                    ),
                  ),
                  _buildCutChips(),
                  SizedBox(height: sheetHeight + 14),
                ],
              ),
              DraggableScrollableSheet(
                initialChildSize: sheetFraction,
                minChildSize: sheetFraction,
                maxChildSize: 0.88,
                snap: true,
                builder: (context, scrollController) =>
                    _buildSheet(scrollController),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Row(
        children: [
          CircleIconButton(
            tooltip: 'Kembali',
            icon: const Icon(LucideIcons.arrowLeft),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.animal.name, style: AppTextStyles.sectionHeading),
                Text(
                  'Ketuk titik untuk memilih bagian',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          CountPill('${widget.animal.cutCount} Bagian'),
        ],
      ),
    );
  }

  Widget _buildCutChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _cuts.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cut = _cuts[index];
          return KeyedSubtree(
            key: _chipKeys[cut.id],
            child: MeatWiseChip(
              label: cut.name,
              selected: cut.id == _activeCutId,
              onTap: () => _selectCut(cut.id),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSheet(ScrollController scrollController) {
    final cut = _sheetCut;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        border: const Border(top: BorderSide(color: AppColors.borderSubtle)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 30,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 16),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            if (cut != null)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                sliver: SliverToBoxAdapter(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    layoutBuilder: (current, previous) => Stack(
                      alignment: Alignment.topCenter,
                      children: [...previous, ?current],
                    ),
                    child: _CutDetail(
                      key: ValueKey(cut.id),
                      cut: cut,
                      recipes: _recipes,
                      onRecipeTap: (recipe) =>
                          AppNavigator.openRecipe(context, recipe.id),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CutDetail extends StatelessWidget {
  const _CutDetail({
    super.key,
    required this.cut,
    required this.recipes,
    required this.onRecipeTap,
  });

  final MeatCut cut;
  final List<Recipe> recipes;
  final ValueChanged<Recipe> onRecipeTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(cut.name, style: AppTextStyles.sectionHeading),
            ),
            const SizedBox(width: 10),
            CreamBadge(cut.badge),
          ],
        ),
        const SizedBox(height: 8),
        Text(cut.description, style: AppTextStyles.bodySmall),
        const SizedBox(height: 20),
        SectionHeader(title: 'Ide Resep', pill: '${recipes.length} Resep'),
        const SizedBox(height: 12),
        for (final recipe in recipes) ...[
          RecipeListTile(
            recipe: recipe,
            showCutAndAnimal: false,
            background: AppColors.surfaceElevated,
            onTap: () => onRecipeTap(recipe),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
