import 'package:flutter/material.dart';
import '../../domain/entities/order_status.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({required this.status, super.key});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        status == OrderStatus.cancelled ? Icons.cancel_outlined : Icons.check_circle_outline,
        size: 18,
      ),
      label: Text(status.label),
    );
  }
}
