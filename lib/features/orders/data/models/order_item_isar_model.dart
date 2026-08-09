import 'package:isar_community/isar.dart';

part 'order_item_isar_model.g.dart';

@collection
class OrderItemIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  @Index()
  late String orderUuid;

  @Index()
  late int productId;

  late String productName;
  late int unitPriceMilli;
  int quantity = 1;
  int additionsTotalMilli = 0;
  int discountMilli = 0;
  int totalMilli = 0;
  String? notes;
}
