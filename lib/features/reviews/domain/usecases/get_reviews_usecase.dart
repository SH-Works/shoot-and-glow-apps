import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/review.dart';
import '../repositories/review_repository.dart';

@injectable
class GetReviewsUseCase implements UseCase<List<Review>, GetReviewsParams> {
  final ReviewRepository _repository;
  GetReviewsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Review>>> call(GetReviewsParams params) {
    return _repository.getReviews(params.providerId);
  }
}

class GetReviewsParams extends Equatable {
  final String providerId;
  const GetReviewsParams(this.providerId);

  @override
  List<Object> get props => [providerId];
}
