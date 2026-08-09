import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reports_bloc.dart';
import '../bloc/reports_event.dart';
import '../bloc/reports_state.dart';
import '../widgets/payment_summary_card.dart';
import '../widgets/report_empty_view.dart';
import '../widgets/report_error_view.dart';
import '../widgets/report_period_selector.dart';
import '../widgets/report_summary_card.dart';
import '../widgets/top_products_card.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  Future<void> _pickRange(
    BuildContext context,
    ReportsState state,
  ) async {
    final now = DateTime.now();

    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
      initialDateRange:
          state.from != null && state.to != null
              ? DateTimeRange(
                  start: state.from!,
                  end: state.to!.subtract(
                    const Duration(days: 1),
                  ),
                )
              : null,
    );

    if (result == null || !context.mounted) return;

    context.read<ReportsBloc>().add(
          ReportsEvent.dateRangeChanged(
            from: result.start,
            to: result.end,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsBloc, ReportsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('التقارير'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: state.isLoading
                    ? null
                    : () {
                        context.read<ReportsBloc>().add(
                              const ReportsEvent.refreshRequested(),
                            );
                      },
                icon: const Icon(Icons.refresh),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ReportPeriodSelector(
                      period: state.period,
                      onChanged: (period) {
                        context.read<ReportsBloc>().add(
                              ReportsEvent.periodChanged(period),
                            );
                      },
                      onCustomRange: () => _pickRange(
                        context,
                        state,
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _ReportsBody(state: state),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ReportsBody extends StatelessWidget {
  const _ReportsBody({
    required this.state,
  });

  final ReportsState state;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.report == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.errorMessage != null) {
      return ReportErrorView(
        message: state.errorMessage!,
        onRetry: () {
          context.read<ReportsBloc>().add(
                const ReportsEvent.refreshRequested(),
              );
        },
      );
    }

    final report = state.report;

    if (report == null || report.isEmpty) {
      return const ReportEmptyView();
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<ReportsBloc>().add(
              const ReportsEvent.refreshRequested(),
            );
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ReportSummaryCard(report: report),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: PaymentSummaryCard(
                        payment: report.payment,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TopProductsCard(
                        products: report.topProducts,
                      ),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  PaymentSummaryCard(
                    payment: report.payment,
                  ),
                  const SizedBox(height: 16),
                  TopProductsCard(
                    products: report.topProducts,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
