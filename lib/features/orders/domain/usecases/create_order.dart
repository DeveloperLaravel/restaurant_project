import 'package:injectable/injectable.dart' hide Order;
import '../entities/order.dart';
import '../repositories/order_repository.dart';

@injectable
class CreateOrder {
  const CreateOrder(this._repository);
  final OrderRepository _repository;
  Future<Order> call(Order order) => _repository.createOrder(order);
}
