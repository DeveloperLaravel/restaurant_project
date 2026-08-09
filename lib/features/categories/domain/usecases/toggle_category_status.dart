import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@injectable
class ToggleCategoryStatus {
  const ToggleCategoryStatus(this._repository);
  final CategoryRepository _repository;

  Future<Category> call({
    required int id,
    required bool isActive,
  }) {
    return _repository.setActive(id: id, isActive: isActive);
  }
}
