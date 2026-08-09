import '../models/settings_isar_model.dart';

abstract class SettingsLocalDataSource {
  Future<SettingsIsarModel?> getSettings();
  Future<int> saveSettings(SettingsIsarModel model);
  Future<void> deleteSettings();
}
