import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Kartu "Tips Chef": latar Charcoal dengan garis kiri cream 4px.
class ChefTipCard extends StatelessWidget {
  const ChefTipCard({super.key, required this.tip});

  final String tip;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: AppColors.surfaceCard),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ColoredBox(
                color: AppColors.accentCream,
                child: SizedBox(width: 4),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceElevated,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.chefHat,
                              size: 16,
                              color: AppColors.accentCream,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Tips Chef',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.accentCream,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        tip,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary.withValues(alpha: 0.88),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
