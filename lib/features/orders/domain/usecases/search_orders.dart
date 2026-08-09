import 'package:injectable/injectable.dart' hide Order;
import '../entities/order.dart';
import '../repositories/order_repository.dart';

@injectable
class SearchOrders {
  const SearchOrders(this._repository);
  final OrderRepository _repository;
  Future<List<Order>> call(String query) => _repository.searchOrders(query);
}
