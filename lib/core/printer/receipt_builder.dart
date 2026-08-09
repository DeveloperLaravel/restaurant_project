import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/domain/entities/order_item.dart';
import '../utils/money_formatter.dart';

class ReceiptBuilder {
  const ReceiptBuilder();

  String buildText({
    required Order order,
    required List<OrderItem> items,
    String restaurantName = 'المطعم',
  }) {
    final buffer = StringBuffer();

    buffer.writeln(restaurantName);
    buffer.writeln('------------------------------');
    buffer.writeln('فاتورة: ${order.invoiceNumber}');
    buffer.writeln('------------------------------');

    for (final item in items) {
      buffer.writeln(
        '${item.productName}  x${item.quantity}  '
        '${MoneyFormatter.format(item.totalMilli)}',
      );
    }

    buffer.writeln('------------------------------');
    buffer.writeln(
      'الإجمالي: ${MoneyFormatter.format(order.totalMilli)}',
    );

    return buffer.toString();
  }
}
