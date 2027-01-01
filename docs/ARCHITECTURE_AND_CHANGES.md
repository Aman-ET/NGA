# NGA Architecture & Changes

This document tracks **what changed**, **why it changed**, and **how the project structure connects together** as a production-ready MVVM Flutter codebase.

---

## 1. Current Project Structure

```text
lib/
├── main.dart                                # App entry point, MultiProvider + AppTheme
├── core/
│   ├── constants/
│   │   └── app_strings.dart                 # Single source of truth for static UI copy
│   ├── theme/                               # Single source of truth for design tokens
│   │   ├── app_colors.dart                  # Brand, surface, text, border, badge & status colors
│   │   ├── app_spacing.dart                 # AppSpacing, AppRadius, AppSizes
│   │   ├── app_text_styles.dart             # AppFontFamily, AppFontSizes, AppFontWeights, AppTextVariant & AppTextStyles
│   │   └── app_theme.dart                   # Material 3 ThemeData built from tokens
│   └── utils/
│       └── currency_formatter.dart          # Single source of truth for price formatting (₹ default)
├── models/
│   └── product.dart                         # Immutable domain model (assetPath OR imageUrl)
├── repositories/
│   └── product_repository.dart              # Abstract contract + MockProductRepository
├── viewmodels/
│   └── home_viewmodel.dart                  # ChangeNotifier owning products, states & quantities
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
    │   │   └── loginscreen.dart             # Uses AppStrings + AppTextStyles (not routed yet)
    │   └── home/
    │       └── home_screen.dart             # Pure StatelessWidget reading HomeViewModel
    └── widgets/
        ├── custombutton.dart                # Uses AppTextStyles.button (+ local color override)
        ├── customtextfield.dart
        └── home/
            └── home_header.dart             # Uses AppStrings + AppTextStyles
```

---

## 2. How Everything Connects (Live MVVM)

```mermaid
flowchart TD
    subgraph Core["core/ (Design Tokens, Strings & Utils)"]
        C["AppColors"]
        S["AppSpacing / AppRadius / AppSizes"]
        T["AppTextStyles & AppTextVariant"]
        STR["AppStrings"]
        TH["AppTheme.lightTheme"]
        CF["CurrencyFormatter (₹)"]
        C --> T
        C --> TH
        S --> TH
        T --> TH
    end

    subgraph Data["Data Layer (Model & Repository)"]
        M["Product"]
        R["ProductRepository (interface)"]
        MR["MockProductRepository"]
        AR["Future: ApiProductRepository"]
        MR -.implements.-> R
        AR -.implements.-> R
        R --> M
    end

    subgraph VM["ViewModel Layer (provider / ChangeNotifier)"]
        HVM["HomeViewModel"]
        R --> HVM
        M --> HVM
        STR --> HVM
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
        MAIN["main.dart (MyApp + MultiProvider)"]
        HS["HomeScreen (StatelessWidget)"]
        HH["HomeHeader"]
        LOGIN["LoginScreen"]
        MAIN --> TH
        MAIN --> HVM
        MAIN --> HS
        HVM --> HS
        CF --> HS
        HS --> HH
        HS --> CAR
    end

    C --> Components
    S --> Components
    T --> Components
    STR --> Components
    T --> HH
    STR --> HH
    T --> LOGIN
    STR --> LOGIN
    STR --> HS
    T --> HS
```

### Dependency Rules
* **`core/`** depends on nothing in `lib/`. Change any color, font, size, weight, spacing, radius, currency symbol, or static UI string here once and it updates everywhere.
* **`models/`** holds immutable domain objects with validation (`Product`).
* **`repositories/`** exposes `abstract interface class ProductRepository`. Swap `MockProductRepository` for `ApiProductRepository` later in `main.dart` without touching ViewModels or UI.
* **`viewmodels/`** owns async loading, error/retry, and UI state (`UnmodifiableListView` / `UnmodifiableMapView` prevent accidental UI mutation, `_isDisposed` prevents notify-after-dispose crashes).
* **`view/components/common/`** contains stateless, zero-hardcoded reusable widgets driven purely by props and callbacks.
* **`view/screens/`** (`HomeScreen`) contains zero hardcoded product lists, zero `setState`, and zero formatting logic.

---

## 3. Changes Made in Step 1 (Design Tokens & Reusable Components)

