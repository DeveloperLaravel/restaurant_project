import 'payment_report_model.dart';
import 'product_sales_report_model.dart';

class SalesReportModel {
  const SalesReportModel({
    required this.from,
    required this.to,
    required this.ordersCount,
    required this.subtotalMilli,
    required this.discountsMilli,
    required this.taxesMilli,
    required this.totalSalesMilli,
    required this.payment,
    required this.topProducts,
  });

  final DateTime from;
  final DateTime to;
  final int ordersCount;
  final int subtotalMilli;
  final int discountsMilli;
  final int taxesMilli;
  final int totalSalesMilli;
  final PaymentReportModel payment;
  final List<ProductSalesReportModel> topProducts;
}
