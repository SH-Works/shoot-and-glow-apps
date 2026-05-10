import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/photographer.dart';
import '../repositories/photographer_repository.dart';

@injectable
class GetPhotographerByIdUseCase
    implements UseCase<Photographer, PhotographerIdParams> {
  final PhotographerRepository _repository;
  GetPhotographerByIdUseCase(this._repository);

  @override
  Future<Either<Failure, Photographer>> call(PhotographerIdParams params) {
    return _repository.getPhotographerById(params.id);
  }
}

class PhotographerIdParams extends Equatable {
  final String id;
  const PhotographerIdParams(this.id);

  @override
  List<Object> get props => [id];
}
