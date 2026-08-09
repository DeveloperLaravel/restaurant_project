import 'package:injectable/injectable.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class UpdateProduct {
  const UpdateProduct(this._repository);
  final ProductRepository _repository;

  Future<void> call(Product product) {
    if (product.name.trim().isEmpty) throw Exception('اسم المنتج مطلوب');
    if (product.priceMilli < 0) throw Exception('السعر غير صحيح');
    return _repository.update(product);
  }
}
