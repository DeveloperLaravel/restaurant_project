import 'package:injectable/injectable.dart' hide Order;
import '../entities/order.dart';
import '../repositories/order_repository.dart';

@injectable
class GetOrderById {
  const GetOrderById(this._repository);
  final OrderRepository _repository;
  Future<Order?> call(int id) => _repository.getOrderById(id);
}
