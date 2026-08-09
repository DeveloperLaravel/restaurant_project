import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/printer_paper_width.dart';

part 'settings_event.freezed.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.loadRequested() = _LoadRequested;
  const factory SettingsEvent.restaurantNameChanged(String value) = _RestaurantNameChanged;
  const factory SettingsEvent.phoneChanged(String value) = _PhoneChanged;
  const factory SettingsEvent.addressChanged(String value) = _AddressChanged;
  const factory SettingsEvent.taxNumberChanged(String value) = _TaxNumberChanged;
  const factory SettingsEvent.receiptFooterChanged(String value) = _ReceiptFooterChanged;
  const factory SettingsEvent.currencyChanged(String value) = _CurrencyChanged;
  const factory SettingsEvent.taxPercentChanged(int value) = _TaxPercentChanged;
  const factory SettingsEvent.printAfterSaleChanged(bool value) = _PrintAfterSaleChanged;
  const factory SettingsEvent.showPhoneChanged(bool value) = _ShowPhoneChanged;
  const factory SettingsEvent.showAddressChanged(bool value) = _ShowAddressChanged;
  const factory SettingsEvent.paperWidthChanged(PrinterPaperWidth value) = _PaperWidthChanged;
  const factory SettingsEvent.printerSelected({String? name, String? address}) = _PrinterSelected;
  const factory SettingsEvent.printerAutoConnectChanged(bool value) = _PrinterAutoConnectChanged;
  const factory SettingsEvent.confirmDeleteChanged(bool value) = _ConfirmDeleteChanged;
  const factory SettingsEvent.soundsChanged(bool value) = _SoundsChanged;
  const factory SettingsEvent.saveRequested() = _SaveRequested;
  const factory SettingsEvent.resetRequested() = _ResetRequested;
}
