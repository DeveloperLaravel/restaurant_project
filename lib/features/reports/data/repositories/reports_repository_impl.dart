import 'package:injectable/injectable.dart';

import '../../domain/entities/sales_report.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_local_data_source.dart';
import '../mappers/sales_report_mapper.dart';

@LazySingleton(as: ReportsRepository)
class ReportsRepositoryImpl implements ReportsRepository {
  const ReportsRepositoryImpl(this._localDataSource);

  final ReportsLocalDataSource _localDataSource;

  @override
  Future<SalesReport> getSalesReport({
    required DateTime from,
    required DateTime to,
  }) async {
    final model = await _localDataSource.getSalesReport(
      from: from,
      to: to,
    );
    return model.toEntity();
  }
}
