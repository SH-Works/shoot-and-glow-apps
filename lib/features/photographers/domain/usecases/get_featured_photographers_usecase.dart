import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/photographer.dart';
import '../repositories/photographer_repository.dart';

@injectable
class GetFeaturedPhotographersUseCase
    implements UseCase<List<Photographer>, NoParams> {
  final PhotographerRepository _repository;
  GetFeaturedPhotographersUseCase(this._repository);

  @override
  Future<Either<Failure, List<Photographer>>> call(NoParams params) {
    return _repository.getFeaturedPhotographers();
  }
}
