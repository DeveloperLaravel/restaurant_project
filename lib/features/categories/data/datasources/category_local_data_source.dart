import '../models/category_isar_model.dart';

abstract class CategoryLocalDataSource {
  Future<List<CategoryIsarModel>> getCategories();
  Future<List<CategoryIsarModel>> getActiveCategories();
  Future<List<CategoryIsarModel>> searchCategories(String query);
  Future<CategoryIsarModel?> getById(int id);
  Future<CategoryIsarModel?> getByName(String name);
  Future<int> put(CategoryIsarModel model);
  Future<bool> delete(int id);
}
