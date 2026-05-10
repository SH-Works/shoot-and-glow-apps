import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getProfile();
  Future<UserProfileModel> updateProfile(Map<String, dynamic> data);
  Future<String> uploadProfilePhoto(String filePath);
}

@Singleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final Dio _dio;
  ProfileRemoteDataSourceImpl(this._dio);

  @override
  Future<UserProfileModel> getProfile() async {
    try {
      final response = await _dio.get(ApiConstants.profile);
      return UserProfileModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<UserProfileModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dio.put(ApiConstants.profile, data: data);
      return UserProfileModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<String> uploadProfilePhoto(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'photo': await MultipartFile.fromFile(filePath),
      });
      final response = await _dio.post(
        ApiConstants.uploadProfilePhoto,
        data: formData,
      );
      return response.data['data']['url'] as String;
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Never _handleError(DioException e) {
    if (e.type == DioExceptionType.connectionError) throw const NetworkException();
    if (e.response?.statusCode == 401) throw const UnauthorizedException();
    final message = e.response?.data?['message'] as String? ?? 'Server error';
    throw ServerException(message: message);
  }
}
