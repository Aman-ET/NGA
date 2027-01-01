/// Single source of truth for static, reusable UI strings across the app.
///
/// Dynamic/API-driven values (such as product names, prices, discounts, and
/// runtime user names) stay in models/ViewModels — only static UI copy lives
/// here.
class AppStrings {
  AppStrings._();

  // App / Brand
  static const String appName = 'NGA';

  // Common Actions & States
  static const String welcomeBack = 'Welcome Back';
  static const String viewAll = 'View all';
  static const String more = 'More';
  static const String retry = 'Retry';
  static const String noItemsAvailable = 'No items available';
  static const String productsLoadError =
      'Could not load products. Please try again.';

  // Accessibility Labels
  static const String decreaseQuantity = 'Decrease quantity';
  static const String increaseQuantity = 'Increase quantity';

  // Home Screen
  static const String defaultUserName = 'Cameron Williamson';
  static const String bestDealsTitle = 'Best Deals';
  static const String bestDealsEmoji = '🔥';
  static const String freshFromFarmTitle = 'Fresh from Farm';
  static const String freshFromFarmEmoji = '💗';

  // Login Screen
  static const String loginToContinue = 'Login to Continue';
  static const String mobileNumberHint = 'Mobile Number';
  static const String mobileNumberEmptyError = 'Enter mobile number';
  static const String mobileNumberInvalidError = 'Enter valid mobile number';
  static const String passwordHint = 'Password';
  static const String passwordEmptyError = 'Enter password';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginButton = 'Login';
  static const String orSeparator = 'OR';
  static const String newUserPrompt = 'New User?';
  static const String createAccount = 'Create Account';

  // Bottom Navigation
  static const String navHome = 'Home';
  static const String navCategories = 'Categories';
  static const String navMarketplace = 'Marketplace';
  static const String navBooking = 'Booking';
  static const String navProfile = 'Profile';
  static const String comingSoon = 'Coming soon';
}
