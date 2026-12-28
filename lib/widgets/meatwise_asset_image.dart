import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// `Image.asset` dengan fallback visual Dark Editorial.
///
/// Bila file aset belum ada / gagal di-decode, widget ini menampilkan panel
/// gelap dengan glow crimson + ikon, sehingga aplikasi tidak pernah crash
/// atau menampilkan kotak error merah.
class MeatWiseAssetImage extends StatelessWidget {
  const MeatWiseAssetImage(
    this.assetPath, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
    this.fallbackIcon = LucideIcons.utensilsCrossed,
    this.fallbackLabel,
    this.alignment = Alignment.center,
  });

  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final IconData fallbackIcon;
  final String? fallbackLabel;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    Widget image = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      // Decode sesuai ukuran tampil agar hemat memori pada list panjang.
      cacheWidth: width == null ? null : (width! * dpr).round(),
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) return child;
        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          child: child,
        );
      },
      errorBuilder: (context, error, stackTrace) => _AssetFallback(
        width: width,
        height: height,
        icon: fallbackIcon,
        label: fallbackLabel,
      ),
    );

    if (borderRadius != null) {
      image = ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }
}

class _AssetFallback extends StatelessWidget {
  const _AssetFallback({
    required this.width,
    required this.height,
    required this.icon,
    required this.label,
  });

  final double? width;
  final double? height;
  final IconData icon;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortest = constraints.biggest.shortestSide.isFinite
              ? constraints.biggest.shortestSide
              : 96.0;
          final showLabel = label != null && shortest >= 96;
          return DecoratedBox(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.2),
                radius: 0.9,
                colors: [AppColors.accentCrimsonDeep, AppColors.surfaceCard],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: (shortest * 0.32).clamp(16.0, 44.0),
                    color: AppColors.accentCream.withValues(alpha: 0.7),
                  ),
                  if (showLabel) ...[
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        label!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
