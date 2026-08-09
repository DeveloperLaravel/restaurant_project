import 'package:isar_community/isar.dart';

part 'category_isar_model.g.dart';

@collection
class CategoryIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, caseSensitive: false)
  late String name;

  @Index()
  bool isActive = true;

  @Index()
  int sortOrder = 0;

  @Index()
  DateTime createdAt = DateTime.now();

  DateTime? updatedAt;
}
