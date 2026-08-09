import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';

import '../models/order_isar_model.dart';
import '../models/order_item_isar_model.dart';
import 'order_local_data_source.dart';

@LazySingleton(as: OrderLocalDataSource)
class OrderLocalDataSourceImpl implements OrderLocalDataSource {
  OrderLocalDataSourceImpl(this._isar);

  final Isar _isar;

  @override
  Future<List<OrderIsarModel>> getOrders({int limit = 100}) {
    return _isar.orderIsarModels
        .where()
        .sortByCreatedAtDesc()
        .limit(limit)
        .findAll();
  }

  @override
  Future<List<OrderIsarModel>> getTodayOrders() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    return _isar.orderIsarModels
        .filter()
        .createdAtBetween(start, end, includeUpper: false)
        .sortByCreatedAtDesc()
        .findAll();
  }

  @override
  Future<OrderIsarModel?> getOrderById(int id) => _isar.orderIsarModels.get(id);

  @override
  Future<OrderIsarModel?> getOrderByUuid(String uuid) {
    return _isar.orderIsarModels.filter().uuidEqualTo(uuid).findFirst();
  }

  @override
  Future<List<OrderItemIsarModel>> getOrderItems(String orderUuid) {
    return _isar.orderItemIsarModels
        .filter()
        .orderUuidEqualTo(orderUuid)
        .findAll();
  }

  @override
  Future<List<OrderIsarModel>> searchOrders(String query) {
    final q = query.trim();
    if (q.isEmpty) return getOrders();

    return _isar.orderIsarModels
        .filter()
        .group(
          (filter) => filter
              .invoiceNumberContains(q, caseSensitive: false)
              .or()
              .customerNameContains(q, caseSensitive: false)
              .or()
              .customerPhoneContains(q, caseSensitive: false),
        )
        .sortByCreatedAtDesc()
        .findAll();
  }

  @override
  Future<void> saveOrderWithItems({
    required OrderIsarModel order,
    required List<OrderItemIsarModel> items,
  }) async {
    await _isar.writeTxn(() async {
      await _isar.orderIsarModels.put(order);
      await _isar.orderItemIsarModels.putAll(items);
    });
  }

  @override
  Future<void> updateOrder(OrderIsarModel order) async {
    await _isar.writeTxn(() async {
      await _isar.orderIsarModels.put(order);
    });
  }

  @override
  Future<void> deleteOrder(int id, String orderUuid) async {
    await _isar.writeTxn(() async {
      final itemIds = await _isar.orderItemIsarModels
          .filter()
          .orderUuidEqualTo(orderUuid)
          .idProperty()
          .findAll();

      if (itemIds.isNotEmpty) {
        await _isar.orderItemIsarModels.deleteAll(itemIds);
      }

      await _isar.orderIsarModels.delete(id);
    });
  }
}
