/// Centralized constants for the Flutter Share Pro application.
///
/// This class contains all application-wide constants including
/// app information, author details, repository URLs, and default values.
class AppConstants {
  // App Information
  static const String appName = 'Flutter Share Pro';
  static const String appVersion = '0.0.3';
  static const String appDescription =
      'Advanced sharing functionality with custom share sheets and '
      'content preview';

  // Author Information
  static const String authorName = 'Dhia Bechattaoui';
  static const String authorGitHub = 'https://github.com/Dhia-Bechattaoui';

  // Repository Information
  static const String repositoryUrl =
      'https://github.com/Dhia-Bechattaoui/flutter_share_pro';

  // Default Values
  static const String defaultShareText = 'Check out Flutter Share Pro!';
  static const String defaultShareSubject = 'Flutter Share Pro';

  // Asset Paths
  static const String imagesPath = 'assets/images/';
  static const String iconsPath = 'assets/icons/';

  // API Endpoints (if any)
  static const String baseUrl = 'https://api.example.com';

  // Timeouts
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const Duration shortTimeout = Duration(seconds: 10);

  // Limits
  static const int maxFileSize = 100 * 1024 * 1024; // 100MB
  static const int maxImageSize = 10 * 1024 * 1024; // 10MB

  // Error Messages
  static const String genericErrorMessage =
      'Something went wrong. Please try again.';
  static const String networkErrorMessage =
      'Network error. Please check your connection.';
  static const String permissionErrorMessage =
      'Permission denied. Please grant the required permissions.';
}
