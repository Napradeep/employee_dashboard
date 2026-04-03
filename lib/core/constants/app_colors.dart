import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Palette
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF3D35CC);

  // Accent
  static const Color accent = Color(0xFF00D4AA);
  static const Color accentLight = Color(0xFF33DDBB);

  // Backgrounds
  static const Color background = Color(0xFF0F0E1A);
  static const Color surface = Color(0xFF1A1928);
  static const Color surfaceVariant = Color(0xFF252436);
  static const Color cardBackground = Color(0xFF1E1D2E);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0AECB);
  static const Color textHint = Color(0xFF6E6C84);

  // Status Colors
  static const Color success = Color(0xFF00D4AA);
  static const Color warning = Color(0xFFFFB547);
  static const Color error = Color(0xFFFF5C7C);
  static const Color info = Color(0xFF4FC3F7);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF9D97FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00D4AA), Color(0xFF4FC3F7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFFFB547), Color(0xFFFF8C42)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient errorGradient = LinearGradient(
    colors: [Color(0xFFFF5C7C), Color(0xFFFF8C42)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card Gradients
  static const List<LinearGradient> statCardGradients = [
    LinearGradient(
      colors: [Color(0xFF6C63FF), Color(0xFF9D97FF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF00D4AA), Color(0xFF4FC3F7)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFFFB547), Color(0xFFFF8C42)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFFF5C7C), Color(0xFFE040FB)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];

  // Divider & Border
  static const Color divider = Color(0xFF2E2C42);
  static const Color border = Color(0xFF2E2C42);

  // Shimmer
  static const Color shimmerBase = Color(0xFF252436);
  static const Color shimmerHighlight = Color(0xFF3A3852);
}
