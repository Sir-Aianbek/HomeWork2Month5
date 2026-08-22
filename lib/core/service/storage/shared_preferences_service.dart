import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@LazySingleton()
class SharedPreferencesService {
  const SharedPreferencesService(
      this.sharedPreferences,
      );

  final SharedPreferences sharedPreferences;

  Future<void> save(
      String key,
      String value,
      ) async {
    await sharedPreferences.setString(
      key,
      value,
    );
  }

  Future<void> saveBool(
      String key,
      bool value,
      ) async {
    await sharedPreferences.setBool(
      key,
      value,
    );
  }

  String? get(
      String key,
      ) {
    return sharedPreferences.getString(key);
  }

  bool getBool(
      String key,
      ) {
    return sharedPreferences.getBool(key) ?? false;
  }

  Future<void> delete(
      String key,
      ) async {
    await sharedPreferences.remove(key);
  }

  Future<void> deleteAll() async {
    await sharedPreferences.clear();
  }
}