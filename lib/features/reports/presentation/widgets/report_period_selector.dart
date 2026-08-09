import 'package:flutter/material.dart';

import '../../domain/entities/report_period.dart';

class ReportPeriodSelector extends StatelessWidget {
  const ReportPeriodSelector({
    required this.period,
    required this.onChanged,
    required this.onCustomRange,
    super.key,
  });

  final ReportPeriod period;
  final ValueChanged<ReportPeriod> onChanged;
  final VoidCallback onCustomRange;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: const Text('اليوم'),
          selected: period == ReportPeriod.today,
          onSelected: (_) => onChanged(ReportPeriod.today),
        ),
        ChoiceChip(
          label: const Text('أمس'),
          selected: period == ReportPeriod.yesterday,
          onSelected: (_) => onChanged(ReportPeriod.yesterday),
        ),
        ChoiceChip(
          label: const Text('هذا الأسبوع'),
          selected: period == ReportPeriod.thisWeek,
          onSelected: (_) => onChanged(ReportPeriod.thisWeek),
        ),
        ChoiceChip(
          label: const Text('هذا الشهر'),
          selected: period == ReportPeriod.thisMonth,
          onSelected: (_) => onChanged(ReportPeriod.thisMonth),
        ),
        ActionChip(
          avatar: const Icon(Icons.date_range_outlined),
          label: const Text('فترة مخصصة'),
          onPressed: onCustomRange,
        ),
      ],
    );
  }
}
