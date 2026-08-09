import 'package:injectable/injectable.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class DeleteProduct {
  const DeleteProduct(this._repository);
  final ProductRepository _repository;
  Future<void> call(int id) => _repository.delete(id);
}
