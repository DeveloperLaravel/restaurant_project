import 'package:injectable/injectable.dart';

import '../repositories/category_repository.dart';

@injectable
class DeleteCategory {
  const DeleteCategory(this._repository);
  final CategoryRepository _repository;

  Future<void> call(int id) => _repository.delete(id);
}
