import 'package:flutter/material.dart';

/// Centralized color palette for the Open Aqua application.
///
/// Provides consistent colors for both light and dark themes,
/// following an oceanic blue design language.
abstract final class AppColors {
  // ── Primary ──────────────────────────────────────────────
  /// Indigo / violet - main brand color.
  static const Color primary = Color(0xFF5B5FEF);

  /// Darker shade of the primary color for pressed/active states.
  static const Color primaryDark = Color(0xFF4A4ED8);

  /// Lighter shade of the primary color for highlights.
  static const Color primaryLight = Color(0xFF7B7EF5);

  // ── Dark Theme ───────────────────────────────────────────
  /// Dark mode main background.
  static const Color darkBackground = Color(0xFF0A0E21);

  /// Dark mode elevated surface (app bars, dialogs).
  static const Color darkSurface = Color(0xFF111D32);

  /// Dark mode card / container background.
  static const Color darkCard = Color(0xFF1A2840);

  /// Dark mode card border.
  static const Color darkBorder = Color(0xFF243350);

  /// Dark mode primary text.
  static const Color darkTextPrimary = Color(0xFFFFFFFF);

  /// Dark mode secondary / hint text.
  static const Color darkTextSecondary = Color(0xFF8E9AAF);

  // ── Light Theme ──────────────────────────────────────────
  /// Light mode main background.
  static const Color lightBackground = Color(0xFFFFFFFF);

  /// Light mode elevated surface.
  static const Color lightSurface = Color(0xFFF5F7FA);

  /// Light mode card / container background.
  static const Color lightCard = Color(0xFFFFFFFF);

  /// Light mode card border.
  static const Color lightBorder = Color(0xFFE2E8F0);

  /// Light mode primary text.
  static const Color lightTextPrimary = Color(0xFF1A1A2E);

  /// Light mode secondary / hint text.
  static const Color lightTextSecondary = Color(0xFF6B7280);

  // ── Accent Colors ────────────────────────────────────────
  /// Green accent for success, growth indicators.
  static const Color accentGreen = Color(0xFF34D399);

  /// Yellow accent for warnings, attention indicators.
  static const Color accentYellow = Color(0xFFFBBF24);

  /// Pink accent for decorative elements.
  static const Color accentPink = Color(0xFFF472B6);

  /// Blue accent for secondary highlights.
  static const Color accentBlue = Color(0xFF60A5FA);

  // ── Utility ──────────────────────────────────────────────
  /// Error / destructive actions.
  static const Color error = Color(0xFFEF4444);

  /// Success states.
  static const Color success = Color(0xFF22C55E);
}
