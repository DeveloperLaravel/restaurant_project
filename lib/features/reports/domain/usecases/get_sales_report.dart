import 'package:injectable/injectable.dart';

import '../entities/sales_report.dart';
import '../repositories/reports_repository.dart';

@lazySingleton
class GetSalesReport {
  const GetSalesReport(this._repository);

  final ReportsRepository _repository;

  Future<SalesReport> call({
    required DateTime from,
    required DateTime to,
  }) {
    return _repository.getSalesReport(
      from: from,
      to: to,
    );
  }
}
