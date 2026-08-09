import 'package:isar_community/isar.dart';

part 'order_isar_model.g.dart';

@collection
class OrderIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  @Index(unique: true)
  late String invoiceNumber;

  @Index()
  late String status;

  @Index()
  late String type;

  @Index()
  late String paymentMethod;

  @Index()
  int? tableId;

  int subtotalMilli = 0;
  int discountMilli = 0;
  int taxMilli = 0;
  int totalMilli = 0;
  int receivedMilli = 0;
  int changeMilli = 0;

  String? customerName;
  String? customerPhone;
  String? notes;

  @Index()
  late DateTime createdAt;

  DateTime? completedAt;
  DateTime? cancelledAt;
}
