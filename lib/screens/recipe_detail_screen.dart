import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/catalog_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/shell_provider.dart';
import '../providers/shopping_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/app_navigator.dart';
import '../utils/app_snackbar.dart';
import '../utils/ingredient_scaler.dart';
import '../widgets/chef_tip_card.dart';
import '../widgets/common.dart';
import '../widgets/meatwise_asset_image.dart';

/// 04 · Detail Resep
class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this)
    ..addListener(_onTabChanged);
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0);
  final Set<int> _doneSteps = {};
  late final Future<Recipe?> _recipeFuture;
  bool _addingToCart = false;

  /// Tab konten yang tampil. Diperbarui begitu tab ditekan/di-swipe
  /// (tanpa menunggu animasi garis indikator selesai).
  int _activeTab = 0;

  /// Porsi pilihan user di Kalkulator Porsi (`null` = porsi asli resep).
  int? _servings;

  static const double _heroHeight = 340;
  static const int minServings = 1;
  static const int maxServings = 12;

  @override
  void initState() {
    super.initState();
    _recipeFuture = context.read<CatalogProvider>().fetchRecipe(
      widget.recipeId,
    );
  }

  void _onTabChanged() {
    if (_tabs.index != _activeTab) setState(() => _activeTab = _tabs.index);
  }

  int _servingsFor(Recipe recipe) => _servings ?? recipe.servings;

  void _setServings(Recipe recipe, int value) {
    final next = value.clamp(minServings, maxServings);
    if (next == _servingsFor(recipe)) return;
    HapticFeedback.selectionClick();
    setState(() => _servings = next == recipe.servings ? null : next);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  Future<void> _toggleFavorite(Recipe recipe) async {
    final messenger = ScaffoldMessenger.of(context);
    final nowFavorite = await context.read<FavoritesProvider>().toggle(
      recipe.id,
    );
    if (!mounted) return;
    AppSnackBar.show(
      messenger,
      message: nowFavorite
          ? '"${recipe.title}" disimpan ke Favorit.'
          : '"${recipe.title}" dihapus dari Favorit.',
      actionLabel: nowFavorite ? 'Lihat Favorit' : null,
      onAction: nowFavorite
          ? AppNavigator.tabJumper(context, ShellTab.favorites)
          : null,
    );
  }

  Future<void> _onShoppingPressed(Recipe recipe, _CartState state) async {
    if (state == _CartState.upToDate) {
      AppNavigator.goToTab(context, ShellTab.shopping);
      return;
    }
    if (_addingToCart) return;
    setState(() => _addingToCart = true);
    final messenger = ScaffoldMessenger.of(context);
    final servings = _servingsFor(recipe);
    final label = Recipe.servingsLabelFor(servings);
    final written = await context.read<ShoppingProvider>().addFromRecipe(
      recipe,
      servings: servings,
      replaceExisting: state == _CartState.needsUpdate,
    );
    if (!mounted) return;
    setState(() => _addingToCart = false);
    AppSnackBar.show(
      messenger,
      message: state == _CartState.needsUpdate
          ? 'Takaran "${recipe.title}" diperbarui ke $label.'
          : written > 0
          ? '$written bahan "${recipe.title}" ($label) masuk ke Daftar Belanja.'
          : 'Semua bahan resep ini sudah ada di Daftar Belanja.',
      actionLabel: 'Lihat Belanja',
      onAction: AppNavigator.tabJumper(context, ShellTab.shopping),
    );
  }

  @override
  Widget build(BuildContext context) => _dismissSnackBarOnPop(_buildFuture());

  Widget _buildFuture() {
    return FutureBuilder<Recipe?>(
      future: _recipeFuture,
      builder: (context, snapshot) {
        final recipe = snapshot.data;
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(backgroundColor: AppColors.bgPrimary),
            body: Center(
              child: Text(
                'Resep tidak ditemukan.',
                style: AppTextStyles.bodySmall,
              ),
            ),
          );
        }
        return _buildContent(recipe);
      },
    );
  }

  /// Back (tombol, gesture, atau tombol sistem) -> SnackBar milik layar ini
  /// tidak ikut tertinggal di layar sebelumnya.
  Widget _dismissSnackBarOnPop(Widget child) {
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) AppSnackBar.dismiss(ScaffoldMessenger.of(context));
      },
      child: child,
    );
  }

  Widget _buildContent(Recipe recipe) {
    final topInset = MediaQuery.paddingOf(context).top;
    final isIngredientsTab = _activeTab == 0;
    final servings = _servingsFor(recipe);
    final ingredients = scaleIngredients(
      recipe.ingredients,
      baseServings: recipe.servings,
      targetServings: servings,
    );

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      bottomNavigationBar: _StickyShoppingBar(
        recipeId: recipe.id,
        servings: servings,
        isDefaultServings: servings == recipe.servings,
        busy: _addingToCart,
        onPressed: (state) => _onShoppingPressed(recipe, state),
      ),
      body: Stack(
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.depth == 0) {
                _scrollOffset.value = notification.metrics.pixels;
              }
              return false;
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _Hero(recipe: recipe)),
                SliverToBoxAdapter(
                  child: _Header(recipe: recipe, servings: servings),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TabBar(
                      controller: _tabs,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorWeight: 2.5,
                      tabs: [
                        Tab(text: 'Bahan (${recipe.ingredients.length})'),
                        Tab(text: 'Langkah (${recipe.steps.length})'),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  sliver: SliverToBoxAdapter(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: isIngredientsTab
                          ? Column(
                              key: const ValueKey('ingredients'),
                              children: [
                                _ServingsStepper(
                                  servings: servings,
                                  baseServings: recipe.servings,
                                  min: minServings,
                                  max: maxServings,
                                  onChanged: (value) =>
                                      _setServings(recipe, value),
                                ),
                                const SizedBox(height: 8),
                                _IngredientList(ingredients: ingredients),
                              ],
                            )
                          : _StepList(
                              key: const ValueKey('steps'),
                              baseServingsNote: servings == recipe.servings
                                  ? null
                                  : 'Takaran di langkah mengikuti resep asli '
                                        '(${recipe.servingsLabel}).',
                              steps: recipe.steps,
                              done: _doneSteps,
                              onToggle: (index) => setState(() {
                                if (!_doneSteps.remove(index)) {
                                  _doneSteps.add(index);
                                }
                              }),
                            ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                  sliver: SliverToBoxAdapter(
                    child: ChefTipCard(tip: recipe.chefTip),
                  ),
                ),
              ],
            ),
          ),
          // Top bar melayang: latar muncul perlahan saat hero tergulung.
          ValueListenableBuilder<double>(
            valueListenable: _scrollOffset,
            builder: (context, offset, child) {
              final t = ((offset - (_heroHeight - 160)) / 80).clamp(0.0, 1.0);
              return Container(
                padding: EdgeInsets.fromLTRB(16, topInset + 8, 16, 10),
                decoration: BoxDecoration(
                  color: AppColors.bgPrimary.withValues(alpha: 0.94 * t),
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.borderSubtle.withValues(alpha: t),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    CircleIconButton(
                      tooltip: 'Kembali',
                      translucent: true,
                      icon: const Icon(LucideIcons.arrowLeft),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Opacity(
                        opacity: t,
                        child: Text(
                          recipe.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.cardTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    child!,
                  ],
                ),
              );
            },
            child: _FavoriteButton(
              recipeId: recipe.id,
              onPressed: () => _toggleFavorite(recipe),
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.recipeId, required this.onPressed});

  final String recipeId;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoritesProvider, bool>(
      (favorites) => favorites.isFavorite(recipeId),
    );
    return CircleIconButton(
      tooltip: isFavorite ? 'Hapus dari Favorit' : 'Simpan ke Favorit',
      translucent: true,
      onPressed: onPressed,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: child,
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : LucideIcons.heart,
          key: ValueKey(isFavorite),
          color: isFavorite ? AppColors.accentCrimson : AppColors.textPrimary,
          size: isFavorite ? 22 : 20,
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _RecipeDetailScreenState._heroHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          MeatWiseAssetImage(recipe.imageAsset, fallbackLabel: recipe.title),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x990A0A0C),
                  Color(0x000A0A0C),
                  Color(0x660A0A0C),
                  AppColors.bgPrimary,
                ],
                stops: [0, 0.3, 0.68, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.recipe, required this.servings});

  final Recipe recipe;
  final int servings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (recipe.cutName != null) CreamBadge(recipe.cutName!),
              if (recipe.animalName != null) CreamBadge(recipe.animalName!),
            ],
          ),
          const SizedBox(height: 12),
          Text(recipe.title, style: AppTextStyles.recipeTitle),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _MetricPill(
                  icon: LucideIcons.clock,
                  value: recipe.durationLabel,
                  label: 'Durasi',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricPill(
                  icon: LucideIcons.chefHat,
                  value: recipe.difficulty,
                  label: 'Kesulitan',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricPill(
                  icon: LucideIcons.users,
                  value: Recipe.servingsLabelFor(servings),
                  label: servings == recipe.servings ? 'Porsi' : 'Porsi diatur',
                  highlighted: servings != recipe.servings,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.icon,
    required this.value,
    required this.label,
    this.highlighted = false,
  });

  final IconData icon;
  final String value;
  final String label;

  /// Border cream saat nilai berbeda dari bawaan (mis. porsi diubah).
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlighted ? AppColors.accentCream : AppColors.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.accentCream),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 160),
            child: Text(
              value,
              key: ValueKey(value),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.label,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

class _IngredientList extends StatelessWidget {
  const _IngredientList({required this.ingredients});

  final List<String> ingredients;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < ingredients.length; i++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8, right: 14),
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.accentCream,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    layoutBuilder: (current, previous) => Stack(
                      alignment: Alignment.centerLeft,
                      children: [...previous, ?current],
                    ),
                    child: Text(
                      ingredients[i],
                      key: ValueKey(ingredients[i]),
                      style: AppTextStyles.body,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (i < ingredients.length - 1) const Divider(),
        ],
      ],
    );
  }
}

