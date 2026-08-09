import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Product>> getActiveProducts();
  Future<List<Product>> getByCategory(int categoryId);
  Future<List<Product>> search(String query);
  Future<Product?> getById(int id);

  Future<Product> create({
    required String name,
    required int categoryId,
    required int priceMilli,
    String? imagePath,
    String? barcode,
    String? description,
    int sortOrder = 0,
  });

  Future<void> update(Product product);
  Future<void> setStatus(int id, bool value);
  Future<void> setAvailability(int id, bool value);
  Future<void> delete(int id);
}
