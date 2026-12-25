# NGA Architecture & Changes

This document tracks **what changed**, **why it changed**, and **how the project structure connects together** as a production-ready MVVM Flutter codebase.

---

## 1. Current Project Structure

```text
lib/
├── main.dart                                # App entry point, MultiProvider + AppTheme
├── core/
│   ├── theme/                               # Single source of truth for design tokens
│   │   ├── app_colors.dart                  # Brand, surface, text, border, badge & status colors
│   │   ├── app_spacing.dart                 # AppSpacing, AppRadius, AppSizes
│   │   ├── app_text_styles.dart             # Typography styles referencing AppColors
│   │   └── app_theme.dart                   # Material 3 ThemeData built from tokens
│   └── utils/
│       └── currency_formatter.dart          # Single source of truth for price formatting ($ / ₹)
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
    │   │   └── loginscreen.dart
    │   └── home/
    │       └── home_screen.dart             # Pure StatelessWidget reading HomeViewModel
    └── widgets/
        ├── custombutton.dart
        ├── customtextfield.dart
        └── home/
            └── home_header.dart
```

---

## 2. How Everything Connects (Live MVVM)

```mermaid
flowchart TD
    subgraph Core["core/ (Design Tokens & Utils)"]
        C["AppColors"]
        S["AppSpacing / AppRadius / AppSizes"]
        T["AppTextStyles"]
        TH["AppTheme.lightTheme"]
        CF["CurrencyFormatter"]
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
    C --> HH
    S --> HH
    T --> HH
```

### Dependency Rules
* **`core/`** depends on nothing in `lib/`. Change any color, spacing, radius, text style, or currency symbol here once and it updates everywhere.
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

## 4. Changes Made in Step 2 (Complete MVVM Wiring)

| File | Action | What Changed & Why |
| :--- | :--- | :--- |
| `lib/core/utils/currency_formatter.dart` | Created | Centralized price formatting (`defaultSymbol = '\$'`); switch to `'₹'` in one line later. |
| `lib/viewmodels/home_viewmodel.dart` | Created | `ChangeNotifier` fetching `getBestDeals()` and `getFarmProducts()` in parallel via `Future.wait`, owning `quantities`, `totalCartItems`, `isLoading`, `errorMessage`, `retry()`, and `_isDisposed` safety. |
| `lib/main.dart` | Updated | Added `MultiProvider` with `ChangeNotifierProvider<HomeViewModel>` and injectable `ProductRepository` parameter on `MyApp` for easy API swapping & testing. |
| `lib/view/screens/home/home_screen.dart` | Updated | Removed all hardcoded `_demoBestDeals`, `_demoFarmProducts`, `_quantities`, `_formatPrice`, and `setState`. Now a pure `StatelessWidget` with `RefreshIndicator` reading `context.watch<HomeViewModel>()`. |
| `lib/view/components/common/product_carousel_section.dart` | Updated | Preserves existing items on screen during pull-to-refresh (`isLoading && products.isEmpty` and `errorMessage != null && products.isEmpty`). |
| `test/core/utils/currency_formatter_test.dart` | Created | Verifies default, custom symbol/decimals, and negative formatting. |
| `test/viewmodels/home_viewmodel_test.dart` | Created | Verifies parallel fetch, error/retry recovery, quantity clamping/removal, duplicate-notify guard, and dispose safety. |
| `test/widget_test.dart` | Updated | Pumps `MyApp`, waits for async ViewModel load, and verifies interactive `+` updates UI state. |

---

## 5. How to Reuse & Extend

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

### Change Brand Color, Font, Spacing, or Currency Everywhere
* **Colors:** [app_colors.dart](../lib/core/theme/app_colors.dart)
* **Typography:** [app_text_styles.dart](../lib/core/theme/app_text_styles.dart)
* **Spacing / Radii / Sizes:** [app_spacing.dart](../lib/core/theme/app_spacing.dart)
* **Currency symbol (`$` / `₹`):** [currency_formatter.dart](../lib/core/utils/currency_formatter.dart)

---

## 6. Next Steps (Step 3+)
1. Build remaining Home screen sections as separate reusable components: Location Bar, Search Bar, Store/Farmer Toggle, Promo Banner, Quick Filter Chips, Popular Categories 2×2 Grid, and Bottom Navigation Bar.
2. Add routing/navigation connecting `LoginScreen` ↔ `HomeScreen` and an `AuthViewModel`.
3. Add real PNG assets under `assets/images/` (and uncomment `assets:` in `pubspec.yaml`), or return real API `imageUrl`s from `ApiProductRepository`.
4. Migrate `custombutton.dart` and `customtextfield.dart` into `lib/view/components/common/` using the shared design tokens.
