import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import '../../domain/entities/order_status.dart';
import '../../domain/entities/order_type.dart';
import '../../domain/entities/payment_method.dart';
import '../models/order_isar_model.dart';

extension OrderIsarMapper on OrderIsarModel {
  Order toEntity({List<OrderItem> items = const []}) => Order(
        id: id,
        uuid: uuid,
        invoiceNumber: invoiceNumber,
        status: OrderStatus.values.byName(status),
        type: OrderType.values.byName(type),
        paymentMethod: PaymentMethod.values.byName(paymentMethod),
        tableId: tableId,
        items: items,
        subtotalMilli: subtotalMilli,
        discountMilli: discountMilli,
        taxMilli: taxMilli,
        totalMilli: totalMilli,
        receivedMilli: receivedMilli,
        changeMilli: changeMilli,
        customerName: customerName,
        customerPhone: customerPhone,
        notes: notes,
        createdAt: createdAt,
        completedAt: completedAt,
        cancelledAt: cancelledAt,
      );
}

extension OrderDomainMapper on Order {
  OrderIsarModel toIsarModel() => OrderIsarModel()
    ..id = id
    ..uuid = uuid
    ..invoiceNumber = invoiceNumber
    ..status = status.name
    ..type = type.name
    ..paymentMethod = paymentMethod.name
    ..tableId = tableId
    ..subtotalMilli = subtotalMilli
    ..discountMilli = discountMilli
    ..taxMilli = taxMilli
    ..totalMilli = totalMilli
    ..receivedMilli = receivedMilli
    ..changeMilli = changeMilli
    ..customerName = customerName
    ..customerPhone = customerPhone
    ..notes = notes
    ..createdAt = createdAt
    ..completedAt = completedAt
    ..cancelledAt = cancelledAt;
}
