import 'package:injectable/injectable.dart' hide Order;
import '../entities/order.dart';
import '../repositories/order_repository.dart';

@injectable
class GetTodayOrders {
  const GetTodayOrders(this._repository);
  final OrderRepository _repository;
  Future<List<Order>> call() => _repository.getTodayOrders();
}
