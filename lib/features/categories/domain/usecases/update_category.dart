import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@injectable
class UpdateCategory {
  const UpdateCategory(this._repository);
  final CategoryRepository _repository;

  Future<Category> call({
    required int id,
    required String name,
    required int sortOrder,
  }) {
    return _repository.update(id: id, name: name, sortOrder: sortOrder);
  }
}
