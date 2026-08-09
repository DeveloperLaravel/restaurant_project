import 'package:injectable/injectable.dart';
import '../repositories/order_repository.dart';

@injectable
class DeleteOrder {
  const DeleteOrder(this._repository);
  final OrderRepository _repository;
  Future<void> call(int id) => _repository.deleteOrder(id);
}
