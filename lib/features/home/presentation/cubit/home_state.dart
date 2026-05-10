part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<Artist> featuredArtists;
  final List<Photographer> featuredPhotographers;

  const HomeLoaded({
    required this.featuredArtists,
    required this.featuredPhotographers,
  });

  @override
  List<Object> get props => [featuredArtists, featuredPhotographers];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
