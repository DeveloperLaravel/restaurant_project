import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/report_period.dart';
import '../../domain/usecases/get_sales_report.dart';
import 'reports_event.dart';
import 'reports_state.dart';

@injectable
class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc({
    required GetSalesReport getSalesReport,
  // ignore: prefer_initializing_formals
  })  : _getSalesReport = getSalesReport,
        super(const ReportsState()) {
    on<ReportsEvent>(_onEvent);
  }

  final GetSalesReport _getSalesReport;

  Future<void> _onEvent(
    ReportsEvent event,
    Emitter<ReportsState> emit,
  ) async {
    await event.when(
      loadRequested: () => _loadPeriod(ReportPeriod.today, emit),
      refreshRequested: () => _refresh(emit),
      periodChanged: (period) => _loadPeriod(period, emit),
      dateRangeChanged: (from, to) => _loadCustom(from, to, emit),
    );
  }

  Future<void> _loadPeriod(
    ReportPeriod period,
    Emitter<ReportsState> emit,
  ) async {
    final now = DateTime.now();
    late DateTime from;
    late DateTime to;

    switch (period) {
      case ReportPeriod.today:
        from = DateTime(now.year, now.month, now.day);
        to = from.add(const Duration(days: 1));
        break;

      case ReportPeriod.yesterday:
        to = DateTime(now.year, now.month, now.day);
        from = to.subtract(const Duration(days: 1));
        break;

      case ReportPeriod.thisWeek:
        final today = DateTime(now.year, now.month, now.day);
        from = today.subtract(Duration(days: today.weekday - 1));
        to = from.add(const Duration(days: 7));
        break;

      case ReportPeriod.thisMonth:
        from = DateTime(now.year, now.month, 1);
        to = now.month == 12
            ? DateTime(now.year + 1, 1, 1)
            : DateTime(now.year, now.month + 1, 1);
        break;

      case ReportPeriod.custom:
        from = state.from ?? DateTime(now.year, now.month, now.day);
        to = state.to ?? from.add(const Duration(days: 1));
        break;
    }

    await _load(
      from: from,
      to: to,
      period: period,
      emit: emit,
    );
  }

  Future<void> _loadCustom(
    DateTime fromDate,
    DateTime toDate,
    Emitter<ReportsState> emit,
  ) async {
    final from = DateTime(
      fromDate.year,
      fromDate.month,
      fromDate.day,
    );

    final end = DateTime(
      toDate.year,
      toDate.month,
      toDate.day,
    );

    final to = end.add(const Duration(days: 1));

    await _load(
      from: from,
      to: to,
      period: ReportPeriod.custom,
      emit: emit,
    );
  }

  Future<void> _refresh(
    Emitter<ReportsState> emit,
  ) async {
    final from = state.from;
    final to = state.to;

    if (from == null || to == null) {
      await _loadPeriod(ReportPeriod.today, emit);
      return;
    }

    await _load(
      from: from,
      to: to,
      period: state.period,
      emit: emit,
    );
  }

  Future<void> _load({
    required DateTime from,
    required DateTime to,
    required ReportPeriod period,
    required Emitter<ReportsState> emit,
  }) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        period: period,
        from: from,
        to: to,
      ),
    );

    try {
      final report = await _getSalesReport(
        from: from,
        to: to,
      );

      emit(
        state.copyWith(
          isLoading: false,
          report: report,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage:
              e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }
}
