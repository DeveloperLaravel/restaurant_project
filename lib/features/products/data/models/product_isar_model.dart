import 'package:isar_community/isar.dart';

part 'product_isar_model.g.dart';

@collection
class ProductIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  @Index(caseSensitive: false)
  late String name;

  @Index()
  late int categoryId;

  late int priceMilli;

  String? imagePath;

  @Index(unique: true, replace: false)
  String? barcode;

  String? description;

  @Index()
  bool isActive = true;

  @Index()
  bool isAvailable = true;

  int sortOrder = 0;

  @Index()
  late DateTime createdAt;

  DateTime? updatedAt;
}
