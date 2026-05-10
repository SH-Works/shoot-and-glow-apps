part of 'artist_list_cubit.dart';

abstract class ArtistListState extends Equatable {
  const ArtistListState();
  @override
  List<Object?> get props => [];
}

class ArtistListInitial extends ArtistListState {
  const ArtistListInitial();
}

class ArtistListLoading extends ArtistListState {
  const ArtistListLoading();
}

class ArtistListLoaded extends ArtistListState {
  final List<Artist> artists;
  const ArtistListLoaded(this.artists);

  @override
  List<Object> get props => [artists];
}

class ArtistListError extends ArtistListState {
  final String message;
  const ArtistListError(this.message);

  @override
  List<Object> get props => [message];
}
