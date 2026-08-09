import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@injectable
class AddCategory {
  const AddCategory(this._repository);
  final CategoryRepository _repository;

  Future<Category> call({
    required String name,
    required int sortOrder,
  }) {
    return _repository.create(name: name, sortOrder: sortOrder);
  }
}
