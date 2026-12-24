# NGA Architecture & Changes (Step 1)

This document tracks **what changed**, **why it changed**, and **how the project structure connects together** as the app grows into a production-ready MVVM Flutter codebase.

---

## 1. Current Project Structure

```text
lib/
├── main.dart                                # App entry point, wires AppTheme into MaterialApp
├── core/
│   └── theme/                               # Single source of truth for design tokens
│       ├── app_colors.dart                  # Brand, surface, text, border, badge & status colors
│       ├── app_spacing.dart                 # AppSpacing, AppRadius, AppSizes
│       ├── app_text_styles.dart             # Typography styles referencing AppColors
│       └── app_theme.dart                   # Material 3 ThemeData built from the tokens above
├── models/
│   └── product.dart                         # Immutable domain model (assetPath OR imageUrl)
├── repositories/
│   └── product_repository.dart              # Abstract contract + MockProductRepository
└── view/
    ├── components/
    │   └── common/                          # App-wide reusable UI building blocks
    │       ├── app_image.dart               # Unified API URL + local asset + fallback image
    │       ├── quantity_stepper.dart        # Controlled "- quantity +" widget
    │       ├── section_header.dart          # Section title + optional icon/emoji + action link
    │       ├── product_card.dart            # Reusable product card (Best Deals, Farm, etc.)
    │       └── product_carousel_section.dart # Horizontal product section with states
    ├── screens/
    │   ├── auth/
    │   │   └── loginscreen.dart
    │   └── home/
    │       └── home_screen.dart             # Composes HomeHeader + reused carousels
    └── widgets/
        ├── custombutton.dart
        ├── customtextfield.dart
        └── home/
            └── home_header.dart
```

---

## 2. How Everything Connects

```mermaid
flowchart TD
    subgraph Core["core/theme (Design Tokens)"]
        C["AppColors"]
        S["AppSpacing / AppRadius / AppSizes"]
        T["AppTextStyles"]
        TH["AppTheme.lightTheme"]
        C --> T
        C --> TH
        S --> TH
        T --> TH
    end

    subgraph Data["Data Layer (MVVM Model & Repository)"]
        M["Product (models/product.dart)"]
        R["ProductRepository (interface)"]
        MR["MockProductRepository"]
        AR["Future: ApiProductRepository"]
        MR -.implements.-> R
        AR -.implements.-> R
        R --> M
    end

    subgraph Components["view/components/common (Reusable UI)"]
        IMG["AppImage (URL / Asset / Fallback)"]
        QTY["QuantityStepper (- 0 +)"]
        HDR["SectionHeader"]
        CARD["ProductCard"]
        CAR["ProductCarouselSection"]
        IMG --> CARD
        QTY --> CARD
        HDR --> CAR
        CARD --> CAR
        M --> CAR
    end

    subgraph App["App & Screens"]
        MAIN["main.dart (MyApp)"]
        HS["HomeScreen"]
        HH["HomeHeader"]
        VM["Step 2: HomeViewModel (ChangeNotifier)"]
        MAIN --> TH
        MAIN --> HS
        HS --> HH
        HS --> CAR
        R -.Step 2.-> VM
        VM -.Step 2.-> HS
    end

    C --> Components
    S --> Components
    T --> Components
    C --> HH
    S --> HH
    T --> HH
```

### Dependency Rules
* **`core/theme/`** depends on nothing in `lib/`. Every color, spacing, radius, dimension, and text style lives here.
* **`models/`** holds immutable domain objects with validation (`Product` ensures non-negative price, valid discount `0..100`, and either `imageUrl` or `assetPath`).
* **`repositories/`** exposes an `abstract interface class ProductRepository`. Today `MockProductRepository` returns dummy data; later an `ApiProductRepository` implements the exact same interface without changing ViewModels or UI.
* **`view/components/common/`** contains stateless, reusable widgets driven purely by props and callbacks. They never fetch APIs or hold business state.
* **`view/screens/`** assembles components and (starting in Step 2) listens to ViewModels via `provider`.

---

## 3. Changes Made in Step 1 & Why

