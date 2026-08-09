import 'package:flutter/material.dart';

import '../../domain/entities/category.dart';

class CategorySummary extends StatelessWidget {
  const CategorySummary({
    required this.categories,
    super.key,
  });

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    final active = categories.where((e) => e.isActive).length;
    final inactive = categories.length - active;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _SummaryChip(
          icon: Icons.category_outlined,
          label: 'الكل',
          value: categories.length,
        ),
        _SummaryChip(
          icon: Icons.check_circle_outline,
          label: 'مفعّلة',
          value: active,
        ),
        _SummaryChip(
          icon: Icons.pause_circle_outline,
          label: 'متوقفة',
          value: inactive,
        ),
      ],
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 19),
          const SizedBox(width: 7),
          Text('$label: $value'),
        ],
      ),
    );
  }
}
