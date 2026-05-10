import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../artists/domain/entities/artist.dart';
import '../../../artists/domain/usecases/get_featured_artists_usecase.dart';
import '../../../photographers/domain/entities/photographer.dart';
import '../../../photographers/domain/usecases/get_featured_photographers_usecase.dart';
import '../../../../core/usecases/usecase.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetFeaturedArtistsUseCase _getFeaturedArtistsUseCase;
  final GetFeaturedPhotographersUseCase _getFeaturedPhotographersUseCase;

  HomeCubit(
    this._getFeaturedArtistsUseCase,
    this._getFeaturedPhotographersUseCase,
  ) : super(const HomeInitial());

  Future<void> loadHome() async {
    emit(const HomeLoading());
    final artistsResult = await _getFeaturedArtistsUseCase(const NoParams());
    final photographersResult =
        await _getFeaturedPhotographersUseCase(const NoParams());

    artistsResult.fold(
      (failure) => emit(HomeError(failure.message)),
      (artists) {
        photographersResult.fold(
          (failure) => emit(HomeError(failure.message)),
          (photographers) => emit(HomeLoaded(
            featuredArtists: artists,
            featuredPhotographers: photographers,
          )),
        );
      },
    );
  }
}
