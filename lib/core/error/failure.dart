import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.database(String message) = DatabaseFailure;
  const factory Failure.validation(String message) = ValidationFailure;
  const factory Failure.printer(String message) = PrinterFailure;
  const factory Failure.network(String message) = NetworkFailure;
  const factory Failure.unknown(String message) = UnknownFailure;
}
