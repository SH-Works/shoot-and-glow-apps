import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/artist.dart';
import '../../domain/usecases/get_artists_usecase.dart';
import '../../domain/usecases/search_artists_usecase.dart';

part 'artist_list_state.dart';

@injectable
class ArtistListCubit extends Cubit<ArtistListState> {
  final GetArtistsUseCase _getArtistsUseCase;
  final SearchArtistsUseCase _searchArtistsUseCase;

  ArtistListCubit(this._getArtistsUseCase, this._searchArtistsUseCase)
      : super(const ArtistListInitial());

  Future<void> loadArtists({String? city, String? specialty}) async {
    emit(const ArtistListLoading());
    final result = await _getArtistsUseCase(
      GetArtistsParams(city: city, specialty: specialty),
    );
    result.fold(
      (failure) => emit(ArtistListError(failure.message)),
      (artists) => emit(ArtistListLoaded(artists)),
    );
  }

  Future<void> searchArtists(String query) async {
    if (query.trim().isEmpty) {
      loadArtists();
      return;
    }
    emit(const ArtistListLoading());
    final result = await _searchArtistsUseCase(SearchArtistsParams(query));
    result.fold(
      (failure) => emit(ArtistListError(failure.message)),
      (artists) => emit(ArtistListLoaded(artists)),
    );
  }
}
