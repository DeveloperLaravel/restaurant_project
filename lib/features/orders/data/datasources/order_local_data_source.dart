import '../models/order_isar_model.dart';
import '../models/order_item_isar_model.dart';

abstract class OrderLocalDataSource {
  Future<List<OrderIsarModel>> getOrders({int limit = 100});
  Future<List<OrderIsarModel>> getTodayOrders();
  Future<OrderIsarModel?> getOrderById(int id);
  Future<OrderIsarModel?> getOrderByUuid(String uuid);
  Future<List<OrderItemIsarModel>> getOrderItems(String orderUuid);
  Future<List<OrderIsarModel>> searchOrders(String query);

  Future<void> saveOrderWithItems({
    required OrderIsarModel order,
    required List<OrderItemIsarModel> items,
  });

  Future<void> updateOrder(OrderIsarModel order);
  Future<void> deleteOrder(int id, String orderUuid);
}
