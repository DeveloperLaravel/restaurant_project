import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/report_period.dart';

part 'reports_event.freezed.dart';

@freezed
sealed class ReportsEvent with _$ReportsEvent {
  const factory ReportsEvent.loadRequested() = ReportsLoadRequested;
  const factory ReportsEvent.refreshRequested() = ReportsRefreshRequested;
  const factory ReportsEvent.periodChanged(ReportPeriod period) =
      ReportsPeriodChanged;
  const factory ReportsEvent.dateRangeChanged({
    required DateTime from,
    required DateTime to,
  }) = ReportsDateRangeChanged;
}
