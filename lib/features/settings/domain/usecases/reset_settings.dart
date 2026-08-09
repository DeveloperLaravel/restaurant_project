import 'package:injectable/injectable.dart';
import '../repositories/settings_repository.dart';

@lazySingleton
class ResetSettings {
  const ResetSettings(this._repository);
  final SettingsRepository _repository;

  Future<void> call() => _repository.resetSettings();
}
