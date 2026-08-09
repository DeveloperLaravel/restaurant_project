import '../entities/restaurant_settings.dart';

abstract class SettingsRepository {
  Future<RestaurantSettings> getSettings();
  Future<RestaurantSettings> saveSettings(RestaurantSettings settings);
  Future<void> resetSettings();
}
