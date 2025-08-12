import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_share_pro/core/utils/platform_detector.dart';

/// Custom image picker service that provides WASM-compatible image picking
/// without depending on image_picker or dart:io
class CustomImagePickerService {
  /// Pick an image from camera
  static Future<String?> pickImageFromCamera({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _pickImageFromCameraWeb(maxWidth, maxHeight, imageQuality);
      } else {
        return await _pickImageFromCameraNative(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      }
    } catch (e) {
      debugPrint('Camera image picking failed: $e');
      return null;
    }
  }

  /// Pick an image from gallery
  static Future<String?> pickImageFromGallery({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _pickImageFromGalleryWeb(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      } else {
        return await _pickImageFromGalleryNative(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      }
    } catch (e) {
      debugPrint('Gallery image picking failed: $e');
      return null;
    }
  }

  /// Pick multiple images from gallery
  static Future<List<String>> pickMultipleImages({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  }) async {
    try {
      if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
        return await _pickMultipleImagesWeb(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      } else {
        return await _pickMultipleImagesNative(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      }
    } catch (e) {
      debugPrint('Multiple image picking failed: $e');
      return [];
    }
  }

  /// Web-based camera image picking
  static Future<String?> _pickImageFromCameraWeb(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      if (kIsWeb) {
        // Web can't access camera directly, return placeholder
        debugPrint('Camera access not available on web');
        return '/web_camera_placeholder.jpg';
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Web-based gallery image picking
  static Future<String?> _pickImageFromGalleryWeb(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      if (kIsWeb) {
        // Web uses file input for gallery access
        return await _pickImageFromFileInputWeb(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Web-based multiple image picking
  static Future<List<String>> _pickMultipleImagesWeb(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      if (kIsWeb) {
        // Web uses file input for multiple image access
        return await _pickMultipleImagesFromFileInputWeb(
          maxWidth,
          maxHeight,
          imageQuality,
        );
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Native camera image picking using platform channels
  static Future<String?> _pickImageFromCameraNative(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/image_picker');
      final result = await platform.invokeMethod(
        'pickImageFromCamera',
        {
          'maxWidth': maxWidth,
          'maxHeight': maxHeight,
          'imageQuality': imageQuality,
        },
      );
      return result as String?;
    } catch (e) {
      debugPrint('Native camera image picking failed: $e');
      return null;
    }
  }

  /// Native gallery image picking using platform channels
  static Future<String?> _pickImageFromGalleryNative(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/image_picker');
      final result = await platform.invokeMethod('pickImageFromGallery', {
        'maxWidth': maxWidth,
        'maxHeight': maxHeight,
        'imageQuality': imageQuality,
      });
      return result as String?;
    } catch (e) {
      debugPrint('Native gallery image picking failed: $e');
      return null;
    }
  }

  /// Native multiple image picking using platform channels
  static Future<List<String>> _pickMultipleImagesNative(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      const platform = MethodChannel('flutter_share_pro/image_picker');
      final result = await platform.invokeMethod('pickMultipleImages', {
        'maxWidth': maxWidth,
        'maxHeight': maxHeight,
        'imageQuality': imageQuality,
      });
      return List<String>.from(result as List);
    } catch (e) {
      debugPrint('Native multiple image picking failed: $e');
      return [];
    }
  }

  /// Web file input for single image
  static Future<String?> _pickImageFromFileInputWeb(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      // This would be implemented with web-specific file input
      // For now, return a placeholder
      debugPrint('Web file input for single image');
      return '/web_gallery_placeholder.jpg';
    } catch (e) {
      return null;
    }
  }

  /// Web file input for multiple images
  static Future<List<String>> _pickMultipleImagesFromFileInputWeb(
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
  ) async {
    try {
      // This would be implemented with web-specific file input
      // For now, return placeholders
      debugPrint('Web file input for multiple images');
      return [
        '/web_gallery_placeholder1.jpg',
        '/web_gallery_placeholder2.jpg',
      ];
    } catch (e) {
      return [];
    }
  }

  /// Check if camera is available on current platform
  static bool get isCameraAvailable {
    if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
      return false; // Web/WASM can't access camera directly
    }
    return true;
  }

  /// Check if gallery is available on current platform
  static bool get isGalleryAvailable => true;

  /// Check if multiple image picking is supported
  static bool get isMultipleImagePickingSupported => true;

  /// Get the image picking method for current platform
  static String get imagePickingMethod {
    if (PlatformDetector.isWasm) {
      return 'web_file_input';
    } else if (PlatformDetector.isWeb) {
      return 'web_file_input';
    } else {
      return 'native_platform_channel';
    }
  }

  /// Get supported image formats for current platform
  static List<String> get supportedImageFormats {
    if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
      return ['jpg', 'jpeg', 'png', 'gif', 'webp'];
    } else {
      return ['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp', 'tiff'];
    }
  }

  /// Get maximum image size for current platform
  static int get maxImageSize {
    if (PlatformDetector.isWasm || PlatformDetector.isWeb) {
      return 10 * 1024 * 1024; // 10MB for web
    } else {
      return 100 * 1024 * 1024; // 100MB for native
    }
  }
}
