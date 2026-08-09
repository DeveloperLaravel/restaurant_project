import 'package:injectable/injectable.dart';
import '../entities/cart_item.dart';
import '../entities/pos_totals.dart';

@lazySingleton
class CalculateTotals {
  const CalculateTotals();

  PosTotals call({
    required List<CartItem> cart,
    int discountMilli = 0,
    int taxMilli = 0,
    int receivedMilli = 0,
  }) {
    final subtotal = cart.fold<int>(
      0,
      (sum, item) => sum + item.totalMilli,
    );

    var total = subtotal - discountMilli + taxMilli;
    if (total < 0) total = 0;

    final change =
        receivedMilli > total ? receivedMilli - total : 0;

    return PosTotals(
      subtotalMilli: subtotal,
      discountMilli: discountMilli,
      taxMilli: taxMilli,
      totalMilli: total,
      receivedMilli: receivedMilli,
      changeMilli: change,
    );
  }
}
