import '../entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();
  Future<List<Category>> getActiveCategories();
  Future<List<Category>> searchCategories(String query);
  Future<Category?> getById(int id);

  Future<Category> create({
    required String name,
    required int sortOrder,
  });

  Future<Category> update({
    required int id,
    required String name,
    required int sortOrder,
  });

  Future<Category> setActive({
    required int id,
    required bool isActive,
  });

  Future<void> delete(int id);
}
