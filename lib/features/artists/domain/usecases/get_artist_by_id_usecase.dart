import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/artist.dart';
import '../repositories/artist_repository.dart';

@injectable
class GetArtistByIdUseCase implements UseCase<Artist, ArtistIdParams> {
  final ArtistRepository _repository;
  GetArtistByIdUseCase(this._repository);

  @override
  Future<Either<Failure, Artist>> call(ArtistIdParams params) {
    return _repository.getArtistById(params.id);
  }
}

class ArtistIdParams extends Equatable {
  final String id;
  const ArtistIdParams(this.id);

  @override
  List<Object> get props => [id];
}
