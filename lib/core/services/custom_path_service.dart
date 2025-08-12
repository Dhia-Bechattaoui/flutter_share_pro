import 'package:flutter/foundation.dart';

/// Custom path service that provides WASM-compatible path functionality
/// without depending on dart:io or path_provider
class CustomPathService {
  /// Get the application documents directory path
  ///
  /// Returns a platform-appropriate path for storing application documents
  static Future<String> getApplicationDocumentsDirectory() async {
    if (kIsWeb) {
      // Web platforms don't have a traditional documents directory
      // Return a virtual path that can be used for reference
      return '/app_documents';
    }

    // For native platforms, return platform-specific paths
    if (defaultTargetPlatform == TargetPlatform.android) {
      return '/data/data/com.example.app/documents';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return '/Documents';
    } else if (defaultTargetPlatform == TargetPlatform.windows) {
      return 'C:\\Users\\User\\Documents\\AppDocuments';
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      return '/Users/User/Documents/AppDocuments';
    } else if (defaultTargetPlatform == TargetPlatform.linux) {
      return '/home/user/Documents/AppDocuments';
    }

    // Fallback for unknown platforms
    return '/documents';
  }

  /// Get the temporary directory path
  ///
  /// Returns a platform-appropriate path for temporary files
  static Future<String> getTemporaryDirectory() async {
    if (kIsWeb) {
      // Web platforms use browser's temporary storage
      return '/temp';
    }

    // For native platforms, return platform-specific temp paths
    if (defaultTargetPlatform == TargetPlatform.android) {
      return '/data/data/com.example.app/cache';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return '/tmp';
    } else if (defaultTargetPlatform == TargetPlatform.windows) {
      return 'C:\\Users\\User\\AppData\\Local\\Temp';
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      return '/tmp';
    } else if (defaultTargetPlatform == TargetPlatform.linux) {
      return '/tmp';
    }

    // Fallback for unknown platforms
    return '/tmp';
  }

  /// Get the application support directory path
  ///
  /// Returns a platform-appropriate path for application support files
  static Future<String> getApplicationSupportDirectory() async {
    if (kIsWeb) {
      // Web platforms don't have a traditional support directory
      return '/app_support';
    }

    // For native platforms, return platform-specific support paths
    if (defaultTargetPlatform == TargetPlatform.android) {
      return '/data/data/com.example.app/files';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return '/Library/Application Support';
    } else if (defaultTargetPlatform == TargetPlatform.windows) {
      return 'C:\\Users\\User\\AppData\\Roaming\\AppSupport';
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      return '/Users/User/Library/Application Support';
    } else if (defaultTargetPlatform == TargetPlatform.linux) {
      return '/home/user/.local/share';
    }

    // Fallback for unknown platforms
    return '/support';
  }

  /// Get the downloads directory path
  ///
  /// Returns a platform-appropriate path for downloads
  static Future<String> getDownloadsDirectory() async {
    if (kIsWeb) {
      // Web platforms don't have a traditional downloads directory
      return '/downloads';
    }

    // For native platforms, return platform-specific download paths
    if (defaultTargetPlatform == TargetPlatform.android) {
      return '/storage/emulated/0/Download';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return '/Downloads';
    } else if (defaultTargetPlatform == TargetPlatform.windows) {
      return 'C:\\Users\\User\\Downloads';
    } else if (defaultTargetPlatform == TargetPlatform.macOS) {
      return '/Users/User/Downloads';
    } else if (defaultTargetPlatform == TargetPlatform.linux) {
      return '/home/user/Downloads';
    }

    // Fallback for unknown platforms
    return '/downloads';
  }

  /// Check if the current platform supports file system operations
  static bool get supportsFileSystem => !kIsWeb;

  /// Get a platform-appropriate path separator
  static String get pathSeparator {
    if (defaultTargetPlatform == TargetPlatform.windows) {
      return '\\';
    }
    return '/';
  }

  /// Join path components using platform-appropriate separator
  static String joinPaths(List<String> paths) {
    if (paths.isEmpty) return '';
    if (paths.length == 1) return paths.first;

    final separator = pathSeparator;
    return paths.where((path) => path.isNotEmpty).join(separator);
  }

  /// Get the file extension from a file path
  static String getFileExtension(String filePath) {
    final lastDotIndex = filePath.lastIndexOf('.');
    if (lastDotIndex == -1 || lastDotIndex == filePath.length - 1) {
      return '';
    }
    return filePath.substring(lastDotIndex + 1);
  }

  /// Get the file name without extension from a file path
  static String getFileNameWithoutExtension(String filePath) {
    final fileName = getFileName(filePath);
    final lastDotIndex = fileName.lastIndexOf('.');
    if (lastDotIndex == -1) {
      return fileName;
    }
    return fileName.substring(0, lastDotIndex);
  }

  /// Get the file name from a file path
  static String getFileName(String filePath) {
    final separator = pathSeparator;
    final lastSeparatorIndex = filePath.lastIndexOf(separator);
    if (lastSeparatorIndex == -1) {
      return filePath;
    }
    return filePath.substring(lastSeparatorIndex + 1);
  }

  /// Get the directory path from a file path
  static String getDirectoryPath(String filePath) {
    final separator = pathSeparator;
    final lastSeparatorIndex = filePath.lastIndexOf(separator);
    if (lastSeparatorIndex == -1) {
      return '';
    }
    return filePath.substring(0, lastSeparatorIndex);
  }

  /// Check if a path is absolute
  static bool isAbsolutePath(String path) {
    if (path.isEmpty) return false;

    if (defaultTargetPlatform == TargetPlatform.windows) {
      // Windows absolute paths start with drive letter (e.g., C:\)
      return path.length >= 2 &&
          path[1] == ':' &&
          (path[2] == '\\' || path[2] == '/');
    }

    // Unix-like systems use leading slash
    return path.startsWith('/');
  }

  /// Normalize a path by removing redundant separators and resolving
  /// relative components
  static String normalizePath(String path) {
    if (path.isEmpty) return path;

    final separator = pathSeparator;
    final components = path
        .split(separator)
        .where((component) => component.isNotEmpty)
        .toList();

    final normalized = <String>[];
    for (final component in components) {
      if (component == '.') {
        // Skip current directory
        continue;
      } else if (component == '..') {
        // Go up one directory
        if (normalized.isNotEmpty) {
          normalized.removeLast();
        }
      } else {
        normalized.add(component);
      }
    }

    if (path.startsWith(separator)) {
      return separator + normalized.join(separator);
    }
    return normalized.join(separator);
  }
}
