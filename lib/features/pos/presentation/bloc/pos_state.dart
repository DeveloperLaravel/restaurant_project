import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_type.dart';
import '../../../orders/domain/entities/payment_method.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/pos_totals.dart';

part 'pos_state.freezed.dart';

enum PosProcessStatus {
  idle,
  saving,
  printing,
  success,
  failure,
}

@freezed
abstract class PosState with _$PosState {
  const PosState._();

  const factory PosState({
    @Default(<CartItem>[]) List<CartItem> cart,
    @Default(PosTotals()) PosTotals totals,
    @Default(OrderType.dineIn) OrderType orderType,
    @Default(PaymentMethod.cash) PaymentMethod paymentMethod,
    int? tableId,
    String? customerName,
    String? customerPhone,
    String? notes,
    @Default(PosProcessStatus.idle) PosProcessStatus status,
    String? message,
    Order? lastOrder,
  }) = _PosState;

  bool get isEmpty => cart.isEmpty;

  int get itemsCount =>
      cart.fold<int>(0, (sum, item) => sum + item.quantity);
}
