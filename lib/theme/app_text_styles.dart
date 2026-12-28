import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Skala tipografi Plus Jakarta Sans (sesuai spesifikasi Figma).
abstract final class AppTextStyles {
  static TextStyle _jakarta({
    required double size,
    required FontWeight weight,
    required double height,
    double letterSpacing = 0,
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  /// 24 / Bold / 1.25 / -0.4
  static final TextStyle displayTitle = _jakarta(
    size: 24,
    weight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.4,
  );

  /// 21 / Bold — judul di halaman Detail Resep.
  static final TextStyle recipeTitle = _jakarta(
    size: 21,
    weight: FontWeight.w700,
    height: 1.28,
    letterSpacing: -0.3,
  );

  /// 18 / Bold / 1.33 / -0.2
  static final TextStyle sectionHeading = _jakarta(
    size: 18,
    weight: FontWeight.w700,
    height: 1.33,
    letterSpacing: -0.2,
  );

  /// 15 / SemiBold / 1.33 / -0.1
  static final TextStyle cardTitle = _jakarta(
    size: 15,
    weight: FontWeight.w600,
    height: 1.33,
    letterSpacing: -0.1,
  );

  /// 14 / Regular / 1.5
  static final TextStyle body = _jakarta(
    size: 14,
    weight: FontWeight.w400,
    height: 1.5,
  );

  /// 13 / Regular / 1.46
  static final TextStyle bodySmall = _jakarta(
    size: 13,
    weight: FontWeight.w400,
    height: 1.46,
    color: AppColors.textSecondary,
  );

  /// 12 / SemiBold / 1.33 / 0.1
  static final TextStyle label = _jakarta(
    size: 12,
    weight: FontWeight.w600,
    height: 1.33,
    letterSpacing: 0.1,
  );

  /// 11 / Medium / 1.36 / 0.2
  static final TextStyle caption = _jakarta(
    size: 11,
    weight: FontWeight.w500,
    height: 1.36,
    letterSpacing: 0.2,
    color: AppColors.textSecondary,
  );
}
