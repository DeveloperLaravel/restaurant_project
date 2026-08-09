import 'package:injectable/injectable.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class AddProduct {
  const AddProduct(this._repository);
  final ProductRepository _repository;

  Future<Product> call({
    required String name,
    required int categoryId,
    required int priceMilli,
    String? imagePath,
    String? barcode,
    String? description,
    int sortOrder = 0,
  }) {
    if (name.trim().isEmpty) throw Exception('اسم المنتج مطلوب');
    if (categoryId <= 0) throw Exception('اختر التصنيف');
    if (priceMilli < 0) throw Exception('السعر غير صحيح');

    return _repository.create(
      name: name,
      categoryId: categoryId,
      priceMilli: priceMilli,
      imagePath: imagePath,
      barcode: barcode,
      description: description,
      sortOrder: sortOrder,
    );
  }
}
