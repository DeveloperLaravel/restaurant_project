sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class DatabaseException extends AppException {
  const DatabaseException(super.message);
}

final class PrinterException extends AppException {
  const PrinterException(super.message);
}

final class ValidationException extends AppException {
  const ValidationException(super.message);
}

final class NetworkException extends AppException {
  const NetworkException(super.message);
}

final class CacheException extends AppException {
  const CacheException(super.message);
}

final class UnknownException extends AppException {
  const UnknownException(super.message);
}
