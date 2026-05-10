import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';

abstract class AuthLocalDataSource {
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<String?> getAccessToken();
  Future<void> clearTokens();
}

@Singleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _storage;
  AuthLocalDataSourceImpl(this._storage);

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await Future.wait([
        _storage.write(key: AppConstants.tokenKey, value: accessToken),
        _storage.write(key: AppConstants.refreshTokenKey, value: refreshToken),
      ]);
    } catch (_) {
      throw const CacheException(message: 'Failed to save tokens');
    }
  }

  @override
  Future<String?> getAccessToken() async {
    return _storage.read(key: AppConstants.tokenKey);
  }

  @override
  Future<void> clearTokens() async {
    try {
      await _storage.deleteAll();
    } catch (_) {
      throw const CacheException(message: 'Failed to clear tokens');
    }
  }
}
