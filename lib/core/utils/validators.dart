/// Utility class providing validation methods for various data types.
///
/// This class contains static methods for validating strings, URLs,
/// emails, phone numbers, file paths, and other common data formats.
class Validators {
  /// Validates if the given string is not null or empty
  static bool isNotEmpty(String? value) =>
      value != null && value.trim().isNotEmpty;

  /// Validates if the given string is a valid URL
  static bool isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;

    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }

  /// Validates if the given string is a valid email
  static bool isValidEmail(String? email) =>
      email != null &&
      email.isNotEmpty &&
      RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+').hasMatch(email);

  /// Validates if the given string is a valid phone number
  static bool isValidPhoneNumber(String? phone) =>
      phone != null &&
      phone.isNotEmpty &&
      RegExp(r'^\+?[\d\s\-\(\)]+$').hasMatch(phone);

  /// Validates if the given file path is valid
  static bool isValidFilePath(String? path) =>
      path != null &&
      path.isNotEmpty &&
      (path.contains('/') || path.contains('\\'));

  /// Validates if the given file size is within acceptable limits
  static bool isValidFileSize(int size, int maxSize) =>
      size > 0 && size <= maxSize;

  /// Validates if the given string length is within specified range
  static bool isValidLength(String? value, int minLength, int maxLength) {
    if (value == null) return false;
    return value.length >= minLength && value.length <= maxLength;
  }

  /// Validates if the given string contains only alphanumeric characters
  static bool isAlphanumeric(String? value) {
    if (value == null || value.isEmpty) return false;

    final alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');
    return alphanumericRegex.hasMatch(value);
  }

  /// Validates if the given string contains only letters
  static bool isLettersOnly(String? value) {
    if (value == null || value.isEmpty) return false;

    final lettersRegex = RegExp(r'^[a-zA-Z\s]+$');
    return lettersRegex.hasMatch(value);
  }

  /// Validates if the given string contains only numbers
  static bool isNumbersOnly(String? value) {
    if (value == null || value.isEmpty) return false;

    final numbersRegex = RegExp(r'^[0-9]+$');
    return numbersRegex.hasMatch(value);
  }
}
