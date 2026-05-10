import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/artist.dart';
import '../repositories/artist_repository.dart';

@injectable
class GetArtistsUseCase implements UseCase<List<Artist>, GetArtistsParams> {
  final ArtistRepository _repository;
  GetArtistsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Artist>>> call(GetArtistsParams params) {
    return _repository.getArtists(
      page: params.page,
      city: params.city,
      specialty: params.specialty,
    );
  }
}

class GetArtistsParams extends Equatable {
  final int page;
  final String? city;
  final String? specialty;

  const GetArtistsParams({this.page = 1, this.city, this.specialty});

  @override
  List<Object?> get props => [page, city, specialty];
}
