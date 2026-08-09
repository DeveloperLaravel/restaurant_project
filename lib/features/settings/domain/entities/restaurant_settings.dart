import 'package:freezed_annotation/freezed_annotation.dart';
import 'printer_paper_width.dart';

part 'restaurant_settings.freezed.dart';

@freezed
abstract class RestaurantSettings with _$RestaurantSettings {
  const factory RestaurantSettings({
    required int id,
    @Default('المطعم') String restaurantName,
    String? phone,
    String? address,
    String? taxNumber,
    String? receiptFooter,
    @Default('د.ل') String currencySymbol,
    @Default(0) int defaultTaxPercent,
    @Default(true) bool printAfterSale,
    @Default(true) bool showRestaurantPhoneOnReceipt,
    @Default(true) bool showRestaurantAddressOnReceipt,
    @Default(PrinterPaperWidth.mm80) PrinterPaperWidth paperWidth,
    String? printerName,
    String? printerAddress,
    @Default(false) bool printerAutoConnect,
    @Default(false) bool requireConfirmBeforeDelete,
    @Default(true) bool enableSounds,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _RestaurantSettings;
}
