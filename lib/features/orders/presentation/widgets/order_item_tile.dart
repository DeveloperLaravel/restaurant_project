import 'package:flutter/material.dart';
import '../../domain/entities/order_item.dart';

class OrderItemTile extends StatelessWidget {
  const OrderItemTile({required this.item, super.key});
  final OrderItem item;

  String _money(int milli) => '${(milli / 1000).toStringAsFixed(3)} د.ل';

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text('${item.quantity}')),
      title: Text(item.productName),
      subtitle: Text(item.notes?.isNotEmpty == true ? item.notes! : _money(item.unitPriceMilli)),
      trailing: Text(_money(item.totalMilli), style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
