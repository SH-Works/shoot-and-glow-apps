import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/review.dart';
import '../../domain/usecases/create_review_usecase.dart';
import '../../domain/usecases/get_reviews_usecase.dart';

part 'review_state.dart';

@injectable
class ReviewCubit extends Cubit<ReviewState> {
  final GetReviewsUseCase _getReviewsUseCase;
  final CreateReviewUseCase _createReviewUseCase;

  ReviewCubit(this._getReviewsUseCase, this._createReviewUseCase)
      : super(const ReviewInitial());

  Future<void> loadReviews(String providerId) async {
    emit(const ReviewLoading());
    final result = await _getReviewsUseCase(GetReviewsParams(providerId));
    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (reviews) => emit(ReviewLoaded(reviews)),
    );
  }

  Future<void> createReview({
    required String providerId,
    required double rating,
    required String comment,
  }) async {
    emit(const ReviewSubmitting());
    final result = await _createReviewUseCase(
      CreateReviewParams(
          providerId: providerId, rating: rating, comment: comment),
    );
    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (_) => loadReviews(providerId),
    );
  }
}
