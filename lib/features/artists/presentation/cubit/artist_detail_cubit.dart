import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/artist.dart';
import '../../domain/usecases/get_artist_by_id_usecase.dart';

part 'artist_detail_state.dart';

@injectable
class ArtistDetailCubit extends Cubit<ArtistDetailState> {
  final GetArtistByIdUseCase _getArtistByIdUseCase;
  ArtistDetailCubit(this._getArtistByIdUseCase) : super(const ArtistDetailInitial());

  Future<void> loadArtist(String id) async {
    emit(const ArtistDetailLoading());
    final result = await _getArtistByIdUseCase(ArtistIdParams(id));
    result.fold(
      (failure) => emit(ArtistDetailError(failure.message)),
      (artist) => emit(ArtistDetailLoaded(artist)),
    );
  }
}
