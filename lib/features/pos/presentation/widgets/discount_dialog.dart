import 'package:flutter/material.dart';

import '../../../../core/utils/money_formatter.dart';

class DiscountDialog extends StatefulWidget {
  const DiscountDialog({
    required this.currentMilli,
    super.key,
  });

  final int currentMilli;

  @override
  State<DiscountDialog> createState() =>
      _DiscountDialogState();
}

class _DiscountDialogState extends State<DiscountDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: (widget.currentMilli / 1000).toStringAsFixed(3),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('الخصم'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        decoration: const InputDecoration(
          labelText: 'قيمة الخصم',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(
              context,
              MoneyFormatter.parseToMilli(
                _controller.text,
              ),
            );
          },
          child: const Text('تطبيق'),
        ),
      ],
    );
  }
}
