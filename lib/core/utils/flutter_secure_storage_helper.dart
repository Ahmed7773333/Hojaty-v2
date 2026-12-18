import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hojaty/core/constants/app_constants.dart';

class FlutterSecureStorageHelper {
  static const _storage = FlutterSecureStorage();
  static String? _cachedToken;
  static bool _isCacheLoaded = false;

  static Future<void> saveToken(String token) async {
    await _storage.write(key: AppConstants.authTokenKey, value: token);
    _cachedToken = token;
    _isCacheLoaded = true;
  }

  static Future<String?> getToken() async {
    if (_isCacheLoaded) return _cachedToken;
    final token = await _storage.read(key: AppConstants.authTokenKey);
    if (!_isCacheLoaded) {
      _cachedToken = token;
      _isCacheLoaded = true;
    }
    return _cachedToken;
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: AppConstants.authTokenKey);
    _cachedToken = null;
    _isCacheLoaded = true;
  }
}
