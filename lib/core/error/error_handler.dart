import 'exceptions.dart';

class ErrorHandler {
  const ErrorHandler._();

  static String message(Object error) {
    if (error is AppException) return error.message;

    final text = error.toString();
    return text.replaceFirst('Exception: ', '');
  }
}
