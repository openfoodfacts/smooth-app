import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

/// Simulates a failed write while preserving the other stored values
class FailingPreferencesStore extends SharedPreferencesStorePlatform {
  FailingPreferencesStore(this.delegate, this.failedKey);

  final SharedPreferencesStorePlatform delegate;
  final String failedKey;

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      key == failedKey
      ? Future<bool>.value(false)
      : delegate.setValue(valueType, key, value);

  @override
  Future<bool> remove(String key) => delegate.remove(key);

  @override
  Future<bool> clear() => delegate.clear();

  @override
  Future<Map<String, Object>> getAll() => delegate.getAll();
}
