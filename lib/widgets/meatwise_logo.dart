import 'package:flutter/material.dart';

import '../data/asset_paths.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Wordmark MeatWise. Rasio aset 456 x 104.
class MeatWiseLogo extends StatelessWidget {
  const MeatWiseLogo({super.key, this.height = 32});

  final double height;

  static const double _aspectRatio = 456 / 104;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'MeatWise',
      image: true,
      child: Image.asset(
        AssetPaths.logo,
        height: height,
        width: height * _aspectRatio,
        fit: BoxFit.contain,
        alignment: Alignment.centerLeft,
        errorBuilder: (context, error, stackTrace) => _TextLogo(height: height),
      ),
    );
  }
}

class _TextLogo extends StatelessWidget {
  const _TextLogo({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(text: 'MeatWise'),
          TextSpan(
            text: '.',
            style: TextStyle(color: AppColors.accentCrimson, fontSize: height),
          ),
        ],
      ),
      style: AppTextStyles.displayTitle.copyWith(
        fontSize: height * 0.8,
        color: AppColors.accentCream,
      ),
    );
  }
}
