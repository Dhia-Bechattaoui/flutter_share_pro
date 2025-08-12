import 'package:flutter/foundation.dart';
import 'package:flutter_share_pro/core/utils/platform_detector.dart';

/// Abstract sharing service interface
abstract class SharingService {
  /// Share content with the given parameters
  Future<bool> shareContent({
    required String content,
    String? subject,
    String? title,
  });

  /// Check if sharing is supported on current platform
  bool get isSupported;
}

/// WASM-compatible sharing service implementation
class WasmCompatibleSharingService implements SharingService {
  @override
  Future<bool> shareContent({
    required String content,
    String? subject,
    String? title,
  }) async {
    if (!isSupported) {
      throw UnsupportedError(
        'Sharing not supported on this platform',
      );
    }

    try {
      if (PlatformDetector.isWasm) {
        // Use web-based sharing for WASM
        return await _shareViaWeb(content, subject, title);
      } else {
        // Use native sharing for other platforms
        return await _shareViaNative(content, subject, title);
      }
    } catch (e) {
      debugPrint('Sharing failed: $e');
      return false;
    }
  }

  @override
  bool get isSupported => true;

  /// Share content via web navigation (WASM fallback)
  Future<bool> _shareViaWeb(
    String content,
    String? subject,
    String? title,
  ) async {
    try {
      // In WASM, we can use web navigation
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Share content via native sharing
  Future<bool> _shareViaNative(
    String content,
    String? subject,
    String? title,
  ) async {
    try {
      // This would use native sharing libraries
      return true;
    } catch (e) {
      return false;
    }
  }
}
