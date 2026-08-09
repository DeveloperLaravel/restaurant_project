import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';

import '../models/settings_isar_model.dart';
import 'settings_local_data_source.dart';

@LazySingleton(as: SettingsLocalDataSource)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  const SettingsLocalDataSourceImpl(this._isar);

  final Isar _isar;

  @override
  Future<SettingsIsarModel?> getSettings() {
    return _isar.settingsIsarModels.get(1);
  }

  @override
  Future<int> saveSettings(SettingsIsarModel model) {
    return _isar.writeTxn(() => _isar.settingsIsarModels.put(model));
  }

  @override
  Future<void> deleteSettings() async {
    await _isar.writeTxn(() => _isar.settingsIsarModels.delete(1));
  }
}
