import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/review_model.dart';

abstract class ReviewRemoteDataSource {
  Future<List<ReviewModel>> getReviews(String providerId);
  Future<ReviewModel> createReview({
    required String providerId,
    required double rating,
    required String comment,
  });
}

@Singleton(as: ReviewRemoteDataSource)
class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final Dio _dio;
  ReviewRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ReviewModel>> getReviews(String providerId) async {
    try {
      final response = await _dio.get(ApiConstants.reviews(providerId));
      final data = response.data['data'] as List;
      return data
          .map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      _handleError(e);
    }
  }

  @override
  Future<ReviewModel> createReview({
    required String providerId,
    required double rating,
    required String comment,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.reviews(providerId),
        data: {'rating': rating, 'comment': comment},
      );
      return ReviewModel.fromJson(
          response.data['data'] as Map<String, dynamic>);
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
