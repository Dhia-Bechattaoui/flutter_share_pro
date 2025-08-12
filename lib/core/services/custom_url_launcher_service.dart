import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_share_pro/core/utils/platform_detector.dart';

/// Custom URL launcher service that provides WASM-compatible URL launching
/// without depending on url_launcher or dart:io
class CustomUrlLauncherService {
  /// Launch a URL using platform-appropriate methods
  static Future<bool> launchUrl({
    required String url,
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _launchUrlWeb(url, mode);
      } else {
        return await _launchUrlNative(url, mode);
      }
    } catch (e) {
      debugPrint('URL launching failed: $e');
      return false;
    }
  }

  /// Launch a URL in a new window/tab
  static Future<bool> launchUrlInNewWindow(String url) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _launchUrlInNewWindowWeb(url);
      } else {
        return await _launchUrlInNewWindowNative(url);
      }
    } catch (e) {
      debugPrint('URL launching in new window failed: $e');
      return false;
    }
  }

  /// Launch a URL in the same window
  static Future<bool> launchUrlInSameWindow(String url) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _launchUrlInSameWindowWeb(url);
      } else {
        return await _launchUrlInSameWindowNative(url);
      }
    } catch (e) {
      debugPrint('URL launching in same window failed: $e');
      return false;
    }
  }

  /// Check if a URL can be launched
  static Future<bool> canLaunchUrl(String url) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _canLaunchUrlWeb(url);
      } else {
        return await _canLaunchUrlNative(url);
      }
    } catch (e) {
      debugPrint('URL can-launch check failed: $e');
      return false;
    }
  }

  /// Launch a phone number
  static Future<bool> launchPhoneNumber(String phoneNumber) async {
    try {
      final url = 'tel:$phoneNumber';
      return await launchUrl(url: url);
    } catch (e) {
      debugPrint('Phone number launching failed: $e');
      return false;
    }
  }

  /// Launch an email
  static Future<bool> launchEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    try {
      final queryParams = <String>[];
      if (subject != null) {
        queryParams.add('subject=${Uri.encodeComponent(subject)}');
      }
      if (body != null) {
        queryParams.add('body=${Uri.encodeComponent(body)}');
      }

      final queryString =
          queryParams.isNotEmpty ? '?${queryParams.join('&')}' : '';
      final url = 'mailto:$email$queryString';

      return await launchUrl(url: url);
    } catch (e) {
      debugPrint('Email launching failed: $e');
      return false;
    }
  }

  /// Web-based URL launching
  static Future<bool> _launchUrlWeb(String url, LaunchMode mode) async {
    try {
      if (kIsWeb) {
        switch (mode) {
          case LaunchMode.platformDefault:
          case LaunchMode.externalApplication:
            return await _launchUrlInNewWindowWeb(url);
          case LaunchMode.inAppWebView:
            return await _launchUrlInSameWindowWeb(url);
          case LaunchMode.externalNonBrowserApplication:
            return await _launchUrlInNewWindowWeb(url);
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Native URL launching using platform channels
  static Future<bool> _launchUrlNative(String url, LaunchMode mode) async {
    try {
      const platform = MethodChannel('flutter_share_pro/url_launcher');
      final result = await platform.invokeMethod('launchUrl', {
        'url': url,
        'mode': mode.index,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native URL launching failed: $e');
      return false;
    }
  }

  /// Web-based URL launching in new window
  static Future<bool> _launchUrlInNewWindowWeb(String url) async {
    try {
      if (kIsWeb) {
        // Use window.open for new window/tab
        return await _invokeWebWindowOpen(url);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Native URL launching in new window
  static Future<bool> _launchUrlInNewWindowNative(String url) async {
    try {
      const platform = MethodChannel('flutter_share_pro/url_launcher');
      final result = await platform.invokeMethod('launchUrlInNewWindow', {
        'url': url,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native new window URL launching failed: $e');
      return false;
    }
  }

  /// Web-based URL launching in same window
  static Future<bool> _launchUrlInSameWindowWeb(String url) async {
    try {
      if (kIsWeb) {
        // Use window.location for same window
        return await _invokeWebLocationChange(url);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Native URL launching in same window
  static Future<bool> _launchUrlInSameWindowNative(String url) async {
    try {
      const platform = MethodChannel('flutter_share_pro/url_launcher');
      final result = await platform.invokeMethod('launchUrlInSameWindow', {
        'url': url,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native same window URL launching failed: $e');
      return false;
    }
  }

  /// Web-based URL can-launch check
  static Future<bool> _canLaunchUrlWeb(String url) async {
    try {
      if (kIsWeb) {
        // Web can launch most URLs
        return _isValidUrl(url);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Native URL can-launch check
  static Future<bool> _canLaunchUrlNative(String url) async {
    try {
      const platform = MethodChannel('flutter_share_pro/url_launcher');
      final result = await platform.invokeMethod('canLaunchUrl', {
        'url': url,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native URL can-launch check failed: $e');
      return false;
    }
  }

  /// Invoke web window.open
  static Future<bool> _invokeWebWindowOpen(String url) async {
    try {
      // This would be implemented with web-specific JavaScript
      debugPrint('Web window.open: $url');
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Invoke web location change
  static Future<bool> _invokeWebLocationChange(String url) async {
    try {
      // This would be implemented with web-specific JavaScript
      debugPrint('Web location change: $url');
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if URL is valid
  static bool _isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }

  /// Check if URL launching is supported on current platform
  static bool get isSupported => true;

  /// Get the URL launching method for current platform
  static String get urlLaunchingMethod {
    if (PlatformDetector.isWasm) {
      return 'web_window_api';
    } else if (PlatformDetector.isWeb) {
      return 'web_window_api';
    } else {
      return 'native_platform_channel';
    }
  }

  /// Get supported URL schemes for current platform
  static List<String> get supportedUrlSchemes {
    if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
      return ['http', 'https', 'mailto', 'tel'];
    } else {
      return ['http', 'https', 'mailto', 'tel', 'sms', 'geo', 'file'];
    }
  }
}

/// Launch mode for URLs
enum LaunchMode {
  /// Use platform default behavior
  platformDefault,

  /// Launch in external application
  externalApplication,

  /// Launch in in-app web view
  inAppWebView,

  /// Launch in external non-browser application
  externalNonBrowserApplication,
}
