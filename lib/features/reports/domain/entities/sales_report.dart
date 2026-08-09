import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_report.dart';
import 'product_sales_report.dart';

part 'sales_report.freezed.dart';

@freezed
abstract class SalesReport with _$SalesReport {
  const SalesReport._();

  const factory SalesReport({
    required DateTime from,
    required DateTime to,
    @Default(0) int ordersCount,
    @Default(0) int subtotalMilli,
    @Default(0) int discountsMilli,
    @Default(0) int taxesMilli,
    @Default(0) int totalSalesMilli,
    @Default(PaymentReport()) PaymentReport payment,
    @Default(<ProductSalesReport>[]) List<ProductSalesReport> topProducts,
  }) = _SalesReport;

  bool get isEmpty => ordersCount == 0;

  int get averageOrderMilli =>
      ordersCount == 0 ? 0 : totalSalesMilli ~/ ordersCount;
}
