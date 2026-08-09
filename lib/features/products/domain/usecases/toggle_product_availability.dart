import 'package:injectable/injectable.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class ToggleProductAvailability {
  const ToggleProductAvailability(this._repository);
  final ProductRepository _repository;
  Future<void> call(int id, bool value) =>
      _repository.setAvailability(id, value);
}
