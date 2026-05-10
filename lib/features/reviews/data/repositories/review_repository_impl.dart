import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/review.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_remote_datasource.dart';

@Singleton(as: ReviewRepository)
class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource _remote;
  ReviewRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Review>>> getReviews(String providerId) async {
    try {
      final reviews = await _remote.getReviews(providerId);
      return Right(reviews);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Review>> createReview({
    required String providerId,
    required double rating,
    required String comment,
  }) async {
    try {
      final review = await _remote.createReview(
        providerId: providerId,
        rating: rating,
        comment: comment,
      );
      return Right(review);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
