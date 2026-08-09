import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/domain/entities/order_item.dart';
import '../error/exceptions.dart';
import 'printer_device.dart';
import 'printer_service.dart';
import 'receipt_builder.dart';

class BluetoothPrinterService implements PrinterService {
  BluetoothPrinterService(this._receiptBuilder);

  final ReceiptBuilder _receiptBuilder;

  String? _connectedAddress;

  @override
  Future<List<PrinterDevice>> getPairedDevices() async {
    final devices =
        await PrintBluetoothThermal.pairedBluetooths;

    return devices
        .map(
          (device) => PrinterDevice(
            name: device.name,
            address: device.macAdress,
            isConnected:
                device.macAdress == _connectedAddress,
          ),
        )
        .toList();
  }

  @override
  Future<void> connect(PrinterDevice device) async {
    final connected =
        await PrintBluetoothThermal.connect(
      macPrinterAddress: device.address,
    );

    if (!connected) {
      throw const PrinterException(
        'تعذر الاتصال بالطابعة',
      );
    }

    _connectedAddress = device.address;
  }

  @override
  Future<void> disconnect() async {
    await PrintBluetoothThermal.disconnect;
    _connectedAddress = null;
  }

  @override
  Future<bool> get isConnected {
    return PrintBluetoothThermal.connectionStatus;
  }

  @override
  Future<void> printOrder({
    required Order order,
    required List<OrderItem> items,
  }) async {
    if (!await isConnected) {
      throw const PrinterException(
        'الطابعة غير متصلة',
      );
    }

    final text = _receiptBuilder.buildText(
      order: order,
      items: items,
    );

    final result =
        await PrintBluetoothThermal.writeBytes(
      text.codeUnits,
    );

    if (!result) {
      throw const PrinterException(
        'فشلت عملية الطباعة',
      );
    }
  }

  @override
  Future<void> testPrint() async {
    if (!await isConnected) {
      throw const PrinterException(
        'الطابعة غير متصلة',
      );
    }

    final result =
        await PrintBluetoothThermal.writeBytes(
      'TEST PRINT\n\n'.codeUnits,
    );

    if (!result) {
      throw const PrinterException(
        'فشل اختبار الطباعة',
      );
    }
  }
}
