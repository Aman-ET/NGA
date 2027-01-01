import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';

/// Single place to configure the global font family for the entire app.
/// Set [primary] to a bundled font family name (e.g. `'Inter'` or `'Poppins'`)
/// once added to `pubspec.yaml` and every [AppTextStyles] entry updates.
class AppFontFamily {
  AppFontFamily._();

  static const String? primary = null;
}

/// Global font size scale referenced by [AppTextStyles].
class AppFontSizes {
  AppFontSizes._();

  static const double badge = 10;
  static const double card = 12;
  static const double caption = 12;
  static const double action = 13;
  static const double body = 14;
  static const double subtitle = 15;
  static const double sectionTitle = 18;
  static const double displayTitle = 28;
  static const double brandLogo = 32;
}

/// Global font weight tokens referenced by [AppTextStyles].
class AppFontWeights {
  AppFontWeights._();

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

/// Enum-based access to all global typography variants ("Style in One Place").
///
/// Use [AppTextStyles] directly for `const` widgets, or `AppTextVariant.*.style`
/// when selecting a text style dynamically. Use `.copyWith(...)` only for
/// genuine one-off local overrides (such as a caller-supplied button color).
enum AppTextVariant {
  brandLogo,
  displayTitle,
  sectionTitle,
  sectionEmoji,
  subtitle,
  authSubtitle,
  cardTitle,
  pricePrimary,
  priceMuted,
  badge,
  actionLink,
  button,
  body,
  caption,
  hint,
  quantity,
  navLabelActive,
  navLabelInactive;

  TextStyle get style => switch (this) {
        AppTextVariant.brandLogo => AppTextStyles.brandLogo,
        AppTextVariant.displayTitle => AppTextStyles.displayTitle,
        AppTextVariant.sectionTitle => AppTextStyles.sectionTitle,
        AppTextVariant.sectionEmoji => AppTextStyles.sectionEmoji,
        AppTextVariant.subtitle => AppTextStyles.subtitle,
        AppTextVariant.authSubtitle => AppTextStyles.authSubtitle,
        AppTextVariant.cardTitle => AppTextStyles.cardTitle,
        AppTextVariant.pricePrimary => AppTextStyles.pricePrimary,
        AppTextVariant.priceMuted => AppTextStyles.priceMuted,
        AppTextVariant.badge => AppTextStyles.badge,
        AppTextVariant.actionLink => AppTextStyles.actionLink,
        AppTextVariant.button => AppTextStyles.button,
        AppTextVariant.body => AppTextStyles.body,
        AppTextVariant.caption => AppTextStyles.caption,
        AppTextVariant.hint => AppTextStyles.hint,
        AppTextVariant.quantity => AppTextStyles.quantity,
        AppTextVariant.navLabelActive => AppTextStyles.navLabelActive,
        AppTextVariant.navLabelInactive => AppTextStyles.navLabelInactive,
      };
}

/// Single source of truth for all typography styles in the app.
/// Change a font family, size, weight, or color here to reflect everywhere.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle brandLogo = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.brandLogo,
    fontWeight: AppFontWeights.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayTitle = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.displayTitle,
    fontWeight: AppFontWeights.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.sectionTitle,
    fontWeight: AppFontWeights.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionEmoji = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.sectionTitle,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.subtitle,
    fontWeight: AppFontWeights.regular,
    color: AppColors.textPrimary,
  );

  static const TextStyle authSubtitle = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.sectionTitle,
    fontWeight: AppFontWeights.regular,
    color: AppColors.textPrimary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.card,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static const TextStyle pricePrimary = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.card,
    fontWeight: AppFontWeights.bold,
    color: AppColors.primary,
  );

  static const TextStyle priceMuted = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.card,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.textSecondary,
  );

  static const TextStyle badge = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.badge,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.badgeText,
  );

  static const TextStyle actionLink = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.action,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.primary,
  );

  static const TextStyle button = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.body,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.white,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.body,
    fontWeight: AppFontWeights.regular,
    color: AppColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.caption,
    fontWeight: AppFontWeights.regular,
    color: AppColors.textSecondary,
  );

  static const TextStyle hint = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.body,
    fontWeight: AppFontWeights.regular,
    color: AppColors.hintText,
  );

  static const TextStyle quantity = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.action,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.textPrimary,
  );

  static const TextStyle navLabelActive = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.badge,
    fontWeight: AppFontWeights.semiBold,
    color: AppColors.primary,
  );

  static const TextStyle navLabelInactive = TextStyle(
    fontFamily: AppFontFamily.primary,
    fontSize: AppFontSizes.badge,
    fontWeight: AppFontWeights.regular,
    color: AppColors.navInactive,
  );
}
