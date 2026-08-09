import '../entities/sales_report.dart';

abstract class ReportsRepository {
  Future<SalesReport> getSalesReport({
    required DateTime from,
    required DateTime to,
  });
}
