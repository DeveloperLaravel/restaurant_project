import 'package:freezed_annotation/freezed_annotation.dart';

part 'printer_device.freezed.dart';

@freezed
abstract class PrinterDevice with _$PrinterDevice {
  const factory PrinterDevice({
    required String name,
    required String address,
    @Default(false) bool isConnected,
  }) = _PrinterDevice;
}
