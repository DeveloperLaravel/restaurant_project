import 'package:injectable/injectable.dart';
import '../entities/restaurant_settings.dart';
import '../repositories/settings_repository.dart';

@lazySingleton
class GetSettings {
  const GetSettings(this._repository);
  final SettingsRepository _repository;

  Future<RestaurantSettings> call() => _repository.getSettings();
}
