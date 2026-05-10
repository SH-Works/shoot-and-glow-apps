import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import '../constants/api_constants.dart';
import '../constants/app_constants.dart';

@singleton
class TokenInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;

  TokenInterceptor(this._storage);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read(key: AppConstants.tokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final refreshed = await _tryRefreshToken(err.requestOptions);
      if (refreshed != null) {
        handler.resolve(refreshed);
        return;
      }
    }
    handler.next(err);
  }

  Future<Response?> _tryRefreshToken(RequestOptions originalRequest) async {
    try {
      final refreshToken = await _storage.read(key: AppConstants.refreshTokenKey);
      if (refreshToken == null) return null;

      final dio = Dio(BaseOptions(baseUrl: originalRequest.baseUrl));
      final response = await dio.post(
        ApiConstants.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      final newToken = response.data['access_token'] as String?;
      if (newToken == null) return null;

      await _storage.write(key: AppConstants.tokenKey, value: newToken);

      final retryOptions = originalRequest.copyWith(
        headers: {...originalRequest.headers, 'Authorization': 'Bearer $newToken'},
      );
      return await dio.fetch(retryOptions);
    } catch (_) {
      await _storage.deleteAll();
      return null;
    }
  }
}
