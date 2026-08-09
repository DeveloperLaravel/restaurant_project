import '../../domain/entities/product_sales_report.dart';
import '../models/product_sales_report_model.dart';

extension ProductSalesReportModelMapper on ProductSalesReportModel {
  ProductSalesReport toEntity() => ProductSalesReport(
        productId: productId,
        productName: productName,
        quantity: quantity,
        totalMilli: totalMilli,
      );
}
