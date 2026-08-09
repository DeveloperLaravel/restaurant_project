import 'package:flutter/material.dart';

import '../../domain/entities/product_sales_report.dart';

class TopProductsCard extends StatelessWidget {
  const TopProductsCard({
    required this.products,
    super.key,
  });

  final List<ProductSalesReport> products;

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
              'الأكثر مبيعًا',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            if (products.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text('لا توجد بيانات منتجات'),
                ),
              )
            else
              ...products.asMap().entries.map(
                (entry) {
                  final index = entry.key;
                  final product = entry.value;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text(product.productName),
                    subtitle: Text('الكمية: ${product.quantity}'),
                    trailing: Text(
                      _money(product.totalMilli),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
