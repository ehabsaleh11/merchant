import 'package:flutter/material.dart';

/// Centralized color tokens so screens can adapt to light/dark mode.
class AppColors {
  // Brand palette (shared across themes)
  static const Color brandLight = Color(0xFF00bbff);
  static const Color brand = Color(0xFF0078aa);
  static const Color brandDark = Color(0xFF00334a);
  static const Color gold = Color(0xFFF7C600);
  static const Color danger = Colors.red;

  // Dark theme surfaces
  static const Color darkBg = Color(0xFF1B263B);
  static const Color darkSurface = Color(0xFF2C3A50);
  static const Color darkText = Colors.white;
  static const Color darkTextSecondary = Colors.white70;

  // Light theme surfaces
  static const Color lightBg = Color(0xFFF2F6F9);
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color(0xFF1B263B);
  static const Color lightTextSecondary = Colors.grey;

  // Helpers
  static Color background(bool dark) => dark ? darkBg : lightBg;
  static Color surface(bool dark) => dark ? darkSurface : lightSurface;
  static Color text(bool dark) => dark ? darkText : lightText;
  static Color textSecondary(bool dark) =>
      dark ? darkTextSecondary : lightTextSecondary;
  static Color chipFill(bool dark) =>
      dark ? brand.withOpacity(0.15) : brand.withOpacity(0.08);
  static Color statFill(bool dark) => dark ? darkBg : const Color(0xFFF2F6F9);
  static Color statBorder(bool dark) =>
      dark ? Colors.white.withOpacity(0.08) : Colors.grey[200]!;

  // Glass / card fills used by home & product cards
  static Color glassFill(bool dark) =>
      dark ? Colors.white.withOpacity(0.12) : Colors.white.withOpacity(0.85);
  static Color glassBorder(bool dark) =>
      dark ? Colors.white.withOpacity(0.15) : Colors.grey.withOpacity(0.2);
  static Color inputFill(bool dark) =>
      dark ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.9);
  static Color divider(bool dark) =>
      dark ? Colors.white24 : Colors.grey.shade300;
  static Color accent(bool dark) => dark ? brandLight : brand;
}
