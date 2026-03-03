/// Custom exceptions for the application........
abstract class AppException implements Exception{
  final String message;
  final String? code;
  AppException({required this.message,this.code});

  @override
  String toString() => message;
}


/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException({required String message, String? code,}) : super(message: message, code: code);
}

/// Server-related exceptions
class ServerException extends AppException {
  final int? statusCode;
  ServerException({required String message, this.statusCode, String? code,}) : super(message: message, code: code);
}

/// Authentication-related exceptions
class AuthException extends AppException {
  AuthException({required String message, String? code,}) : super(message: message, code: code);
}

/// Validation-related exceptions
class ValidationException extends AppException {
  final Map<String, String>? errors;
  ValidationException({required String message, this.errors, String? code,}) : super(message: message, code: code);
}

/// Cache-related exceptions
class CacheException extends AppException {
  CacheException({required String message, String? code,}) : super(message: message, code: code);
}

/// Connection timeout exception
class RequestTimeoutException extends NetworkException {
  RequestTimeoutException({String message = 'Request timeout',}) : super(message: message, code: 'TIMEOUT');
}

/// No internet connection exception
class NoInternetException extends NetworkException {
  NoInternetException({String message = 'No internet connection',}) : super(message: message, code: 'NO_INTERNET');
}

/// Unknown exception
class UnknownException extends AppException {
  UnknownException({String message = 'An unexpected error occurred',}) : super(message: message, code: 'UNKNOWN');
}