import 'package:flutter/material.dart';

import '../../../../core/utils/money_formatter.dart';
import '../../../orders/domain/entities/payment_method.dart';

class PosPaymentResult {
  const PosPaymentResult({
    required this.paymentMethod,
    required this.receivedMilli,
    required this.printAfterSave,
  });

  final PaymentMethod paymentMethod;
  final int receivedMilli;
  final bool printAfterSave;
}

class PaymentDialog extends StatefulWidget {
  const PaymentDialog({
    required this.totalMilli,
    required this.printAfterSaleDefault,
    super.key,
  });

  final int totalMilli;
  final bool printAfterSaleDefault;

  @override
  State<PaymentDialog> createState() =>
      _PaymentDialogState();
}

class _PaymentDialogState extends State<PaymentDialog> {
  PaymentMethod _method = PaymentMethod.cash;

  late final TextEditingController _received;
  late bool _print;

  @override
  void initState() {
    super.initState();

    _received = TextEditingController(
      text: (widget.totalMilli / 1000).toStringAsFixed(3),
    );

    _print = widget.printAfterSaleDefault;
  }

  @override
  void dispose() {
    _received.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final received =
        _method == PaymentMethod.cash
            ? MoneyFormatter.parseToMilli(
                _received.text,
              )
            : widget.totalMilli;

    final change =
        received > widget.totalMilli
            ? received - widget.totalMilli
            : 0;

    return AlertDialog(
      title: const Text('إتمام الدفع'),
      content: SizedBox(
        width: 430,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              MoneyFormatter.format(
                widget.totalMilli,
              ),
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 18),
            SegmentedButton<PaymentMethod>(
              segments: const [
                ButtonSegment(
                  value: PaymentMethod.cash,
                  label: Text('نقدي'),
                  icon: Icon(Icons.payments_outlined),
                ),
                ButtonSegment(
                  value: PaymentMethod.card,
                  label: Text('بطاقة'),
                  icon: Icon(Icons.credit_card),
                ),
              ],
              selected: {_method},
              onSelectionChanged: (value) {
                setState(() {
                  _method = value.first;
                });
              },
            ),
            const SizedBox(height: 14),
            if (_method == PaymentMethod.cash)
              TextField(
                controller: _received,
                onChanged: (_) => setState(() {}),
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'المبلغ المستلم',
                ),
              ),
            if (_method == PaymentMethod.cash) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'الباقي: ${MoneyFormatter.format(change)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _print,
              onChanged: (value) {
                setState(() {
                  _print = value;
                });
              },
              title: const Text(
                'طباعة الفاتورة بعد الحفظ',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: () {
            if (_method == PaymentMethod.cash &&
                received < widget.totalMilli) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'المبلغ المستلم أقل من الإجمالي',
                  ),
                ),
              );
              return;
            }

            Navigator.pop(
              context,
              PosPaymentResult(
                paymentMethod: _method,
                receivedMilli: received,
                printAfterSave: _print,
              ),
            );
          },
          icon: const Icon(Icons.check_circle_outline),
          label: const Text('تأكيد'),
        ),
      ],
    );
  }
}
