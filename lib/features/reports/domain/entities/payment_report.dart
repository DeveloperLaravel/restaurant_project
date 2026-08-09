import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_report.freezed.dart';

@freezed
abstract class PaymentReport with _$PaymentReport {
  const PaymentReport._();

  const factory PaymentReport({
    @Default(0) int cashMilli,
    @Default(0) int cardMilli,
  }) = _PaymentReport;

  int get totalMilli => cashMilli + cardMilli;
}
