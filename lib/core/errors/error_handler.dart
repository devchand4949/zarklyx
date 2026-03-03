import 'package:jarkly/core/errors/exception.dart';

class ErrorHandler {
  ErrorHandler._();

  /// Get user-friendly error message
  static String getErrorMessage(Object error) {
    if (error is NetworkException) {
      if (error is NoInternetException) {
        return 'No internet connection. Please check your network.';
      } else if (error is RequestTimeoutException) {
        return 'Request timeout. Please try again.';
      }
      return error.message;
    } else if (error is AuthException) {
      return error.message;
    } else if (error is ValidationException) {
      return error.message;
    } else if (error is ServerException) {
      //  ALWAYS show backend message if available
      if (error.message.isNotEmpty) {
        return error.message;
      }
      // fallback only if message missing
      if (error.statusCode == 500) {
        return 'Server error. Please try again later.';
      } else if (error.statusCode == 404) {
        return 'Resource not found.';
      }
      return error.message;
    }
    if (error is AppException) {
      return error.message;
    }

    return 'An unexpected error occurred';
  }


  /// Show error snackbar
  // static void showError(dynamic error) {
  //   final message = getErrorMessage(error);
  //   Get.snackbar(
  //     'Error',
  //     message,
  //     snackPosition: SnackPosition.BOTTOM,
  //     backgroundColor: Colors.red,
  //     colorText: Colors.white,
  //     duration: const Duration(seconds: 4),
  //     margin: const EdgeInsets.all(16),
  //   );
  // }


}