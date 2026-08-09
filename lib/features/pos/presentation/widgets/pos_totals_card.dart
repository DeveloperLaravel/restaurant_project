import 'package:flutter/material.dart';

import '../../domain/entities/pos_totals.dart';

class PosTotalsCard extends StatelessWidget {
  const PosTotalsCard({
    required this.totals,
    required this.money,
    super.key,
  });

  final PosTotals totals;
  final String Function(int) money;

  @override
  Widget build(BuildContext context) {
    Widget row(
      String title,
      int value, {
      bool strong = false,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: strong
                    ? const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      )
                    : null,
              ),
            ),
            Text(
              money(value),
              style: strong
                  ? const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    )
                  : const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        row('المجموع', totals.subtotalMilli),
        if (totals.discountMilli > 0)
          row('الخصم', totals.discountMilli),
        if (totals.taxMilli > 0)
          row('الضريبة', totals.taxMilli),
        const Divider(),
        row('الإجمالي', totals.totalMilli, strong: true),
        if (totals.receivedMilli > 0)
          row('المستلم', totals.receivedMilli),
        if (totals.changeMilli > 0)
          row('الباقي', totals.changeMilli),
      ],
    );
  }
}
