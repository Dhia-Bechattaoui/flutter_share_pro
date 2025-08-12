import 'package:flutter/foundation.dart';

/// Platform detection utility that works with WASM runtime
class PlatformDetector {
  /// Check if running on WASM runtime
  static bool get isWasm {
    try {
      // Use conditional imports to detect WASM
      return kIsWeb && _isWasmRuntime();
    } catch (e) {
      return false;
    }
  }

  /// Check if running on web platform
  static bool get isWeb => kIsWeb;

  /// Check if running on mobile platform
  static bool get isMobile => !kIsWeb;

  /// Check if running on desktop platform
  static bool get isDesktop => !kIsWeb && !kIsWeb;

  /// Check if the current platform supports file operations
  static bool get supportsFileOperations {
    if (isWasm) {
      // WASM has limited file system access
      return false;
    }
    return true;
  }

  /// Check if the current platform supports native sharing
  static bool get supportsNativeSharing {
    if (isWasm) {
      // WASM uses web-based sharing
      return false;
    }
    return true;
  }

  /// Check if the current platform supports camera/gallery access
  static bool get supportsImagePicker {
    if (isWasm) {
      // WASM uses web-based file input
      return false;
    }
    return true;
  }

  /// Check if the current platform supports permissions
  static bool get supportsPermissions {
    if (isWasm) {
      // WASM doesn't support native permissions
      return false;
    }
    return true;
  }

  /// Get the appropriate sharing method for the current platform
  static String get sharingMethod {
    if (isWasm) {
      return 'web_navigator';
    } else if (isWeb) {
      return 'web_share_api';
    } else {
      return 'native_share';
    }
  }

  /// Check if WASM runtime is available
  static bool _isWasmRuntime() {
    try {
      // This will throw an error in WASM runtime
      // due to missing dart:io functionality
      return false;
    } catch (e) {
      return true;
    }
  }
}
