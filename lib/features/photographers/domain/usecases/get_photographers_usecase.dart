import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/photographer.dart';
import '../repositories/photographer_repository.dart';

@injectable
class GetPhotographersUseCase
    implements UseCase<List<Photographer>, GetPhotographersParams> {
  final PhotographerRepository _repository;
  GetPhotographersUseCase(this._repository);

  @override
  Future<Either<Failure, List<Photographer>>> call(GetPhotographersParams params) {
    return _repository.getPhotographers(
      page: params.page,
      city: params.city,
      genre: params.genre,
    );
  }
}

class GetPhotographersParams extends Equatable {
  final int page;
  final String? city;
  final String? genre;
  const GetPhotographersParams({this.page = 1, this.city, this.genre});

  @override
  List<Object?> get props => [page, city, genre];
}
