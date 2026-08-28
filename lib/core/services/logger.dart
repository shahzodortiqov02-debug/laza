import 'package:flutter/foundation.dart';

/// Logger service for debugging and monitoring
class AppLogger {
  static const String _tag = 'LazaApp';

  /// Log info messages
  static void info(String message, [dynamic error]) {
    if (kDebugMode) {
      print('[$_tag] INFO: $message ${error != null ? '\nError: $error' : ''}');
    }
  }

  /// Log debug messages
  static void debug(String message, [dynamic error]) {
    if (kDebugMode) {
      print('[$_tag] DEBUG: $message ${error != null ? '\nError: $error' : ''}');
    }
  }

  /// Log warning messages
  static void warning(String message, [dynamic error]) {
    if (kDebugMode) {
      print('[$_tag] WARNING: $message ${error != null ? '\nError: $error' : ''}');
    }
  }

  /// Log error messages
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('[$_tag] ERROR: $message');
      if (error != null) print('Error Details: $error');
      if (stackTrace != null) print('StackTrace: $stackTrace');
    }
  }

  /// Log API calls
  static void api(String method, String endpoint, [dynamic response]) {
    if (kDebugMode) {
      print('[$_tag] API: $method $endpoint');
      if (response != null) print('Response: $response');
    }
  }
}
