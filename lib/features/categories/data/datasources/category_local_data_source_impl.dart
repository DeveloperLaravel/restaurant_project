import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';

import '../models/category_isar_model.dart';
import 'category_local_data_source.dart';

@LazySingleton(as: CategoryLocalDataSource)
class CategoryLocalDataSourceImpl implements CategoryLocalDataSource {
  CategoryLocalDataSourceImpl(this._isar);

  final Isar _isar;

  @override
  Future<List<CategoryIsarModel>> getCategories() {
    return _isar.categoryIsarModels
        .where()
        .sortBySortOrder()
        .thenByName()
        .findAll();
  }

  @override
  Future<List<CategoryIsarModel>> getActiveCategories() {
    return _isar.categoryIsarModels
        .filter()
        .isActiveEqualTo(true)
        .sortBySortOrder()
        .thenByName()
        .findAll();
  }

  @override
  Future<List<CategoryIsarModel>> searchCategories(String query) {
    final value = query.trim();
    if (value.isEmpty) return getCategories();

    return _isar.categoryIsarModels
        .filter()
        .nameContains(value, caseSensitive: false)
        .sortBySortOrder()
        .thenByName()
        .findAll();
  }

  @override
  Future<CategoryIsarModel?> getById(int id) {
    return _isar.categoryIsarModels.get(id);
  }

  @override
  Future<CategoryIsarModel?> getByName(String name) {
    return _isar.categoryIsarModels
        .filter()
        .nameEqualTo(name.trim(), caseSensitive: false)
        .findFirst();
  }

  @override
  Future<int> put(CategoryIsarModel model) {
    return _isar.writeTxn(() => _isar.categoryIsarModels.put(model));
  }

  @override
  Future<bool> delete(int id) {
    return _isar.writeTxn(() => _isar.categoryIsarModels.delete(id));
  }
}
