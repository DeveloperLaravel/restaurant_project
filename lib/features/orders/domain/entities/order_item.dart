import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_item.freezed.dart';

@freezed
abstract class OrderItem with _$OrderItem {
  const OrderItem._();

  const factory OrderItem({
    required int id,
    required String uuid,
    required String orderUuid,
    required int productId,
    required String productName,
    required int unitPriceMilli,
    @Default(1) int quantity,
    @Default(0) int additionsTotalMilli,
    @Default(0) int discountMilli,
    String? notes,
  }) = _OrderItem;

  int get totalMilli {
    final value = ((unitPriceMilli + additionsTotalMilli) * quantity) - discountMilli;
    return value < 0 ? 0 : value;
  }
}