| File | Action | Why |
| :--- | :--- | :--- |
| `lib/core/theme/app_colors.dart` | Created (replaced `lib/view/theme/appcolors.dart`) | One place for brand, text, border, badge, placeholder, and disabled colors. |
| `lib/core/theme/app_spacing.dart` | Created | Shared `AppSpacing`, `AppRadius`, and `AppSizes` constants. |
| `lib/core/theme/app_text_styles.dart` | Created | Shared typography referencing `AppColors`. |
| `lib/core/theme/app_theme.dart` | Created (replaced `lib/view/theme/apptheme.dart`) | Material 3 `ThemeData` wired globally in `main.dart`. |
| `lib/models/product.dart` | Moved from `lib/view/models/` | Domain layer separation; added `hasDiscount` & `discountBadgeText`. |
| `lib/repositories/product_repository.dart` | Moved from `lib/view/repositories/` | Converted to `ProductRepository` interface + `MockProductRepository`. |
| `lib/view/components/common/app_image.dart` | Created | Unified API URL + local asset + loading + fallback image widget. |
| `lib/view/components/common/quantity_stepper.dart` | Created | Controlled `- 0 +` widget with `minQuantity`, `maxQuantity`, and `Semantics`. |
| `lib/view/components/common/section_header.dart` | Created | Reusable section heading + optional icon/emoji + action link. |
| `lib/view/components/common/product_card.dart` | Created (replaced `best_deal_card.dart`) | Reusable card for Best Deals, Fresh from Farm, search, and listings; fixes `Spacer()` crash & wires `onTap`. |
| `lib/view/components/common/product_carousel_section.dart` | Created | Reusable horizontal list with loading, error (+ retry), and empty states. |

---

## 4. Changes Made in Step 2 (Complete MVVM Wiring, INR & Image URLs)

| File | Action | What Changed & Why |
| :--- | :--- | :--- |
| `lib/core/utils/currency_formatter.dart` | Created | Centralized price formatting (`defaultSymbol = '₹'`); change currency globally in one line. |
| `lib/viewmodels/home_viewmodel.dart` | Created | `ChangeNotifier` fetching `getBestDeals()` and `getFarmProducts()` in parallel via `Future.wait`, owning `quantities`, `totalCartItems`, `isLoading`, `errorMessage`, `retry()`, and `_isDisposed` safety. |
| `lib/main.dart` | Updated | Added `MultiProvider` with `ChangeNotifierProvider<HomeViewModel>` and injectable `ProductRepository` parameter on `MyApp` for easy API swapping & testing. |
| `lib/view/screens/home/home_screen.dart` | Updated | Removed all hardcoded `_demoBestDeals`, `_demoFarmProducts`, `_quantities`, `_formatPrice`, and `setState`. Now a pure `StatelessWidget` with `RefreshIndicator` reading `context.watch<HomeViewModel>()`. |
| `lib/view/components/common/product_carousel_section.dart` | Updated | Preserves existing items on screen during pull-to-refresh (`isLoading && products.isEmpty` and `errorMessage != null && products.isEmpty`). |
| `lib/repositories/product_repository.dart` | Updated | Replaced missing local `assetPath` entries with temporary network `imageUrl`s (clean studio / transparent cutout URLs) until the backend API is ready. |
| `test/core/utils/currency_formatter_test.dart` | Created | Verifies default INR (`₹`), custom symbol/decimals, and negative formatting. |
| `test/viewmodels/home_viewmodel_test.dart` | Created | Verifies parallel fetch, error/retry recovery, quantity clamping/removal, duplicate-notify guard, and dispose safety. |
| `test/widget_test.dart` | Updated | Pumps `MyApp`, waits for async ViewModel load, and verifies interactive `+` updates UI state. |

---

## 5. Changes Made in Step 3 (Centralized Styles & Static Strings — "Style in One Place")

Goal: zero duplicate inline `TextStyle(`, `fontSize:`, or `fontWeight:` definitions outside [app_text_styles.dart](../lib/core/theme/app_text_styles.dart), and all static UI text stored in [app_strings.dart](../lib/core/constants/app_strings.dart). No MVVM logic or folder structure was changed.

