import 'package:injectable/injectable.dart';

import '../../domain/entities/restaurant_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';
import '../mappers/settings_mapper.dart';
import '../models/settings_isar_model.dart';

@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._local);

  final SettingsLocalDataSource _local;

  @override
  Future<RestaurantSettings> getSettings() async {
    final existing = await _local.getSettings();
    if (existing != null) return existing.toEntity();

    final defaults = SettingsIsarModel()
      ..id = 1
      ..restaurantName = 'المطعم'
      ..currencySymbol = 'د.ل'
      ..defaultTaxPercent = 0
      ..printAfterSale = true
      ..paperWidth = 'mm80'
      ..createdAt = DateTime.now();

    await _local.saveSettings(defaults);
    return defaults.toEntity();
  }

  @override
  Future<RestaurantSettings> saveSettings(RestaurantSettings settings) async {
    final model = settings.copyWith(updatedAt: DateTime.now()).toIsarModel();
    await _local.saveSettings(model);

    final saved = await _local.getSettings();
    if (saved == null) throw Exception('تعذر حفظ الإعدادات');

    return saved.toEntity();
  }

  @override
  Future<void> resetSettings() async {
    await _local.deleteSettings();
    await getSettings();
  }
}
