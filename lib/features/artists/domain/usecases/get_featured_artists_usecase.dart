import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/artist.dart';
import '../repositories/artist_repository.dart';

@injectable
class GetFeaturedArtistsUseCase implements UseCase<List<Artist>, NoParams> {
  final ArtistRepository _repository;
  GetFeaturedArtistsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Artist>>> call(NoParams params) {
    return _repository.getFeaturedArtists();
  }
}
