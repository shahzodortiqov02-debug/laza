/// Application constants
class AppConstants {
  // API
  static const String baseUrl = 'https://api.laza.app';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;

  // Local Storage
  static const String languageKey = 'app_language';
  static const String themeKey = 'app_theme';
  static const String authTokenKey = 'auth_token';
  static const String userKey = 'user_data';

  // UI
  static const int animationDuration = 300;
  static const int snackbarDuration = 2000;

  // Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;

  // Border Radius
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;

  // Pagination
  static const int pageSize = 20;
  static const int maxPages = 100;
}
