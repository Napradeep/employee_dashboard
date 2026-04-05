import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Palette - Emerald Green
  static const Color primary = Color(0xFF10B981);
  static const Color primaryLight = Color(0xFF34D399);
  static const Color primaryDark = Color(0xFF047857);

  // Accent - Blue
  static const Color accent = Color(0xFF3B82F6);
  static const Color accentLight = Color(0xFF60A5FA);

  // Backgrounds - Dark Slate/Teal
  static const Color background = Color(0xFF0B141A);
  static const Color surface = Color(0xFF11212D);
  static const Color surfaceVariant = Color(0xFF182A3A);
  static const Color cardBackground = Color(0xFF11212D);

  // Text
  static const Color textPrimary = Color(0xFFE2E8F0);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textHint = Color(0xFF64748B);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFF43F5E);
  static const Color info = Color(0xFF0EA5E9);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF34D399)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF60A5FA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFFCD34D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient errorGradient = LinearGradient(
    colors: [Color(0xFFF43F5E), Color(0xFFFDA4AF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Stat Card Mixed Glass Gradients
  static const List<LinearGradient> statCardGradients = [
    // Emerald
    LinearGradient(
      colors: [Color(0xFF10B981), Color(0xFF059669)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    // Blue
    LinearGradient(
      colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    // Amber
    LinearGradient(
      colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    // Rose
    LinearGradient(
      colors: [Color(0xFFE11D48), Color(0xFFBE123C)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];

  // Divider & Border
  static const Color divider = Color(0xFF1C3144);
  static const Color border = Color(0xFF1C3144);

  // Shimmer
  static const Color shimmerBase = Color(0xFF11212D);
  static const Color shimmerHighlight = Color(0xFF182A3A);
}
