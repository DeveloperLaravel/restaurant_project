import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/domain/entities/order_item.dart';
import 'printer_device.dart';

abstract class PrinterService {
  Future<List<PrinterDevice>> getPairedDevices();

  Future<void> connect(PrinterDevice device);

  Future<void> disconnect();

  Future<bool> get isConnected;

  Future<void> printOrder({
    required Order order,
    required List<OrderItem> items,
  });

  Future<void> testPrint();
}
