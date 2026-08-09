import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/order_type.dart';
import '../../domain/entities/payment_method.dart';
import '../widgets/order_item_tile.dart';
import '../widgets/order_status_chip.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({required this.order, super.key});
  final Order order;

  String _money(int milli) => '${(milli / 1000).toStringAsFixed(3)} د.ل';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('فاتورة #${order.invoiceNumber}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 24,
                runSpacing: 12,
                children: [
                  OrderStatusChip(status: order.status),
                  Text('النوع: ${order.type.label}'),
                  Text('الدفع: ${order.paymentMethod.label}'),
                  Text('التاريخ: ${DateFormat('yyyy/MM/dd HH:mm').format(order.createdAt)}'),
                  if (order.customerName?.isNotEmpty == true) Text('العميل: ${order.customerName}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: order.items.map((e) => OrderItemTile(item: e)).toList(),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _row('المجموع', _money(order.subtotalMilli)),
                  _row('الخصم', _money(order.discountMilli)),
                  _row('الضريبة', _money(order.taxMilli)),
                  const Divider(),
                  _row('الإجمالي', _money(order.totalMilli), bold: true),
                  _row('المستلم', _money(order.receivedMilli)),
                  _row('الباقي', _money(order.changeMilli)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String title, String value, {bool bold = false}) {
    final style = bold ? const TextStyle(fontWeight: FontWeight.bold, fontSize: 18) : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [Expanded(child: Text(title, style: style)), Text(value, style: style)]),
    );
  }
}
