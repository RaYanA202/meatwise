import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/animal.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'meatwise_asset_image.dart';

/// Kartu hewan di Beranda (Ayam / Sapi / Ikan).
class AnimalCard extends StatelessWidget {
  const AnimalCard({super.key, required this.animal, required this.onTap});

  final Animal animal;
  final VoidCallback onTap;

  static String heroTag(String animalId) => 'anatomy-$animalId';

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Jelajahi ${animal.name}',
      child: Material(
        color: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.borderSubtle),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 152,
            child: Stack(
              children: [
                // Ambient glow di belakang ilustrasi.
                const Positioned(
                  right: -40,
                  top: -20,
                  bottom: -20,
                  width: 220,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 0.55,
                        colors: [Color(0x994A110E), Color(0x004A110E)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: -6,
                  top: 0,
                  bottom: 0,
                  width: 162,
                  child: Hero(
                    tag: heroTag(animal.id),
                    child: MeatWiseAssetImage(
                      animal.imageAsset,
                      fit: BoxFit.contain,
                      fallbackIcon: LucideIcons.beef,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 150, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(animal.name, style: AppTextStyles.sectionHeading),
                      const SizedBox(height: 4),
                      Text(
                        animal.metaLine,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        animal.cutsPreview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            'Jelajahi Bagian',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.accentCream,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            LucideIcons.arrowRight,
                            size: 14,
                            color: AppColors.accentCream,
                          ),
                        ],
                      ),
                    ],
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
