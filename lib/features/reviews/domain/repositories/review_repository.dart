import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/review.dart';

abstract class ReviewRepository {
  Future<Either<Failure, List<Review>>> getReviews(String providerId);
  Future<Either<Failure, Review>> createReview({
    required String providerId,
    required double rating,
    required String comment,
  });
}
