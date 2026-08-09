import 'package:injectable/injectable.dart' hide Order;

import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_type.dart';
import '../../../orders/domain/entities/payment_method.dart';
import '../entities/cart_item.dart';
import '../repositories/pos_repository.dart';

@lazySingleton
class CompleteSale {
  const CompleteSale(this._repository);

  final PosRepository _repository;

  Future<Order> call({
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
  }) {
    if (cart.isEmpty) {
      throw Exception('السلة فارغة');
    }

    return _repository.completeSale(
      cart: cart,
      orderType: orderType,
      paymentMethod: paymentMethod,
      discountMilli: discountMilli,
      taxMilli: taxMilli,
      receivedMilli: receivedMilli,
      tableId: tableId,
      customerName: customerName,
      customerPhone: customerPhone,
      notes: notes,
    );
  }
}
