import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/recipe.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'meatwise_asset_image.dart';

/// Kartu resep horizontal (hasil pencarian, Ide Resep, Favorit).
class RecipeListTile extends StatelessWidget {
  const RecipeListTile({
    super.key,
    required this.recipe,
    required this.onTap,
    this.trailing,
    this.showCutAndAnimal = true,
    this.thumbnailSize = 68,
    this.background = AppColors.surfaceCard,
  });

  final Recipe recipe;
  final VoidCallback onTap;
  final Widget? trailing;
  final bool showCutAndAnimal;
  final double thumbnailSize;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (showCutAndAnimal) ...[?recipe.cutName, ?recipe.animalName],
      recipe.durationLabel,
      recipe.servingsLabel,
    ].join(' · ');

    return Material(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              MeatWiseAssetImage(
                recipe.imageAsset,
                width: thumbnailSize,
                height: thumbnailSize,
                borderRadius: BorderRadius.circular(12),
                fallbackLabel: recipe.title,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.cardTitle,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      meta,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing ??
                  const Padding(
                    padding: EdgeInsets.only(right: 4),
                    child: Icon(
                      LucideIcons.chevronRight,
                      size: 18,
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
