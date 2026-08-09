import '../models/product_isar_model.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductIsarModel>> getProducts();
  Future<List<ProductIsarModel>> getActiveProducts();
  Future<List<ProductIsarModel>> getByCategory(int categoryId);
  Future<List<ProductIsarModel>> search(String query);
  Future<ProductIsarModel?> getById(int id);
  Future<ProductIsarModel?> getByBarcode(String barcode);
  Future<int> save(ProductIsarModel model);
  Future<void> delete(int id);
}
