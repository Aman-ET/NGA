import 'package:flutter/widgets.dart';

/// Shared spacing scale and reusable paddings.
/// Update values here to adjust spacing consistently across the app.
class AppSpacing {
  AppSpacing._();

  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: md,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(10);
  static const EdgeInsets badgePadding = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: 3,
  );
}

/// Shared border radii across cards, inputs, badges, and pills.
class AppRadius {
  AppRadius._();

  static const double badge = 6;
  static const double field = 12;
  static const double card = 14;
  static const double banner = 18;
  static const double pill = 999;

  static const BorderRadius badgeBorder = BorderRadius.all(Radius.circular(badge));
  static const BorderRadius fieldBorder = BorderRadius.all(Radius.circular(field));
  static const BorderRadius cardBorder = BorderRadius.all(Radius.circular(card));
}

/// Shared component dimensions.
class AppSizes {
  AppSizes._();

  static const double productCardWidth = 144;
  static const double dealCarouselHeight = 212;
  static const double farmCarouselHeight = 196;
  static const double productImageHeight = 60;
  static const double loadingIndicatorSize = 18;
  static const double fallbackIconSize = 36;
  static const double stepperButtonSize = 30;
  static const double stepperIconSize = 16;
  static const double actionIconSize = 14;
  static const double bottomNavHeight = 62;
  static const double bottomNavIconSize = 24;
  static const double placeholderIconSize = 48;
}

/// Global layout defaults that can be switched in one place.
class AppDefaults {
  AppDefaults._();

  /// Change to [Alignment.centerLeft] or [Alignment.centerRight] to align
  /// all product card images globally without editing every screen.
  static const AlignmentGeometry productImageAlignment = Alignment.center;
}
