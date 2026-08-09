class PaymentReportModel {
  const PaymentReportModel({
    this.cashMilli = 0,
    this.cardMilli = 0,
  });

  final int cashMilli;
  final int cardMilli;
}
