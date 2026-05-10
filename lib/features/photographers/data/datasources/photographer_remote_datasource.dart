import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/photographer_model.dart';

abstract class PhotographerRemoteDataSource {
  Future<List<PhotographerModel>> getPhotographers({int page = 1, String? city, String? genre});
  Future<PhotographerModel> getPhotographerById(String id);
  Future<List<PhotographerModel>> getFeaturedPhotographers();
  Future<List<PhotographerModel>> searchPhotographers(String query);
}

@Singleton(as: PhotographerRemoteDataSource)
class PhotographerRemoteDataSourceImpl implements PhotographerRemoteDataSource {
  final Dio _dio;
  PhotographerRemoteDataSourceImpl(this._dio);

  @override
  Future<List<PhotographerModel>> getPhotographers({
    int page = 1,
    String? city,
    String? genre,
  }) async {
    try {
      final response = await _dio.get(
        ApiConstants.photographers,
        queryParameters: {
          'page': page,
          if (city != null) 'city': city,
          if (genre != null) 'genre': genre,
        },
      );
      final data = response.data['data'] as List;
      return data
          .map((e) => PhotographerModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<PhotographerModel> getPhotographerById(String id) async {
    try {
      final response = await _dio.get(ApiConstants.photographerById(id));
      return PhotographerModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<List<PhotographerModel>> getFeaturedPhotographers() async {
    try {
      final response = await _dio.get(ApiConstants.featuredPhotographers);
      final data = response.data['data'] as List;
      return data
          .map((e) => PhotographerModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<List<PhotographerModel>> searchPhotographers(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.photographers,
        queryParameters: {'search': query},
      );
      final data = response.data['data'] as List;
      return data
          .map((e) => PhotographerModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  Never _handleError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      throw const NetworkException();
    }
    if (e.response?.statusCode == 401) throw const UnauthorizedException();
    final message = e.response?.data?['message'] as String? ?? 'Server error';
    throw ServerException(message: message, statusCode: e.response?.statusCode);
  }
}
