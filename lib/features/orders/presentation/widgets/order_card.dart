import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/order_type.dart';
import '../../domain/entities/payment_method.dart';
import 'order_status_chip.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.order,
    required this.onTap,
    required this.onCancel,
    required this.onDelete,
    super.key,
  });

  final Order order;
  final VoidCallback onTap;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  String _money(int milli) => '${(milli / 1000).toStringAsFixed(3)} د.ل';

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('yyyy/MM/dd - HH:mm').format(order.createdAt);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                child: Text('${order.itemsCount}'),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '#${order.invoiceNumber}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                        OrderStatusChip(status: order.status),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('${order.type.label} • ${order.paymentMethod.label} • $date'),
                    const SizedBox(height: 6),
                    Text(
                      _money(order.totalMilli),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'cancel') onCancel();
                  if (value == 'delete') onDelete();
                },
                itemBuilder: (_) => [
                  if (!order.isCancelled)
                    const PopupMenuItem(value: 'cancel', child: Text('إلغاء الطلب')),
                  const PopupMenuItem(value: 'delete', child: Text('حذف الطلب')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
