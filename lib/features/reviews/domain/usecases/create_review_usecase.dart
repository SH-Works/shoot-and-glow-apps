import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review.dart';
import '../repositories/review_repository.dart';

@injectable
class CreateReviewUseCase implements UseCase<Review, CreateReviewParams> {
  final ReviewRepository _repository;
  CreateReviewUseCase(this._repository);

  @override
  Future<Either<Failure, Review>> call(CreateReviewParams params) {
    return _repository.createReview(
      providerId: params.providerId,
      rating: params.rating,
      comment: params.comment,
    );
  }
}

class CreateReviewParams extends Equatable {
  final String providerId;
  final double rating;
  final String comment;

  const CreateReviewParams({
    required this.providerId,
    required this.rating,
    required this.comment,
  });

  @override
  List<Object> get props => [providerId, rating, comment];
}
