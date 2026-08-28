/// Custom exception classes for better error handling
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;

  AppException({
    required this.message,
    this.code,
    this.originalException,
  });

  @override
  String toString() => 'AppException: $message ${code != null ? '(Code: $code)' : ''}';
}

class NetworkException extends AppException {
  NetworkException({required String message, String? code})
      : super(message: message, code: code ?? 'NETWORK_ERROR');
}

class ValidationException extends AppException {
  ValidationException({required String message, String? code})
      : super(message: message, code: code ?? 'VALIDATION_ERROR');
}

class AuthenticationException extends AppException {
  AuthenticationException({required String message, String? code})
      : super(message: message, code: code ?? 'AUTH_ERROR');
}

class NotFoundException extends AppException {
  NotFoundException({required String message, String? code})
      : super(message: message, code: code ?? 'NOT_FOUND');
}

class ServerException extends AppException {
  final int? statusCode;

  ServerException({
    required String message,
    this.statusCode,
    String? code,
  }) : super(message: message, code: code ?? 'SERVER_ERROR');
}
