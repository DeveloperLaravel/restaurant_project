import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/restaurant_settings.dart';
import '../../domain/usecases/get_settings.dart';
import '../../domain/usecases/reset_settings.dart';
import '../../domain/usecases/save_settings.dart';
import 'settings_event.dart';
import 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required GetSettings getSettings,
    required SaveSettings saveSettings,
    required ResetSettings resetSettings,
  // ignore: prefer_initializing_formals
  })  : _getSettings = getSettings,
        // ignore: prefer_initializing_formals
        _saveSettings = saveSettings,
        // ignore: prefer_initializing_formals
        _resetSettings = resetSettings,
        super(const SettingsState()) {
    on<SettingsEvent>(_onEvent);
  }

  final GetSettings _getSettings;
  final SaveSettings _saveSettings;
  final ResetSettings _resetSettings;

  Future<void> _onEvent(
    SettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await event.when(
      loadRequested: () => _load(emit),
      restaurantNameChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(restaurantName: value),
      ),
      phoneChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(phone: value),
      ),
      addressChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(address: value),
      ),
      taxNumberChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(taxNumber: value),
      ),
      receiptFooterChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(receiptFooter: value),
      ),
      currencyChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(currencySymbol: value),
      ),
      taxPercentChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(defaultTaxPercent: value),
      ),
      printAfterSaleChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(printAfterSale: value),
      ),
      showPhoneChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(showRestaurantPhoneOnReceipt: value),
      ),
      showAddressChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(showRestaurantAddressOnReceipt: value),
      ),
      paperWidthChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(paperWidth: value),
      ),
      printerSelected: (name, address) async => _update(
        emit,
        (s) => s.copyWith(
          printerName: _clean(name),
          printerAddress: _clean(address),
        ),
      ),
      printerAutoConnectChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(printerAutoConnect: value),
      ),
      confirmDeleteChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(requireConfirmBeforeDelete: value),
      ),
      soundsChanged: (value) async => _update(
        emit,
        (s) => s.copyWith(enableSounds: value),
      ),
      saveRequested: () => _save(emit),
      resetRequested: () => _reset(emit),
    );
  }

  Future<void> _load(Emitter<SettingsState> emit) async {
    emit(state.copyWith(
      status: SettingsProcessStatus.loading,
      message: null,
    ));

    try {
      final settings = await _getSettings();
      emit(SettingsState(
        settings: settings,
        status: SettingsProcessStatus.idle,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SettingsProcessStatus.failure,
        message: _message(e),
      ));
    }
  }

  Future<void> _save(Emitter<SettingsState> emit) async {
    final settings = state.settings;
    if (settings == null) return;

    emit(state.copyWith(
      status: SettingsProcessStatus.saving,
      message: null,
    ));

    try {
      final saved = await _saveSettings(settings);
      emit(SettingsState(
        settings: saved,
        status: SettingsProcessStatus.success,
        hasChanges: false,
        message: 'تم حفظ الإعدادات بنجاح',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SettingsProcessStatus.failure,
        message: _message(e),
      ));
    }
  }

  Future<void> _reset(Emitter<SettingsState> emit) async {
    emit(state.copyWith(
      status: SettingsProcessStatus.saving,
      message: null,
    ));

    try {
      await _resetSettings();
      final settings = await _getSettings();

      emit(SettingsState(
        settings: settings,
        status: SettingsProcessStatus.success,
        message: 'تمت إعادة الإعدادات الافتراضية',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SettingsProcessStatus.failure,
        message: _message(e),
      ));
    }
  }

  void _update(
    Emitter<SettingsState> emit,
    RestaurantSettings Function(RestaurantSettings) transform,
  ) {
    final current = state.settings;
    if (current == null) return;

    emit(state.copyWith(
      settings: transform(current),
      hasChanges: true,
      status: SettingsProcessStatus.idle,
      message: null,
    ));
  }

  String? _clean(String? value) {
    final result = value?.trim();
    return result == null || result.isEmpty ? null : result;
  }

  String _message(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
