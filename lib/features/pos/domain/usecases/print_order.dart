import 'package:injectable/injectable.dart' hide Order;

import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_item.dart';
import '../repositories/pos_repository.dart';

@lazySingleton
class PrintOrder {
  const PrintOrder(this._repository);

  final PosRepository _repository;

  Future<void> call({
    required Order order,
    required List<OrderItem> items,
  }) {
    return _repository.printOrder(
      order: order,
      items: items,
    );
  }
}
