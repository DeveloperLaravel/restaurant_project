import 'package:injectable/injectable.dart';

import '../entities/sales_report.dart';
import 'get_sales_report.dart';

@lazySingleton
class GetTodaySalesReport {
  const GetTodaySalesReport(this._getSalesReport);

  final GetSalesReport _getSalesReport;

  Future<SalesReport> call() {
    final now = DateTime.now();
    final from = DateTime(now.year, now.month, now.day);
    final to = from.add(const Duration(days: 1));

    return _getSalesReport(
      from: from,
      to: to,
    );
  }
}
