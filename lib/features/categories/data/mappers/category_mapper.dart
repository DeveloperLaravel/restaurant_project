import '../../domain/entities/category.dart';
import '../models/category_isar_model.dart';

extension CategoryIsarModelMapper on CategoryIsarModel {
  Category toEntity() {
    return Category(
      id: id,
      name: name,
      isActive: isActive,
      sortOrder: sortOrder,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension CategoryDomainMapper on Category {
  CategoryIsarModel toIsarModel() {
    return CategoryIsarModel()
      ..id = id
      ..name = name.trim()
      ..isActive = isActive
      ..sortOrder = sortOrder
      ..createdAt = createdAt
      ..updatedAt = updatedAt;
  }
}
