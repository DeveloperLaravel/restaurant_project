import '../../domain/entities/payment_report.dart';
import '../models/payment_report_model.dart';

extension PaymentReportModelMapper on PaymentReportModel {
  PaymentReport toEntity() => PaymentReport(
        cashMilli: cashMilli,
        cardMilli: cardMilli,
      );
}
