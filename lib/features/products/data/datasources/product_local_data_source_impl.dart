import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';

import '../models/product_isar_model.dart';
import 'product_local_data_source.dart';

@LazySingleton(as: ProductLocalDataSource)
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  const ProductLocalDataSourceImpl(this._isar);
  final Isar _isar;

  @override
  Future<List<ProductIsarModel>> getProducts() =>
      _isar.productIsarModels.where().sortBySortOrder().findAll();

  @override
  Future<List<ProductIsarModel>> getActiveProducts() =>
      _isar.productIsarModels
          .filter()
          .isActiveEqualTo(true)
          .and()
          .isAvailableEqualTo(true)
          .sortBySortOrder()
          .findAll();

  @override
  Future<List<ProductIsarModel>> getByCategory(int categoryId) =>
      _isar.productIsarModels
          .filter()
          .categoryIdEqualTo(categoryId)
          .and()
          .isActiveEqualTo(true)
          .sortBySortOrder()
          .findAll();

  @override
  Future<List<ProductIsarModel>> search(String query) {
    final q = query.trim();
    if (q.isEmpty) return getProducts();

    return _isar.productIsarModels
        .filter()
        .nameContains(q, caseSensitive: false)
        .or()
        .barcodeEqualTo(q)
        .sortBySortOrder()
        .findAll();
  }

  @override
  Future<ProductIsarModel?> getById(int id) =>
      _isar.productIsarModels.get(id);

  @override
  Future<ProductIsarModel?> getByBarcode(String barcode) =>
      _isar.productIsarModels
          .filter()
          .barcodeEqualTo(barcode.trim())
          .findFirst();

  @override
  Future<int> save(ProductIsarModel model) =>
      _isar.writeTxn(() => _isar.productIsarModels.put(model));

  @override
  Future<void> delete(int id) async {
    await _isar.writeTxn(() => _isar.productIsarModels.delete(id));
  }
}
