import '../models/sales_report_model.dart';

abstract class ReportsLocalDataSource {
  Future<SalesReportModel> getSalesReport({
    required DateTime from,
    required DateTime to,
  });
}
