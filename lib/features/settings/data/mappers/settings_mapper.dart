import '../../domain/entities/printer_paper_width.dart';
import '../../domain/entities/restaurant_settings.dart';
import '../models/settings_isar_model.dart';

extension SettingsIsarMapper on SettingsIsarModel {
  RestaurantSettings toEntity() {
    return RestaurantSettings(
      id: id,
      restaurantName: restaurantName,
      phone: phone,
      address: address,
      taxNumber: taxNumber,
      receiptFooter: receiptFooter,
      currencySymbol: currencySymbol,
      defaultTaxPercent: defaultTaxPercent,
      printAfterSale: printAfterSale,
      showRestaurantPhoneOnReceipt: showRestaurantPhoneOnReceipt,
      showRestaurantAddressOnReceipt: showRestaurantAddressOnReceipt,
      paperWidth: paperWidth == 'mm58'
          ? PrinterPaperWidth.mm58
          : PrinterPaperWidth.mm80,
      printerName: printerName,
      printerAddress: printerAddress,
      printerAutoConnect: printerAutoConnect,
      requireConfirmBeforeDelete: requireConfirmBeforeDelete,
      enableSounds: enableSounds,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension SettingsDomainMapper on RestaurantSettings {
  SettingsIsarModel toIsarModel() {
    return SettingsIsarModel()
      ..id = id
      ..restaurantName = restaurantName.trim()
      ..phone = _clean(phone)
      ..address = _clean(address)
      ..taxNumber = _clean(taxNumber)
      ..receiptFooter = _clean(receiptFooter)
      ..currencySymbol = currencySymbol.trim().isEmpty ? 'د.ل' : currencySymbol.trim()
      ..defaultTaxPercent = defaultTaxPercent
      ..printAfterSale = printAfterSale
      ..showRestaurantPhoneOnReceipt = showRestaurantPhoneOnReceipt
      ..showRestaurantAddressOnReceipt = showRestaurantAddressOnReceipt
      ..paperWidth = paperWidth == PrinterPaperWidth.mm58 ? 'mm58' : 'mm80'
      ..printerName = _clean(printerName)
      ..printerAddress = _clean(printerAddress)
      ..printerAutoConnect = printerAutoConnect
      ..requireConfirmBeforeDelete = requireConfirmBeforeDelete
      ..enableSounds = enableSounds
      ..createdAt = createdAt
      ..updatedAt = updatedAt;
  }
}

String? _clean(String? value) {
  final result = value?.trim();
  return result == null || result.isEmpty ? null : result;
}
