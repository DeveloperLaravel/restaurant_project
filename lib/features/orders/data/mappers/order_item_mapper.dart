import '../../domain/entities/order_item.dart';
import '../models/order_item_isar_model.dart';

extension OrderItemIsarMapper on OrderItemIsarModel {
  OrderItem toEntity() => OrderItem(
        id: id,
        uuid: uuid,
        orderUuid: orderUuid,
        productId: productId,
        productName: productName,
        unitPriceMilli: unitPriceMilli,
        quantity: quantity,
        additionsTotalMilli: additionsTotalMilli,
        discountMilli: discountMilli,
        notes: notes,
      );
}

extension OrderItemDomainMapper on OrderItem {
  OrderItemIsarModel toIsarModel() => OrderItemIsarModel()
    ..id = id
    ..uuid = uuid
    ..orderUuid = orderUuid
    ..productId = productId
    ..productName = productName
    ..unitPriceMilli = unitPriceMilli
    ..quantity = quantity
    ..additionsTotalMilli = additionsTotalMilli
    ..discountMilli = discountMilli
    ..totalMilli = totalMilli
    ..notes = notes;
}
