import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/report_period.dart';
import '../../domain/entities/sales_report.dart';

part 'reports_state.freezed.dart';

@freezed
abstract class ReportsState with _$ReportsState {
  const factory ReportsState({
    @Default(false) bool isLoading,
    @Default(ReportPeriod.today) ReportPeriod period,
    DateTime? from,
    DateTime? to,
    SalesReport? report,
    String? errorMessage,
  }) = _ReportsState;
}
