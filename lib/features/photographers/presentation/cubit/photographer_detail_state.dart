part of 'photographer_detail_cubit.dart';

abstract class PhotographerDetailState extends Equatable {
  const PhotographerDetailState();
  @override
  List<Object?> get props => [];
}

class PhotographerDetailInitial extends PhotographerDetailState {
  const PhotographerDetailInitial();
}

class PhotographerDetailLoading extends PhotographerDetailState {
  const PhotographerDetailLoading();
}

class PhotographerDetailLoaded extends PhotographerDetailState {
  final Photographer photographer;
  const PhotographerDetailLoaded(this.photographer);

  @override
  List<Object> get props => [photographer];
}

class PhotographerDetailError extends PhotographerDetailState {
  final String message;
  const PhotographerDetailError(this.message);

  @override
  List<Object> get props => [message];
}
