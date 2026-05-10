import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/artist.dart';
import '../repositories/artist_repository.dart';

@injectable
class SearchArtistsUseCase implements UseCase<List<Artist>, SearchArtistsParams> {
  final ArtistRepository _repository;
  SearchArtistsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Artist>>> call(SearchArtistsParams params) {
    return _repository.searchArtists(params.query);
  }
}

class SearchArtistsParams extends Equatable {
  final String query;
  const SearchArtistsParams(this.query);

  @override
  List<Object> get props => [query];
}
