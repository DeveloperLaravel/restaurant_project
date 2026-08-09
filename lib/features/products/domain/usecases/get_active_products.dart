import 'package:injectable/injectable.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetActiveProducts {
  const GetActiveProducts(this._repository);
  final ProductRepository _repository;
  Future<List<Product>> call() => _repository.getActiveProducts();
}
