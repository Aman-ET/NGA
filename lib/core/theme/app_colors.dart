import 'package:flutter/material.dart';

/// Single source of truth for all colors used across the app.
/// Update any color here to reflect the change everywhere.
class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFF2E7D32);
  static const Color secondary = Color(0xFFFF9800);
  static const Color tertiary = Color(0xFF1976D2);

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  static const Color imagePlaceholder = Color(0xFFF2F4F2);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color hintText = Color(0xFF9E9E9E);

  // Borders & Dividers
  static const Color border = Color(0xFFE0E0E0);
  static const Color focusedBorder = primary;
  static const Color disabledIcon = Color(0xFFBDBDBD);
  static const Color navInactive = Color(0xFF8A94A6);

  // Badges & Tints
  static const Color badgeBackground = Color(0x1FFF9800); // secondary @ ~12%
  static const Color badgeText = secondary;
  static const Color primaryTint = Color(0x1A2E7D32); // primary @ ~10%

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Common
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
}
