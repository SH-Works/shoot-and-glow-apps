part of 'artist_detail_cubit.dart';

abstract class ArtistDetailState extends Equatable {
  const ArtistDetailState();
  @override
  List<Object?> get props => [];
}

class ArtistDetailInitial extends ArtistDetailState {
  const ArtistDetailInitial();
}

class ArtistDetailLoading extends ArtistDetailState {
  const ArtistDetailLoading();
}

class ArtistDetailLoaded extends ArtistDetailState {
  final Artist artist;
  const ArtistDetailLoaded(this.artist);

  @override
  List<Object> get props => [artist];
}

class ArtistDetailError extends ArtistDetailState {
  final String message;
  const ArtistDetailError(this.message);

  @override
  List<Object> get props => [message];
}
