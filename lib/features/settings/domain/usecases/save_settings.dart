import 'package:injectable/injectable.dart';
import '../entities/restaurant_settings.dart';
import '../repositories/settings_repository.dart';

@lazySingleton
class SaveSettings {
  const SaveSettings(this._repository);
  final SettingsRepository _repository;

  Future<RestaurantSettings> call(RestaurantSettings settings) {
    if (settings.restaurantName.trim().isEmpty) {
      throw Exception('اسم المطعم مطلوب');
    }
    if (settings.defaultTaxPercent < 0 || settings.defaultTaxPercent > 100) {
      throw Exception('نسبة الضريبة يجب أن تكون بين 0 و 100');
    }
    return _repository.saveSettings(settings);
  }
}
