import 'package:flutter/material.dart';

/// Color tokens lifted 1:1 from the "Modern Fintech Core" DESIGN.md
/// so the Flutter app matches the Stitch UI/UX export exactly.
class AppColors {
  AppColors._();

  static const surface = Color(0xFFF5FAF8);
  static const surfaceDim = Color(0xFFD6DBD9);
  static const surfaceBright = Color(0xFFF5FAF8);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF0F5F2);
  static const surfaceContainer = Color(0xFFEAEFED);
  static const surfaceContainerHigh = Color(0xFFE4E9E7);
  static const surfaceContainerHighest = Color(0xFFDEE4E1);

  static const onSurface = Color(0xFF171D1C);
  static const onSurfaceVariant = Color(0xFF3D4947);
  static const inverseSurface = Color(0xFF2C3130);
  static const inverseOnSurface = Color(0xFFEDF2F0);
  static const outline = Color(0xFF6D7A77);
  static const outlineVariant = Color(0xFFBCC9C6);

  static const surfaceTint = Color(0xFF006A61);
  static const primary = Color(0xFF00685F);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF008378);
  static const onPrimaryContainer = Color(0xFFF4FFFC);
  static const inversePrimary = Color(0xFF6BD8CB);

  static const secondary = Color(0xFF565E74);
  static const onSecondary = Color(0xFFFFFFFF);
  static const secondaryContainer = Color(0xFFDAE2FD);
  static const onSecondaryContainer = Color(0xFF5C647A);

  static const tertiary = Color(0xFF825100);
  static const onTertiary = Color(0xFFFFFFFF);
  static const tertiaryContainer = Color(0xFFA36700);
  static const onTertiaryContainer = Color(0xFFFFFBFF);
  static const tertiaryFixed = Color(0xFFFFDDB8);
  static const onTertiaryFixedVariant = Color(0xFF653E00);

  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);

  static const primaryFixed = Color(0xFF89F5E7);
  static const primaryFixedDim = Color(0xFF6BD8CB);
  static const onPrimaryFixed = Color(0xFF00201D);
  static const onPrimaryFixedVariant = Color(0xFF005049);

  static const background = Color(0xFFF5FAF8);
  static const onBackground = Color(0xFF171D1C);
  static const surfaceVariant = Color(0xFFDEE4E1);

  // Semantic accents used for trend pills / charts
  static const emerald = Color(0xFF1E9E6A);
  static const amber = Color(0xFFA36700);

  // Category tint palette (icon + 10% opacity background) seen across
  // the Recent Transactions / Add Transaction screens.
  static const catFood = Color(0xFF2E7D32);
  static const catTransport = Color(0xFF1565C0);
  static const catShopping = Color(0xFF6A1B9A);
  static const catBills = Color(0xFF3D4947);
  static const catHealth = Color(0xFFBA1A1A);
  static const catEntertainment = Color(0xFFA36700);
  static const catTravel = Color(0xFF00685F);
  static const catTech = Color(0xFF455A64);
  static const catEmergency = Color(0xFFBA1A1A);
  static const catEducation = Color(0xFF1565C0);
}