class _StepList extends StatelessWidget {
  const _StepList({
    super.key,
    required this.steps,
    required this.done,
    required this.onToggle,
    this.baseServingsNote,
  });

  final List<String> steps;
  final Set<int> done;
  final ValueChanged<int> onToggle;

  /// Pengingat bila porsi diubah: takaran di teks langkah tidak diskalakan.
  final String? baseServingsNote;

  @override
  Widget build(BuildContext context) {
    final progress = steps.isEmpty ? 0.0 : done.length / steps.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${done.length} dari ${steps.length} langkah selesai',
              style: AppTextStyles.caption,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: progress),
                  duration: const Duration(milliseconds: 250),
                  builder: (context, value, _) =>
                      LinearProgressIndicator(value: value, minHeight: 4),
                ),
              ),
            ),
          ],
        ),
        if (baseServingsNote != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                LucideIcons.info,
                size: 14,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(baseServingsNote!, style: AppTextStyles.caption),
              ),
            ],
          ),
        ],
        const SizedBox(height: 14),
        for (var i = 0; i < steps.length; i++)
          _StepTile(
            number: i + 1,
            text: steps[i],
            done: done.contains(i),
            isLast: i == steps.length - 1,
            onTap: () => onToggle(i),
          ),
      ],
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.number,
    required this.text,
    required this.done,
    required this.isLast,
    required this.onTap,
  });

  final int number;
  final String text;
  final bool done;
  final bool isLast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      checked: done,
      label: 'Langkah $number',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done
                            ? AppColors.accentCrimson
                            : AppColors.surfaceCard,
                        border: Border.all(
                          color: done
                              ? AppColors.accentCrimson
                              : AppColors.borderSubtle,
                        ),
                      ),
                      child: done
                          ? const Icon(
                              LucideIcons.check,
                              size: 16,
                              color: AppColors.textPrimary,
                            )
                          : Text('$number', style: AppTextStyles.label),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 1,
                          margin: const EdgeInsets.only(top: 6),
                          color: AppColors.borderSubtle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 10),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: AppTextStyles.body.copyWith(
                        color: done
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                      ),
                      child: Text(text),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Status bahan resep ini di Daftar Belanja.
