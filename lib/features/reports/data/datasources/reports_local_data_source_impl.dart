import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';

import '../../../orders/data/models/order_isar_model.dart';
import '../../../orders/data/models/order_item_isar_model.dart';
import '../models/payment_report_model.dart';
import '../models/product_sales_report_model.dart';
import '../models/sales_report_model.dart';
import 'reports_local_data_source.dart';

@LazySingleton(as: ReportsLocalDataSource)
class ReportsLocalDataSourceImpl implements ReportsLocalDataSource {
  const ReportsLocalDataSourceImpl(this._isar);

  final Isar _isar;

  @override
  Future<SalesReportModel> getSalesReport({
    required DateTime from,
    required DateTime to,
  }) async {
    final orders = await _isar.orderIsarModels
        .filter()
        .createdAtGreaterThan(from, include: true)
        .and()
        .createdAtLessThan(to, include: false)
        .findAll();

    final completed = orders.where((o) => o.status == 'completed').toList();
    final uuids = completed.map((o) => o.uuid).toSet();

    final allItems = await _isar.orderItemIsarModels.where().findAll();
    final items = allItems.where((item) => uuids.contains(item.orderUuid));

    var subtotal = 0;
    var discounts = 0;
    var taxes = 0;
    var total = 0;
    var cash = 0;
    var card = 0;

    for (final order in completed) {
      subtotal += order.subtotalMilli;
      discounts += order.discountMilli;
      taxes += order.taxMilli;
      total += order.totalMilli;

      if (order.paymentMethod == 'cash') {
        cash += order.totalMilli;
      } else if (order.paymentMethod == 'card') {
        card += order.totalMilli;
      }
    }

    final products =
        <int, ({String name, int quantity, int totalMilli})>{};

    for (final item in items) {
      final old = products[item.productId];
      products[item.productId] = (
        name: item.productName,
        quantity: (old?.quantity ?? 0) + item.quantity,
        totalMilli: (old?.totalMilli ?? 0) + item.totalMilli,
      );
    }

    final top = products.entries
        .map((e) => ProductSalesReportModel(
              productId: e.key,
              productName: e.value.name,
              quantity: e.value.quantity,
              totalMilli: e.value.totalMilli,
            ))
        .toList()
      ..sort((a, b) => b.quantity.compareTo(a.quantity));

    return SalesReportModel(
      from: from,
      to: to,
      ordersCount: completed.length,
      subtotalMilli: subtotal,
      discountsMilli: discounts,
      taxesMilli: taxes,
      totalSalesMilli: total,
      payment: PaymentReportModel(
        cashMilli: cash,
        cardMilli: card,
      ),
      topProducts: top.take(10).toList(),
    );
  }
}
