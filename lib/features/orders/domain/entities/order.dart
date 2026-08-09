import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_item.dart';
import 'order_status.dart';
import 'order_type.dart';
import 'payment_method.dart';

part 'order.freezed.dart';

@freezed
abstract class Order with _$Order {
  const Order._();

  const factory Order({
    required int id,
    required String uuid,
    required String invoiceNumber,
    @Default(OrderType.dineIn) OrderType type,
    @Default(OrderStatus.completed) OrderStatus status,
    @Default(PaymentMethod.cash) PaymentMethod paymentMethod,
    int? tableId,
    @Default(<OrderItem>[]) List<OrderItem> items,
    @Default(0) int subtotalMilli,
    @Default(0) int discountMilli,
    @Default(0) int taxMilli,
    @Default(0) int totalMilli,
    @Default(0) int receivedMilli,
    @Default(0) int changeMilli,
    String? customerName,
    String? customerPhone,
    String? notes,
    required DateTime createdAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) = _Order;

  bool get isCancelled => status == OrderStatus.cancelled;

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);
}
