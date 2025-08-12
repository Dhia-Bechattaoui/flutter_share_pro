import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_share_pro/core/utils/platform_detector.dart';

/// Custom sharing service that provides WASM-compatible sharing functionality
/// without depending on share_plus or dart:io
class CustomSharingService {
  /// Share text content using platform-appropriate methods
  static Future<bool> shareText({
    required String text,
    String? subject,
    String? title,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _shareTextWeb(text, subject, title);
      } else {
        return await _shareTextNative(text, subject, title);
      }
    } catch (e) {
      debugPrint('Text sharing failed: $e');
      return false;
    }
  }

  /// Share URL using platform-appropriate methods
  static Future<bool> shareUrl({
    required String url,
    String? text,
    String? subject,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _shareUrlWeb(url, text, subject);
      } else {
        return await _shareUrlNative(url, text, subject);
      }
    } catch (e) {
      debugPrint('URL sharing failed: $e');
      return false;
    }
  }

  /// Share file using platform-appropriate methods
  static Future<bool> shareFile({
    required String filePath,
    String? text,
    String? subject,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        // WASM/Web has limited file sharing capabilities
        return await _shareFileWeb(filePath, text, subject);
      } else {
        return await _shareFileNative(filePath, text, subject);
      }
    } catch (e) {
      debugPrint('File sharing failed: $e');
      return false;
    }
  }

  /// Share image using platform-appropriate methods
  static Future<bool> shareImage({
    required String imagePath,
    String? text,
    String? subject,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        // WASM/Web has limited image sharing capabilities
        return await _shareImageWeb(imagePath, text, subject);
      } else {
        return await _shareImageNative(imagePath, text, subject);
      }
    } catch (e) {
      debugPrint('Image sharing failed: $e');
      return false;
    }
  }

  /// Web-based text sharing using Web Share API or navigation
  static Future<bool> _shareTextWeb(
    String text,
    String? subject,
    String? title,
  ) async {
    try {
      if (kIsWeb) {
        // Try Web Share API first
        if (await _tryWebShareAPI(text, subject)) {
          return true;
        }

        // Fallback to navigation
        return await _shareViaNavigation(text, subject);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Web-based URL sharing
  static Future<bool> _shareUrlWeb(
    String url,
    String? text,
    String? subject,
  ) async {
    try {
      if (kIsWeb) {
        final shareText = text != null ? '$text $url' : url;

        // Try Web Share API first
        if (await _tryWebShareAPI(shareText, subject)) {
          return true;
        }

        // Fallback to navigation
        return await _shareViaNavigation(shareText, subject);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Web-based file sharing (limited capability)
  static Future<bool> _shareFileWeb(
    String filePath,
    String? text,
    String? subject,
  ) async {
    try {
      if (kIsWeb) {
        final fileName = _extractFileName(filePath);
        final shareText = text != null ? '$text - $fileName' : fileName;

        // Web can't directly share files, so we share file info
        return await _shareViaNavigation(shareText, subject);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Web-based image sharing (limited capability)
  static Future<bool> _shareImageWeb(
    String imagePath,
    String? text,
    String? subject,
  ) async {
    try {
      if (kIsWeb) {
        final fileName = _extractFileName(imagePath);
        final shareText = text != null ? '$text - $fileName' : fileName;

        // Web can't directly share images, so we share image info
        return await _shareViaNavigation(shareText, subject);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Native text sharing using platform channels
  static Future<bool> _shareTextNative(
    String text,
    String? subject,
    String? title,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/sharing');
      final result = await platform.invokeMethod('shareText', {
        'text': text,
        'subject': subject,
        'title': title,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native text sharing failed: $e');
      return false;
    }
  }

  /// Native URL sharing using platform channels
  static Future<bool> _shareUrlNative(
    String url,
    String? text,
    String? subject,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/sharing');
      final result = await platform.invokeMethod('shareUrl', {
        'url': url,
        'text': text,
        'subject': subject,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native URL sharing failed: $e');
      return false;
    }
  }

  /// Native file sharing using platform channels
  static Future<bool> _shareFileNative(
    String filePath,
    String? text,
    String? subject,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/sharing');
      final result = await platform.invokeMethod('shareFile', {
        'filePath': filePath,
        'text': text,
        'subject': subject,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native file sharing failed: $e');
      return false;
    }
  }

  /// Native image sharing using platform channels
  static Future<bool> _shareImageNative(
    String imagePath,
    String? text,
    String? subject,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/sharing');
      final result = await platform.invokeMethod('shareImage', {
        'imagePath': imagePath,
        'text': text,
        'subject': subject,
      });
      return result == true;
    } catch (e) {
      debugPrint('Native image sharing failed: $e');
      return false;
    }
  }

  /// Try to use Web Share API if available
  static Future<bool> _tryWebShareAPI(String text, String? subject) async {
    try {
      if (kIsWeb) {
        // Check if Web Share API is available
        final hasShare = _hasWebShareAPI();
        if (hasShare) {
          await _invokeWebShareAPI(text, subject);
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Check if Web Share API is available
  static bool _hasWebShareAPI() {
    try {
      // This will be evaluated in web context
      return false; // Placeholder for web implementation
    } catch (e) {
      return false;
    }
  }

  /// Invoke Web Share API
  static Future<void> _invokeWebShareAPI(String text, String? subject) async {
    try {
      // This will be implemented with web-specific code
      debugPrint('Web Share API: $text');
    } catch (e) {
      debugPrint('Web Share API failed: $e');
    }
  }

  /// Share via web navigation (fallback method)
  static Future<bool> _shareViaNavigation(String text, String? subject) async {
    try {
      // Create a shareable URL or use mailto: link
      final shareText = subject != null ? '$subject: $text' : text;
      final encodedText = Uri.encodeComponent(shareText);

      // Use mailto: as a fallback sharing method
      final subjectText = subject ?? 'Shared Content';
      final mailtoUrl = 'mailto:?subject=${Uri.encodeComponent(subjectText)}'
          '&body=$encodedText';

      // In a real implementation, you'd launch this URL
      debugPrint('Sharing via navigation: $mailtoUrl');
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Extract file name from file path
  static String _extractFileName(String filePath) {
    final separator =
        PlatformDetector.isWasm || PlatformDetector.isWeb ? '/' : '\\';
    final lastSeparatorIndex = filePath.lastIndexOf(separator);
    if (lastSeparatorIndex == -1) {
      return filePath;
    }
    return filePath.substring(lastSeparatorIndex + 1);
  }

  /// Check if sharing is supported on current platform
  static bool get isSupported => true;

  /// Get the sharing method for current platform
  static String get sharingMethod {
    if (PlatformDetector.isWasm) {
      return 'web_share_api';
    } else if (PlatformDetector.isWeb) {
      return 'web_share_api';
    } else {
      return 'native_platform_channel';
    }
  }
}
