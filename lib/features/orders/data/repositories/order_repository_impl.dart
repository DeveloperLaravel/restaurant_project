import 'package:injectable/injectable.dart' hide Order;

import '../../domain/entities/order.dart';
import '../../domain/entities/order_status.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_local_data_source.dart';
import '../mappers/order_item_mapper.dart';
import '../mappers/order_mapper.dart';
import '../models/order_isar_model.dart';

@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._local);

  final OrderLocalDataSource _local;

  Future<Order> _hydrate(OrderIsarModel model) async {
    final itemModels = await _local.getOrderItems(model.uuid);
    return model.toEntity(items: itemModels.map((e) => e.toEntity()).toList());
  }

  @override
  Future<List<Order>> getOrders({int limit = 100}) async {
    final models = await _local.getOrders(limit: limit);
    return Future.wait(models.map(_hydrate));
  }

  @override
  Future<List<Order>> getTodayOrders() async {
    final models = await _local.getTodayOrders();
    return Future.wait(models.map(_hydrate));
  }

  @override
  Future<Order?> getOrderById(int id) async {
    final model = await _local.getOrderById(id);
    if (model == null) return null;
    return _hydrate(model);
  }

  @override
  Future<List<Order>> searchOrders(String query) async {
    final models = await _local.searchOrders(query);
    return Future.wait(models.map(_hydrate));
  }

  @override
  Future<Order> createOrder(Order order) async {
    if (order.items.isEmpty) {
      throw Exception('لا يمكن حفظ طلب بدون أصناف');
    }
    if (order.invoiceNumber.trim().isEmpty) {
      throw Exception('رقم الفاتورة مطلوب');
    }

    final model = order.toIsarModel();
    final itemModels = order.items.map((e) => e.toIsarModel()).toList();

    await _local.saveOrderWithItems(order: model, items: itemModels);

    final saved = await _local.getOrderByUuid(order.uuid);
    if (saved == null) throw Exception('تعذر قراءة الطلب بعد الحفظ');
    return _hydrate(saved);
  }

  @override
  Future<void> cancelOrder(int id) async {
    final model = await _local.getOrderById(id);
    if (model == null) throw Exception('الطلب غير موجود');

    model
      ..status = OrderStatus.cancelled.name
      ..cancelledAt = DateTime.now();

    await _local.updateOrder(model);
  }

  @override
  Future<void> deleteOrder(int id) async {
    final model = await _local.getOrderById(id);
    if (model == null) throw Exception('الطلب غير موجود');
    await _local.deleteOrder(model.id, model.uuid);
  }
}
