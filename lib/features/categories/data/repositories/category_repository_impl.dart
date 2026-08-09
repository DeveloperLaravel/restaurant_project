import 'package:injectable/injectable.dart';

import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_local_data_source.dart';
import '../mappers/category_mapper.dart';
import '../models/category_isar_model.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._localDataSource);

  final CategoryLocalDataSource _localDataSource;

  @override
  Future<List<Category>> getCategories() async {
    final rows = await _localDataSource.getCategories();
    return rows.map((e) => e.toEntity()).toList(growable: false);
  }

  @override
  Future<List<Category>> getActiveCategories() async {
    final rows = await _localDataSource.getActiveCategories();
    return rows.map((e) => e.toEntity()).toList(growable: false);
  }

  @override
  Future<List<Category>> searchCategories(String query) async {
    final rows = await _localDataSource.searchCategories(query);
    return rows.map((e) => e.toEntity()).toList(growable: false);
  }

  @override
  Future<Category?> getById(int id) async {
    final row = await _localDataSource.getById(id);
    return row?.toEntity();
  }

  @override
  Future<Category> create({
    required String name,
    required int sortOrder,
  }) async {
    final cleanName = _validateName(name);

    final duplicate = await _localDataSource.getByName(cleanName);
    if (duplicate != null) {
      throw const CategoryValidationException('هذا التصنيف موجود مسبقًا');
    }

    final now = DateTime.now();
    final model = CategoryIsarModel()
      ..name = cleanName
      ..isActive = true
      ..sortOrder = _validateSortOrder(sortOrder)
      ..createdAt = now
      ..updatedAt = now;

    model.id = await _localDataSource.put(model);
    return model.toEntity();
  }

  @override
  Future<Category> update({
    required int id,
    required String name,
    required int sortOrder,
  }) async {
    final current = await _localDataSource.getById(id);
    if (current == null) {
      throw const CategoryNotFoundException();
    }

    final cleanName = _validateName(name);
    final duplicate = await _localDataSource.getByName(cleanName);
    if (duplicate != null && duplicate.id != id) {
      throw const CategoryValidationException('يوجد تصنيف آخر بنفس الاسم');
    }

    current
      ..name = cleanName
      ..sortOrder = _validateSortOrder(sortOrder)
      ..updatedAt = DateTime.now();

    await _localDataSource.put(current);
    return current.toEntity();
  }

  @override
  Future<Category> setActive({
    required int id,
    required bool isActive,
  }) async {
    final current = await _localDataSource.getById(id);
    if (current == null) {
      throw const CategoryNotFoundException();
    }

    current
      ..isActive = isActive
      ..updatedAt = DateTime.now();

    await _localDataSource.put(current);
    return current.toEntity();
  }

  @override
  Future<void> delete(int id) async {
    final current = await _localDataSource.getById(id);
    if (current == null) {
      throw const CategoryNotFoundException();
    }

    final deleted = await _localDataSource.delete(id);
    if (!deleted) {
      throw const CategoryOperationException('تعذر حذف التصنيف');
    }
  }

  String _validateName(String value) {
    final name = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (name.isEmpty) {
      throw const CategoryValidationException('اسم التصنيف مطلوب');
    }
    if (name.length < 2) {
      throw const CategoryValidationException('اسم التصنيف قصير جدًا');
    }
    if (name.length > 50) {
      throw const CategoryValidationException('اسم التصنيف يجب ألا يتجاوز 50 حرفًا');
    }
    return name;
  }

  int _validateSortOrder(int value) {
    if (value < 0) {
      throw const CategoryValidationException('ترتيب الظهور لا يمكن أن يكون سالبًا');
    }
    return value;
  }
}

sealed class CategoryException implements Exception {
  const CategoryException(this.message);
  final String message;
  @override
  String toString() => message;
}

final class CategoryValidationException extends CategoryException {
  const CategoryValidationException(super.message);
}

final class CategoryNotFoundException extends CategoryException {
  const CategoryNotFoundException() : super('التصنيف غير موجود');
}

final class CategoryOperationException extends CategoryException {
  const CategoryOperationException(super.message);
}
