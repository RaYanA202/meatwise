import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../providers/shell_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Bottom navigation 3 tab dengan titik indikator crimson di tab aktif,
/// plus badge angka reaktif di tab Favorit & Belanja.
class MeatWiseBottomNav extends StatelessWidget {
  const MeatWiseBottomNav({
    super.key,
    required this.current,
    required this.onSelected,
    this.favoritesCount = 0,
    this.shoppingRemainingCount = 0,
    this.shoppingAllChecked = false,
  });

  final ShellTab current;
  final ValueChanged<ShellTab> onSelected;

  /// Jumlah resep favorit (badge tampil bila > 0).
  final int favoritesCount;

  /// Item belanja yang belum dicentang (badge tampil bila > 0).
  final int shoppingRemainingCount;

  /// Semua item belanja sudah dicentang -> tanda centang cream.
  final bool shoppingAllChecked;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.bgNav,
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              Expanded(
                child: _NavItem(
                  icon: LucideIcons.house,
                  label: 'Beranda',
                  active: current == ShellTab.home,
                  onTap: () => onSelected(ShellTab.home),
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: LucideIcons.heart,
                  label: 'Favorit',
                  active: current == ShellTab.favorites,
                  onTap: () => onSelected(ShellTab.favorites),
                  badgeCount: favoritesCount,
                  badgeSemantics: '$favoritesCount resep favorit',
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: LucideIcons.shoppingBag,
                  label: 'Belanja',
                  active: current == ShellTab.shopping,
                  onTap: () => onSelected(ShellTab.shopping),
                  badgeCount: shoppingRemainingCount,
                  badgeSemantics: shoppingAllChecked
                      ? 'semua item sudah dibeli'
                      : '$shoppingRemainingCount item belum dibeli',
                  showDone: shoppingAllChecked && shoppingRemainingCount == 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
    this.badgeCount = 0,
    this.badgeSemantics,
    this.showDone = false,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  final int badgeCount;
  final String? badgeSemantics;
  final bool showDone;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.textPrimary : AppColors.textSecondary;
    final hasBadge = badgeCount > 0 || showDone;
    return Semantics(
      selected: active,
      button: true,
      label: hasBadge && badgeSemantics != null
          ? '$label, $badgeSemantics'
          : label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 44,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: 22, color: color),
                Positioned(
                  top: -6,
                  left: 13,
                  child: _NavBadge(count: badgeCount, showDone: showDone),
                ),
              ],
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 180),
              style: AppTextStyles.caption.copyWith(
                color: color,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
              child: Text(label),
            ),
            const SizedBox(height: 5),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              width: active ? 5 : 0,
              height: 5,
              decoration: const BoxDecoration(
                color: AppColors.accentCrimson,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge angka crimson (`1`…`99+`) atau centang cream bila belanja selesai.
/// Muncul/hilang dengan animasi skala; tidak dirender sama sekali saat 0.
class _NavBadge extends StatelessWidget {
  const _NavBadge({required this.count, required this.showDone});

  final int count;
  final bool showDone;

  static const Key countKey = ValueKey('nav-badge-count');
  static const Key doneKey = ValueKey('nav-badge-done');

  @override
  Widget build(BuildContext context) {
    final visible = count > 0 || showDone;
    final Widget child;
    if (count > 0) {
      child = Container(
        key: countKey,
        constraints: const BoxConstraints(minWidth: 18),
        height: 18,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.accentCrimson,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: AppColors.bgNav, width: 1.5),
        ),
        child: Text(
          count > 99 ? '99+' : '$count',
          maxLines: 1,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textPrimary,
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
            height: 1,
            letterSpacing: 0,
          ),
        ),
      );
    } else if (showDone) {
      child = Container(
        key: doneKey,
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: AppColors.accentCream,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.bgNav, width: 1.5),
        ),
        child: const Icon(
          LucideIcons.check,
          size: 9,
          color: AppColors.textOnCream,
        ),
      );
    } else {
      child = const SizedBox.shrink(key: ValueKey('nav-badge-none'));
    }

    return AnimatedScale(
      scale: visible ? 1 : 0,
      duration: const Duration(milliseconds: 220),
      curve: visible ? Curves.easeOutBack : Curves.easeIn,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: child,
      ),
    );
  }
}
