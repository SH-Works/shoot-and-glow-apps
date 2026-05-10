import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/photographer.dart';
import '../../domain/repositories/photographer_repository.dart';
import '../datasources/photographer_remote_datasource.dart';

@Singleton(as: PhotographerRepository)
class PhotographerRepositoryImpl implements PhotographerRepository {
  final PhotographerRemoteDataSource _remote;
  PhotographerRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Photographer>>> getPhotographers({
    int page = 1,
    String? city,
    String? genre,
  }) async {
    try {
      final list =
          await _remote.getPhotographers(page: page, city: city, genre: genre);
      return Right(list);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Photographer>> getPhotographerById(String id) async {
    try {
      final p = await _remote.getPhotographerById(id);
      return Right(p);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Photographer>>> getFeaturedPhotographers() async {
    try {
      final list = await _remote.getFeaturedPhotographers();
      return Right(list);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Photographer>>> searchPhotographers(
      String query) async {
    try {
      final list = await _remote.searchPhotographers(query);
      return Right(list);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
