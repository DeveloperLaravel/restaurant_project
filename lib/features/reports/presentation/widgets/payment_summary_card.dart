import 'package:flutter/material.dart';

import '../../domain/entities/payment_report.dart';

class PaymentSummaryCard extends StatelessWidget {
  const PaymentSummaryCard({
    required this.payment,
    super.key,
  });

  final PaymentReport payment;

  String _money(int milli) =>
      '${(milli / 1000).toStringAsFixed(3)} د.ل';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'طرق الدفع',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.payments_outlined),
              title: const Text('نقدي'),
              trailing: Text(_money(payment.cashMilli)),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.credit_card_outlined),
              title: const Text('بطاقة'),
              trailing: Text(_money(payment.cardMilli)),
            ),
          ],
        ),
      ),
    );
  }
}
