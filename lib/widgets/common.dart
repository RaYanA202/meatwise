import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

enum PillTone { subtle, cream }

/// Pill kecil untuk penghitung: `4 Kategori`, `0 Resep`, `3/9 Dibeli`.
class CountPill extends StatelessWidget {
  const CountPill(this.label, {super.key, this.tone = PillTone.subtle});

  final String label;
  final PillTone tone;

  @override
  Widget build(BuildContext context) {
    final isCream = tone == PillTone.cream;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isCream ? AppColors.accentCream : AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isCream ? AppColors.accentCream : AppColors.borderSubtle,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(
          color: isCream ? AppColors.textOnCream : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Badge cream (karakteristik potongan, nama potongan / hewan).
class CreamBadge extends StatelessWidget {
  const CreamBadge(this.label, {super.key, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.accentCream,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: AppColors.textOnCream),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTextStyles.label.copyWith(color: AppColors.textOnCream),
          ),
        ],
      ),
    );
  }
}

/// Tombol ikon bundar (Back, Favorit) dengan latar Charcoal.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.size = 42,
    this.iconColor = AppColors.textPrimary,
    this.translucent = false,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;
  final Color iconColor;

  /// Latar semi transparan untuk tombol di atas foto.
  final bool translucent;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: translucent
            ? AppColors.surfaceCard.withValues(alpha: 0.82)
            : AppColors.surfaceCard,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.borderSubtle),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: size,
            child: IconTheme.merge(
              data: IconThemeData(color: iconColor, size: 20),
              child: Center(child: icon),
            ),
          ),
        ),
      ),
    );
  }
}

enum ButtonTone { cream, crimson }

/// Tombol aksi utama selebar layar.
class MeatWiseButton extends StatelessWidget {
  const MeatWiseButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = ButtonTone.cream,
    this.icon,
    this.radius = 14,
    this.height = 52,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ButtonTone tone;
  final IconData? icon;
  final double radius;
  final double height;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final isCream = tone == ButtonTone.cream;
    final background = isCream
        ? AppColors.accentCream
        : AppColors.accentCrimson;
    final foreground = isCream ? AppColors.textOnCream : AppColors.textPrimary;

    final button = FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: background.withValues(alpha: 0.4),
        minimumSize: Size(0, height),
        padding: const EdgeInsets.symmetric(horizontal: 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        textStyle: AppTextStyles.cardTitle,
        elevation: 0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.cardTitle.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Judul section + pill hitungan, contoh: `Pilih Hewan  [4 Kategori]`.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.pill});

  final String title;
  final String? pill;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Text(
            title,
            style: AppTextStyles.sectionHeading,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (pill != null) ...[const SizedBox(width: 10), CountPill(pill!)],
      ],
    );
  }
}

/// Header halaman tab (Favorit / Daftar Belanja).
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.pill,
    this.trailing,
  });

  final String title;
  final Widget? pill;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: Text(
            title,
            style: AppTextStyles.displayTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (pill != null) ...[const SizedBox(width: 10), pill!],
        const Spacer(),
        ?trailing,
      ],
    );
  }
}

/// Pilihan chip gaya MeatWise (aktif cream, non-aktif charcoal).
class MeatWiseChip extends StatelessWidget {
  const MeatWiseChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              color: selected ? AppColors.accentCream : AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected
                    ? AppColors.accentCream
                    : AppColors.borderSubtle,
              ),
            ),
            child: Text(
              label,
              style: AppTextStyles.label.copyWith(
                color: selected ? AppColors.textOnCream : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
