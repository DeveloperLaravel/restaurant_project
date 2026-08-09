import 'package:injectable/injectable.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class ToggleProductStatus {
  const ToggleProductStatus(this._repository);
  final ProductRepository _repository;
  Future<void> call(int id, bool value) => _repository.setStatus(id, value);
}
