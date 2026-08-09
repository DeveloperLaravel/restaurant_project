import 'package:injectable/injectable.dart' hide Order;
import 'package:uuid/uuid.dart';

import '../../../../core/printer/printer_service.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_item.dart';
import '../../../orders/domain/entities/order_status.dart';
import '../../../orders/domain/entities/order_type.dart';
import '../../../orders/domain/entities/payment_method.dart';
import '../../../orders/domain/repositories/order_repository.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/pos_repository.dart';

@LazySingleton(as: PosRepository)
class PosRepositoryImpl implements PosRepository {
  const PosRepositoryImpl(
    this._orderRepository,
    this._printerService,
    this._uuid,
  );

  final OrderRepository _orderRepository;
  final PrinterService _printerService;
  final Uuid _uuid;

  @override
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
  }) async {
    if (cart.isEmpty) {
      throw Exception('السلة فارغة');
    }

    final subtotal = cart.fold<int>(
      0,
      (sum, item) => sum + item.totalMilli,
    );

    var total = subtotal - discountMilli + taxMilli;
    if (total < 0) total = 0;

    if (paymentMethod == PaymentMethod.cash &&
        receivedMilli < total) {
      throw Exception('المبلغ المستلم أقل من الإجمالي');
    }

    final change =
        receivedMilli > total ? receivedMilli - total : 0;

    final orderUuid = _uuid.v4();
    final now = DateTime.now();

    final items = cart.map(
      (item) {
        return OrderItem(
          id: 0,
          uuid: _uuid.v4(),
          orderUuid: orderUuid,
          productId: item.productId,
          productName: item.productName,
          unitPriceMilli: item.unitPriceMilli,
          quantity: item.quantity,
          additionsTotalMilli: item.additionsTotalMilli,
          discountMilli: item.discountMilli,
          notes: item.notes,
        );
      },
    ).toList();

    final order = Order(
      id: 0,
      uuid: orderUuid,
      invoiceNumber: '',
      type: orderType,
      status: OrderStatus.completed,
      paymentMethod: paymentMethod,
      tableId: tableId,
      items: items,
      subtotalMilli: subtotal,
      discountMilli: discountMilli,
      taxMilli: taxMilli,
      totalMilli: total,
      receivedMilli: receivedMilli,
      changeMilli: change,
      customerName: _clean(customerName),
      customerPhone: _clean(customerPhone),
      notes: _clean(notes),
      createdAt: now,
      completedAt: now,
    );

    // متوافق مع OrderRepository الحالي لديك:
    // Future<Order> createOrder(Order order)
    return _orderRepository.createOrder(order);
  }

  @override
  Future<void> printOrder({
    required Order order,
    required List<OrderItem> items,
  }) {
    return _printerService.printOrder(
      order: order,
      items: items,
    );
  }

  String? _clean(String? value) {
    final result = value?.trim();
    return result == null || result.isEmpty ? null : result;
  }
}
