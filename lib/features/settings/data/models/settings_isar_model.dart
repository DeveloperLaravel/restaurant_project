import 'package:isar_community/isar.dart';

part 'settings_isar_model.g.dart';

@collection
class SettingsIsarModel {
  Id id = 1;

  String restaurantName = 'المطعم';
  String? phone;
  String? address;
  String? taxNumber;
  String? receiptFooter;

  String currencySymbol = 'د.ل';
  int defaultTaxPercent = 0;

  bool printAfterSale = true;
  bool showRestaurantPhoneOnReceipt = true;
  bool showRestaurantAddressOnReceipt = true;

  String paperWidth = 'mm80';

  String? printerName;
  String? printerAddress;
  bool printerAutoConnect = false;

  bool requireConfirmBeforeDelete = false;
  bool enableSounds = true;

  late DateTime createdAt;
  DateTime? updatedAt;
}
