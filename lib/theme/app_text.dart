import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography scale from DESIGN.md. The design system specifies the
/// "Geist" typeface; Geist isn't bundled with Flutter or Google Fonts,
/// so we substitute Google Fonts' "Inter" — a very close geometric
/// sibling. To use real Geist, drop the .ttf files into assets/fonts
/// and swap GoogleFonts.inter(...) for TextStyle(fontFamily: 'Geist').
class AppText {
  AppText._();

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    required double height,
    double letterSpacing = 0,
    Color color = AppColors.onSurface,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      height: height / size,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextStyle displayLg({Color color = AppColors.onSurface}) => _base(
      size: 48, weight: FontWeight.w700, height: 56, letterSpacing: -0.96, color: color);

  static TextStyle displayLgMobile({Color color = AppColors.onSurface}) => _base(
      size: 36, weight: FontWeight.w700, height: 44, letterSpacing: -0.72, color: color);

  static TextStyle headingXl({Color color = AppColors.onSurface}) => _base(
      size: 30, weight: FontWeight.w600, height: 38, letterSpacing: -0.3, color: color);

  static TextStyle headingLg({Color color = AppColors.onSurface}) =>
      _base(size: 24, weight: FontWeight.w600, height: 32, color: color);

  static TextStyle bodyMd({Color color = AppColors.onSurfaceVariant}) =>
      _base(size: 16, weight: FontWeight.w400, height: 26, color: color);

  static TextStyle bodySm({Color color = AppColors.onSurfaceVariant}) =>
      _base(size: 14, weight: FontWeight.w400, height: 22, color: color);

  static TextStyle labelMd({Color color = AppColors.onSurfaceVariant}) => _base(
      size: 12, weight: FontWeight.w600, height: 16, letterSpacing: 0.6, color: color);
}
