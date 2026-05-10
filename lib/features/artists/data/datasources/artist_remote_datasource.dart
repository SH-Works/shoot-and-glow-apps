import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/artist_model.dart';

abstract class ArtistRemoteDataSource {
  Future<List<ArtistModel>> getArtists({int page = 1, String? city, String? specialty});
  Future<ArtistModel> getArtistById(String id);
  Future<List<ArtistModel>> getFeaturedArtists();
  Future<List<ArtistModel>> searchArtists(String query);
}

@Singleton(as: ArtistRemoteDataSource)
class ArtistRemoteDataSourceImpl implements ArtistRemoteDataSource {
  final Dio _dio;
  ArtistRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ArtistModel>> getArtists({
    int page = 1,
    String? city,
    String? specialty,
  }) async {
    try {
      final response = await _dio.get(
        ApiConstants.artists,
        queryParameters: {
          'page': page,
          if (city != null) 'city': city,
          if (specialty != null) 'specialty': specialty,
        },
      );
      final data = response.data['data'] as List;
      return data.map((e) => ArtistModel.fromJson(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<ArtistModel> getArtistById(String id) async {
    try {
      final response = await _dio.get(ApiConstants.artistById(id));
      return ArtistModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<List<ArtistModel>> getFeaturedArtists() async {
    try {
      final response = await _dio.get(ApiConstants.featuredArtists);
      final data = response.data['data'] as List;
      return data.map((e) => ArtistModel.fromJson(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<List<ArtistModel>> searchArtists(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.artists,
        queryParameters: {'search': query},
      );
      final data = response.data['data'] as List;
      return data.map((e) => ArtistModel.fromJson(e as Map<String, dynamic>)).toList();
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