| File | Action | What Changed & Why |
| :--- | :--- | :--- |
| `lib/core/constants/app_strings.dart` | Created | Centralizes all static UI copy (`welcomeBack`, `viewAll`, `more`, `retry`, `noItemsAvailable`, `productsLoadError`, accessibility labels, Home titles/emojis, and Login labels/validators). Separates *what text says* from *how text looks* for easy editing and future localization. |
| `lib/core/theme/app_text_styles.dart` | Updated | Added `AppFontFamily.primary`, `AppFontSizes`, `AppFontWeights`, enum `AppTextVariant` (mapping enum values → `TextStyle`), and missing global styles (`brandLogo`, `sectionEmoji`, `subtitle`, `authSubtitle`, `button`, `hint`). |
| `lib/core/theme/app_theme.dart` | Updated | Added `fontFamily: AppFontFamily.primary` and replaced inline `hintStyle` with `AppTextStyles.hint`. |
| `lib/view/widgets/home/home_header.dart` | Updated | Uses `AppStrings.welcomeBack` and `AppTextStyles.subtitle` (removed inline `copyWith(fontSize: 15)`). |
| `lib/view/screens/home/home_screen.dart` | Updated | Uses `AppStrings.*` and `AppTextStyles.sectionEmoji`. |
| `lib/view/components/common/product_carousel_section.dart` | Updated | Uses `AppStrings.viewAll`, `AppStrings.noItemsAvailable`, and `AppStrings.retry`. |
| `lib/view/components/common/quantity_stepper.dart` | Updated | Uses `AppStrings.decreaseQuantity` and `AppStrings.increaseQuantity`. |
| `lib/viewmodels/home_viewmodel.dart` | Updated | Uses `AppStrings.productsLoadError` (string replacement only — zero logic changes). |
| `lib/view/widgets/custombutton.dart` | Updated | Uses `AppTextStyles.button.copyWith(color: textColor)` (global font/size/weight + local caller color override). |
| `lib/view/screens/auth/loginscreen.dart` | Updated | Replaced all 3 inline `TextStyle`s with `AppTextStyles.brandLogo`, `displayTitle`, `authSubtitle`, replaced hardcoded labels/validators with `AppStrings.*`, and fixed `'Forget PassWord?'` → `'Forgot Password?'`. |

### Global vs. Local Styling Rule
* **Global (use directly):** `AppTextStyles.*` (for `const` widgets) or `AppTextVariant.*.style` (for dynamic enum-based lookup). Change `AppFontFamily.primary`, `AppFontSizes`, or `AppFontWeights` in [app_text_styles.dart](../lib/core/theme/app_text_styles.dart) to update every matching widget at once.
* **Local (only one-off overrides via `.copyWith(...)`):**
  * `CustomButton` — caller-supplied `textColor`
  * `ProductCard` — optional `badgeTextColor` and `priceStyle`
  * `SectionHeader` — conditional underline decoration

---

## 6. Changes Made in Step 4 (Bottom Navigation Bar, Image Alignment & Performance)

| File | Action | What Changed & Why |
| :--- | :--- | :--- |
| `lib/core/theme/app_colors.dart` | Updated | Added `navInactive` (`#8A94A6`) for inactive bottom nav icons and labels. |
| `lib/core/theme/app_spacing.dart` | Updated | Added `bottomNavHeight`, `bottomNavIconSize`, `placeholderIconSize`, and `AppDefaults.productImageAlignment = Alignment.center` (single global toggle for card image alignment). |
| `lib/core/theme/app_text_styles.dart` | Updated | Added `navLabelActive` and `navLabelInactive` to both `AppTextStyles` and `enum AppTextVariant`. |
| `lib/core/constants/app_strings.dart` | Updated | Added `navHome`, `navCategories`, `navMarketplace`, `navBooking`, `navProfile`, and `comingSoon`. |
| `lib/view/components/common/app_bottom_nav_bar.dart` | Created | Reusable 5-tab bottom navigation bar (white surface, `1px` top border, no pill indicator, always-visible labels, `SafeArea`, `Semantics`, and `Material` wrapper for ripples). |
| `lib/viewmodels/main_shell_viewmodel.dart` | Created | Type-safe `enum AppNavTab` + `MainShellViewModel` (`ChangeNotifier`) managing the active tab with duplicate-notify and bounds guards. |
| `lib/view/screens/main/main_shell_screen.dart` | Created | Hosts `HomeScreen` + 4 reusable placeholder tabs inside `IndexedStack` so switching tabs preserves scroll position and cart quantities. |
| `lib/main.dart` | Updated | Registered `MainShellViewModel` in `MultiProvider` and set `home: const MainShellScreen()`. |
| `lib/view/components/common/app_image.dart` | Updated | Added `alignment` (passed to network, asset, and placeholder) and automatic `cacheWidth`/`cacheHeight` computed from `MediaQuery.devicePixelRatioOf(context)` to avoid decoding oversized remote images into huge bitmaps. |
| `lib/view/components/common/product_card.dart` | Updated | Added `imageAlignment` (defaults to `AppDefaults.productImageAlignment`) and `borderRadius: AppRadius.badgeBorder` for soft rounded corners on card images. |
| `lib/view/components/common/product_carousel_section.dart` | Updated | Forwards optional `imageAlignment` (defaults to `AppDefaults.productImageAlignment`) to `ProductCard`. |
| `test/view/components/common/app_bottom_nav_bar_test.dart` | Created | Verifies all tab labels, active/inactive colors, and `onTap` callback. |
| `test/viewmodels/main_shell_viewmodel_test.dart` | Created | Verifies tab switching, duplicate-notify guard, and out-of-bounds safety. |
| `test/view/components/common/app_image_test.dart` | Updated | Verifies `alignment`, safe `double.infinity` handling, and `ResizeImage` `cacheHeight` / `cacheWidth` calculation from DPR. |
| `test/widget_test.dart` | Updated | Verifies all 5 bottom nav tabs render and `HomeScreen` quantity state is preserved across tab switches. |

