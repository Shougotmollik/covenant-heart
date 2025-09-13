import 'package:shared_preferences/shared_preferences.dart';
import '../constants/credential.dart';


class AppPreferences {
  final SharedPreferencesWithCache _sharedPreferencesWithCache;
  AppPreferences(this._sharedPreferencesWithCache);

  Future<void> saveCredentials({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _sharedPreferencesWithCache.setString(AppCredentials.accessTokenKey, accessToken);
    await _sharedPreferencesWithCache.setString(AppCredentials.refreshTokenKey, refreshToken);
  }
  String? get accessToken => _sharedPreferencesWithCache.getString(AppCredentials.accessTokenKey);
  String? get refreshToken => _sharedPreferencesWithCache.getString(AppCredentials.refreshTokenKey);

  Future<void> clearCredentials() async {
    await _sharedPreferencesWithCache.remove(AppCredentials.accessTokenKey);
    await _sharedPreferencesWithCache.remove(AppCredentials.refreshTokenKey);
  }
}
