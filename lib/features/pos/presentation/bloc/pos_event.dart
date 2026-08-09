import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../orders/domain/entities/order_type.dart';
import '../../../orders/domain/entities/payment_method.dart';

part 'pos_event.freezed.dart';

@freezed
sealed class PosEvent with _$PosEvent {
  const factory PosEvent.started() = _Started;

  const factory PosEvent.productAdded({
    required int productId,
    required String productName,
    required int unitPriceMilli,
  }) = _ProductAdded;

  const factory PosEvent.quantityIncreased(
    int productId,
  ) = _QuantityIncreased;

  const factory PosEvent.quantityDecreased(
    int productId,
  ) = _QuantityDecreased;

  const factory PosEvent.itemRemoved(
    int productId,
  ) = _ItemRemoved;

  const factory PosEvent.itemNoteChanged({
    required int productId,
    String? notes,
  }) = _ItemNoteChanged;

  const factory PosEvent.discountChanged(
    int discountMilli,
  ) = _DiscountChanged;

  const factory PosEvent.taxChanged(
    int taxMilli,
  ) = _TaxChanged;

  const factory PosEvent.orderTypeChanged(
    OrderType value,
  ) = _OrderTypeChanged;

  const factory PosEvent.paymentMethodChanged(
    PaymentMethod value,
  ) = _PaymentMethodChanged;

  const factory PosEvent.receivedChanged(
    int value,
  ) = _ReceivedChanged;

  const factory PosEvent.customerChanged({
    String? name,
    String? phone,
  }) = _CustomerChanged;

  const factory PosEvent.orderNoteChanged(
    String? notes,
  ) = _OrderNoteChanged;

  const factory PosEvent.tableChanged(
    int? tableId,
  ) = _TableChanged;

  const factory PosEvent.clearRequested() =
      _ClearRequested;

  const factory PosEvent.checkoutRequested({
    @Default(true) bool printAfterSave,
  }) = _CheckoutRequested;
}
