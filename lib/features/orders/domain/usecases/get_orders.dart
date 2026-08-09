import 'package:injectable/injectable.dart' hide Order;
import '../entities/order.dart';
import '../repositories/order_repository.dart';

@injectable
class GetOrders {
  const GetOrders(this._repository);
  final OrderRepository _repository;
  Future<List<Order>> call({int limit = 100}) => _repository.getOrders(limit: limit);
}