| File | Action | What Changed | Why |
| :--- | :--- | :--- | :--- |
| `lib/core/theme/app_colors.dart` | Created (replaced `lib/view/theme/appcolors.dart`) | Moved to `core/theme/`, switched to `snake_case`, added semantic tokens (`imagePlaceholder`, `disabledIcon`, `badgeBackground`, `badgeText`, `primaryTint`). | One place to rebrand or tweak colors across the entire app. |
| `lib/core/theme/app_spacing.dart` | Created | Added `AppSpacing`, `AppRadius`, and `AppSizes` constants. | Eliminates magic numbers for padding, gaps, radii, card width/height, and icons. |
| `lib/core/theme/app_text_styles.dart` | Created | Added named text styles (`displayTitle`, `sectionTitle`, `cardTitle`, `pricePrimary`, `priceMuted`, `badge`, `actionLink`, `body`, `caption`, `quantity`). | Change typography in one file and every widget updates together. |
| `lib/core/theme/app_theme.dart` | Created (replaced `lib/view/theme/apptheme.dart`) | Built `ThemeData` from `AppColors`, `AppSpacing`, `AppRadius`, and `AppTextStyles`, added `enabledBorder`/`focusedBorder` and `textTheme`. | Consistent Material 3 styling wired globally. |
| `lib/models/product.dart` | Moved (from `lib/view/models/product.dart`) | Moved out of `view/`, added descriptive assert messages, `hasDiscount`, and `discountBadgeText`. | Separates domain data from UI and removes repeated discount-string logic. |
| `lib/repositories/product_repository.dart` | Moved (from `lib/view/repositories/product_repository.dart`) | Converted to `abstract interface class ProductRepository` + `MockProductRepository` with `getBestDeals()` and `getFarmProducts()`. | Allows swapping dummy data for a real backend API with zero UI changes. |
| `lib/view/components/common/app_image.dart` | Created | Unified image widget supporting `imageUrl` (API), `assetPath` (local), loading spinner, and error/empty fallback icon. | Zero duplication across image sources; swap in `cached_network_image` in this single file later. |
| `lib/view/components/common/quantity_stepper.dart` | Created | Extracted controlled `- 0 +` stepper with `minQuantity`, `maxQuantity`, `Semantics` labels, and `30x30` buttons. | Reusable across product cards and cart; improves accessibility and prevents negative/over-limit quantities. |
| `lib/view/components/common/section_header.dart` | Created | Reusable heading with optional trailing emoji/icon and underlined action link. | Shared across *Popular Categories*, *Best Deals*, and *Fresh from Farm*. |
| `lib/view/components/common/product_card.dart` | Created (replaced `lib/view/widgets/home/best_deal_card.dart`) | Generalized card with optional `badgeText`, `AppImage`, `QuantityStepper`, wired `onTap` with clipped ripple, and safe layout (`Spacer` only when `height` is bounded). | Fixes the old `Spacer()` crash in unbounded lists, fixes dead `onTap`, and serves both *Best Deals* and *Fresh from Farm*. |
| `lib/view/components/common/product_carousel_section.dart` | Created | Combines `SectionHeader` + fixed-height horizontal `ListView.separated` with loading, error (+ retry), and empty states. | Renders *Best Deals* and *Fresh from Farm* from the same component with different config. |
| `lib/main.dart` | Updated | Removed unused `loginscreen.dart` import and wired `theme: AppTheme.lightTheme`. | Clears analyzer warning and activates the global theme. |
| `lib/view/widgets/home/home_header.dart` | Updated | Updated imports and switched to `AppTextStyles.displayTitle`, `AppTextStyles.body`, `AppSpacing.xxs`, `AppRadius.pill`, and `AppColors.primaryTint`. | Connects header to the centralized design tokens. |
| `lib/view/screens/auth/loginscreen.dart` | Updated | Updated import path to `package:nga/core/theme/app_colors.dart`. | Keeps login screen compiling after moving `app_colors.dart`. |
| `lib/view/screens/home/home_screen.dart` | Updated | Removed unused imports and rendered both *Best Deals* and *Fresh from Farm* using `ProductCarouselSection` (with temporary local `_quantities` state). | Demonstrates immediate component reuse and removes analyzer warnings. |
| `test/widget_test.dart` | Updated | Replaced broken default counter test with a smoke test for `HomeScreen`. | Verifies the real app entry screen renders cleanly. |
| `test/view/components/common/*_test.dart` | Created (replaced `test/view/widgets/home/best_deal_card_test.dart`) | Added unit/widget tests for `AppImage`, `QuantityStepper`, `SectionHeader`, `ProductCard`, and `ProductCarouselSection`. | Verifies reuse, callbacks, fallback states, and unbounded `ListView` safety. |

---

## 4. Common How-To Guides

### Change a Brand Color, Font, or Radius Everywhere
* **Colors:** edit [app_colors.dart](../lib/core/theme/app_colors.dart) (e.g. `AppColors.primary`).
* **Typography:** edit [app_text_styles.dart](../lib/core/theme/app_text_styles.dart).
* **Spacing / Radii / Card Sizes:** edit [app_spacing.dart](../lib/core/theme/app_spacing.dart).

### Use Both API Images and Local Asset Images
Pass either field on `Product` (or directly on `ProductCard` / `AppImage`):
* **From API:** `Product(id: '1', name: 'Apples', price: 4.99, imageUrl: 'https://cdn.example.com/apples.png')`
* **From local assets:** `Product(id: '2', name: 'Broccoli', price: 2.99, assetPath: 'assets/images/broccoli.png')`
  *(Remember to create `assets/images/` and uncomment `assets:` in `pubspec.yaml` when adding real PNG files.)*
* **Missing / broken / empty:** `AppImage` automatically displays the configured fallback icon without crashing.

### Reuse `ProductCarouselSection` for Another Section
* **Best Deals:** `showDiscountBadge: true`, `centerContent: false`, `priceStyle: AppTextStyles.pricePrimary`, `carouselHeight: AppSizes.dealCarouselHeight`.
* **Fresh from Farm:** `showDiscountBadge: false`, `centerContent: true`, `priceStyle: AppTextStyles.priceMuted`, `carouselHeight: AppSizes.farmCarouselHeight`.

---

## 5. Next Steps (Step 2+)
1. Add `CurrencyFormatter` (`lib/core/utils/currency_formatter.dart`) so `$` / `₹` is changed in one place.
2. Add `HomeViewModel` (`ChangeNotifier` with `provider`) to own product fetching, loading/error states, Store/Farmer mode, and cart quantities (removing temporary `_quantities` from `HomeScreen`).
3. Build remaining home screen components in order: Location Bar, Search Bar, Store/Farmer Toggle, Promo Banner, Quick Filter Chips, Popular Categories Grid, and Bottom Navigation Bar.
4. Migrate `custombutton.dart` and `customtextfield.dart` into `lib/view/components/common/` using the same design tokens.
