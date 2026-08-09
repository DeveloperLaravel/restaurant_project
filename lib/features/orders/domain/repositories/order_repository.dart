import '../entities/order.dart';

abstract class OrderRepository {
  Future<List<Order>> getOrders({
    int limit = 100,
  });

  Future<List<Order>> getTodayOrders();

  Future<Order?> getOrderById(int id);

  Future<List<Order>> searchOrders(
    String query,
  );

  Future<Order> createOrder(
    Order order,
  );

  Future<void> cancelOrder(
    int id,
  );

  Future<void> deleteOrder(
    int id,
  );
}