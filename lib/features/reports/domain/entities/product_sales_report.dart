import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_sales_report.freezed.dart';

@freezed
abstract class ProductSalesReport with _$ProductSalesReport {
  const factory ProductSalesReport({
    required int productId,
    required String productName,
    @Default(0) int quantity,
    @Default(0) int totalMilli,
  }) = _ProductSalesReport;
}
