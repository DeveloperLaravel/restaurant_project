class ProductSalesReportModel {
  const ProductSalesReportModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.totalMilli,
  });

  final int productId;
  final String productName;
  final int quantity;
  final int totalMilli;
}
