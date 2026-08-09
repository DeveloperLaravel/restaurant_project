import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item.freezed.dart';

@freezed
abstract class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required int productId,
    required String productName,
    required int unitPriceMilli,
    @Default(1) int quantity,
    @Default(0) int additionsTotalMilli,
    @Default(0) int discountMilli,
    String? notes,
  }) = _CartItem;

  int get totalMilli {
    final value =
        ((unitPriceMilli + additionsTotalMilli) * quantity) - discountMilli;
    return value < 0 ? 0 : value;
  }
}
