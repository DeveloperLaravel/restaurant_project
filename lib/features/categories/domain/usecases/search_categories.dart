import 'package:injectable/injectable.dart';

import '../entities/category.dart';
import '../repositories/category_repository.dart';

@injectable
class SearchCategories {
  const SearchCategories(this._repository);
  final CategoryRepository _repository;

  Future<List<Category>> call(String query) => _repository.searchCategories(query);
}
