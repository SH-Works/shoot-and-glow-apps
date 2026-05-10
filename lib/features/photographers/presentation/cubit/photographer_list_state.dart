part of 'photographer_list_cubit.dart';

abstract class PhotographerListState extends Equatable {
  const PhotographerListState();
  @override
  List<Object?> get props => [];
}

class PhotographerListInitial extends PhotographerListState {
  const PhotographerListInitial();
}

class PhotographerListLoading extends PhotographerListState {
  const PhotographerListLoading();
}

class PhotographerListLoaded extends PhotographerListState {
  final List<Photographer> photographers;
  const PhotographerListLoaded(this.photographers);

  @override
  List<Object> get props => [photographers];
}

class PhotographerListError extends PhotographerListState {
  final String message;
  const PhotographerListError(this.message);

  @override
  List<Object> get props => [message];
}