enum _CartState {
  /// Belum ada -> "+ Masukkan ke Daftar Belanja".
  notAdded,

  /// Sudah ada dengan porsi yang sama -> "Sudah di Daftar Belanja · Lihat".
  upToDate,

  /// Sudah ada tapi porsi berbeda -> "Perbarui Daftar Belanja (X Porsi)".
  needsUpdate,
}

class _StickyShoppingBar extends StatelessWidget {
  const _StickyShoppingBar({
    required this.recipeId,
    required this.servings,
    required this.isDefaultServings,
    required this.busy,
    required this.onPressed,
  });

  final String recipeId;
  final int servings;
  final bool isDefaultServings;
  final bool busy;
  final ValueChanged<_CartState> onPressed;

  @override
  Widget build(BuildContext context) {
    final (inList, savedLabel) = context
        .select<ShoppingProvider, (bool, String?)>(
          (shopping) => (
            shopping.hasRecipe(recipeId),
            shopping.recipeServingsLabel(recipeId),
          ),
        );
    final label = Recipe.servingsLabelFor(servings);
    final state = !inList
        ? _CartState.notAdded
        : (savedLabel == null || savedLabel == label)
        ? _CartState.upToDate
        : _CartState.needsUpdate;

    final hint = switch (state) {
      _CartState.notAdded when isDefaultServings =>
        'Belum punya bahannya? Simpan dulu ke daftar belanja.',
      _CartState.notAdded =>
        'Belum punya bahannya? Simpan takaran $label ke daftar belanja.',
      _CartState.upToDate => 'Bahan resep ini sudah tersimpan ($label).',
      _CartState.needsUpdate =>
        'Daftar belanja masih menyimpan takaran ${savedLabel ?? '-'}.',
    };

    final button = switch (state) {
      _CartState.notAdded => MeatWiseButton(
        key: const ValueKey(_CartState.notAdded),
        tone: ButtonTone.crimson,
        icon: LucideIcons.plus,
        label: 'Masukkan ke Daftar Belanja',
        onPressed: busy ? null : () => onPressed(state),
      ),
      _CartState.upToDate => MeatWiseButton(
        key: const ValueKey(_CartState.upToDate),
        tone: ButtonTone.cream,
        icon: LucideIcons.circleCheck,
        label: 'Sudah di Daftar Belanja · Lihat',
        onPressed: () => onPressed(state),
      ),
      _CartState.needsUpdate => MeatWiseButton(
        key: const ValueKey(_CartState.needsUpdate),
        tone: ButtonTone.crimson,
        icon: LucideIcons.refreshCw,
        label: 'Perbarui Daftar Belanja ($label)',
        onPressed: busy ? null : () => onPressed(state),
      ),
    };

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.bgNav,
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                hint,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 10),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: button,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kalkulator Porsi: `−  [X Porsi]  +` dengan tombol Reset.
class _ServingsStepper extends StatelessWidget {
  const _ServingsStepper({
    required this.servings,
    required this.baseServings,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final int servings;
  final int baseServings;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final changed = servings != baseServings;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: changed ? AppColors.accentCream : AppColors.borderSubtle,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kalkulator Porsi', style: AppTextStyles.label),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        changed
                            ? 'Resep asli $baseServings porsi'
                            : 'Takaran ikut menyesuaikan',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption,
                      ),
                    ),
                    if (changed)
                      InkWell(
                        onTap: () => onChanged(baseServings),
                        borderRadius: BorderRadius.circular(6),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                LucideIcons.rotateCcw,
                                size: 11,
                                color: AppColors.accentCream,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                'Reset',
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.accentCream,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          _StepperButton(
            icon: LucideIcons.minus,
            tooltip: 'Kurangi porsi',
            onPressed: servings > min ? () => onChanged(servings - 1) : null,
          ),
          SizedBox(
            width: 78,
            child: Semantics(
              liveRegion: true,
              label: '$servings porsi',
              excludeSemantics: true,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 160),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween(begin: 0.85, end: 1.0).animate(animation),
                    child: child,
                  ),
                ),
                child: Text(
                  '$servings Porsi',
                  key: ValueKey(servings),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cardTitle,
                ),
              ),
            ),
          ),
          _StepperButton(
            icon: LucideIcons.plus,
            tooltip: 'Tambah porsi',
            onPressed: servings < max ? () => onChanged(servings + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return CircleIconButton(
      tooltip: tooltip,
      size: 36,
      onPressed: onPressed,
      iconColor: enabled ? AppColors.textPrimary : AppColors.borderSubtle,
      icon: Icon(icon, size: 16),
    );
  }
}
