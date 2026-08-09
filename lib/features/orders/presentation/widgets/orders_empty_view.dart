import 'package:flutter/material.dart';

class OrdersEmptyView extends StatelessWidget {
  const OrdersEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long_outlined, size: 72, color: Colors.black26),
          SizedBox(height: 14),
          Text('لا توجد طلبات', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('ستظهر الفواتير هنا بعد إتمام المبيعات'),
        ],
      ),
    );
  }
}
