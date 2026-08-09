import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';
import 'package:uuid/uuid.dart';

import '../database/database_initializer.dart';
import '../printer/bluetooth_printer_service.dart';
import '../printer/printer_service.dart';
import '../printer/receipt_builder.dart';
import '../utils/invoice_number_generator.dart';

@module
abstract class RegisterModule {
  // =============================
  // Database
  // =============================

  @preResolve
  Future<Isar> get isar async {
    return DatabaseInitializer.initialize();
  }
    
  // =============================
  // UUID
  // =============================

  @lazySingleton
  Uuid get uuid {
    return const Uuid();
  }

  // =============================
  // Invoice Number
  // =============================

  @lazySingleton
  InvoiceNumberGenerator get invoiceNumberGenerator {
    return const InvoiceNumberGenerator();
  }

  // =============================
  // Receipt Builder
  // =============================

  @lazySingleton
  ReceiptBuilder get receiptBuilder {
    return const ReceiptBuilder();
  }

  // =============================
  // Printer
  // =============================

  @lazySingleton
  PrinterService printerService(
    ReceiptBuilder receiptBuilder,
  ) {
    return BluetoothPrinterService(
      receiptBuilder,
    );
  }
}