import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@injectable
class GetActiveCategories {
  const GetActiveCategories(this._repository);
  final CategoryRepository _repository;

  Future<List<Category>> call() => _repository.getActiveCategories();
}
