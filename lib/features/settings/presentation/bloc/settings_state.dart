import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/restaurant_settings.dart';

part 'settings_state.freezed.dart';

enum SettingsProcessStatus {
  idle,
  loading,
  saving,
  success,
  failure,
}

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    RestaurantSettings? settings,
    @Default(SettingsProcessStatus.idle) SettingsProcessStatus status,
    @Default(false) bool hasChanges,
    String? message,
  }) = _SettingsState;
}