---

## 7. Changes Made in Step 5 (Independent Parallel Async Loading)

| File | Action | What Changed & Why |
| :--- | :--- | :--- |
| `lib/core/utils/async_state.dart` | Created | Reusable immutable `AsyncSectionState<T>` (`items`, `isLoading`, `errorMessage`, `.loading()`, `.data()`, `.error()`). Preserves existing items during refresh/error and avoids duplicating state flags across future ViewModels. |
| `lib/viewmodels/home_viewmodel.dart` | Updated | Split `loadBestDeals()` and `loadFarmProducts()` so both fire in parallel (`Future.wait`), faster sections render immediately without waiting for slower ones, and failures stay isolated per section with independent retry. |
| `lib/view/screens/home/home_screen.dart` | Updated | Wired each `ProductCarouselSection` to its own `isLoading`, `errorMessage`, and `onRetry` callback (`loadBestDeals` / `loadFarmProducts`). |
| `test/viewmodels/home_viewmodel_test.dart` | Updated | Added unit tests for `AsyncSectionState`, faster-section-first parallel loading, fault isolation when one API fails, and per-section retry recovery. |

---

## 8. How to Reuse & Extend

### Add a New Product (Zero UI Changes)
Add a `Product` entry to `MockProductRepository` (or return it from your future `ApiProductRepository`) with either `imageUrl` or `assetPath`. `HomeViewModel` and `ProductCarouselSection` render it automatically.

### Use the Same Component on Any Other Screen
```dart
ProductCard(
  title: product.name,
  priceText: CurrencyFormatter.format(product.price),
  badgeText: product.discountBadgeText,
  imageUrl: product.imageUrl,
  assetPath: product.assetPath,
  quantity: viewModel.quantityOf(product.id),
  onTap: () => openProductDetails(product),
  onQuantityChanged: (qty) => viewModel.updateQuantity(product, qty),
)
```

### Change Brand Color, Font, Spacing, Strings, Alignment, or Currency Everywhere
* **Colors:** [app_colors.dart](../lib/core/theme/app_colors.dart)
* **Typography & font family:** [app_text_styles.dart](../lib/core/theme/app_text_styles.dart)
* **Static UI text:** [app_strings.dart](../lib/core/constants/app_strings.dart)
* **Spacing / Radii / Sizes / Image Alignment:** [app_spacing.dart](../lib/core/theme/app_spacing.dart) (`AppDefaults.productImageAlignment`)
* **Currency symbol (`₹` / `$`):** [currency_formatter.dart](../lib/core/utils/currency_formatter.dart)

---

## 9. Next Steps (Step 6+)
1. Build remaining Home screen sections as separate reusable components: Location Bar, Search Bar, Store/Farmer Toggle, Promo Banner, Quick Filter Chips, and Popular Categories 2×2 Grid.
2. Add routing/navigation connecting `LoginScreen` ↔ `MainShellScreen` and an `AuthViewModel`.
3. Add `<uses-permission android:name="android.permission.INTERNET"/>` to `android/app/src/main/AndroidManifest.xml` before building a release APK.
4. Migrate `custombutton.dart` and `customtextfield.dart` into `lib/view/components/common/` using the shared design tokens.
5. Consider `cached_network_image` inside `app_image.dart` for persistent disk caching and `Selector` in `HomeScreen` as the number of Home sections grows.
