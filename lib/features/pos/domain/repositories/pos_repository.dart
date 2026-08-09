import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_item.dart';
import '../../../orders/domain/entities/order_type.dart';
import '../../../orders/domain/entities/payment_method.dart';
import '../entities/cart_item.dart';

abstract class PosRepository {
  Future<Order> completeSale({
    required List<CartItem> cart,
    required OrderType orderType,
    required PaymentMethod paymentMethod,
    required int discountMilli,
    required int taxMilli,
    required int receivedMilli,
    int? tableId,
    String? customerName,
    String? customerPhone,
    String? notes,
  });

  Future<void> printOrder({
    required Order order,
    required List<OrderItem> items,
  });
}
