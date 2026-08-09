import '../../domain/entities/sales_report.dart';
import 'payment_report_mapper.dart';
import 'product_sales_report_mapper.dart';
import '../models/sales_report_model.dart';

extension SalesReportModelMapper on SalesReportModel {
  SalesReport toEntity() => SalesReport(
        from: from,
        to: to,
        ordersCount: ordersCount,
        subtotalMilli: subtotalMilli,
        discountsMilli: discountsMilli,
        taxesMilli: taxesMilli,
        totalSalesMilli: totalSalesMilli,
        payment: payment.toEntity(),
        topProducts: topProducts.map((e) => e.toEntity()).toList(),
      );
}
