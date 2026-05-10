import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/artist.dart';
import '../../domain/repositories/artist_repository.dart';
import '../datasources/artist_remote_datasource.dart';

@Singleton(as: ArtistRepository)
class ArtistRepositoryImpl implements ArtistRepository {
  final ArtistRemoteDataSource _remote;
  ArtistRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<Artist>>> getArtists({
    int page = 1,
    String? city,
    String? specialty,
  }) async {
    try {
      final artists = await _remote.getArtists(page: page, city: city, specialty: specialty);
      return Right(artists);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on UnauthorizedException {
      return const Left(UnauthorizedFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Artist>> getArtistById(String id) async {
    try {
      final artist = await _remote.getArtistById(id);
      return Right(artist);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Artist>>> getFeaturedArtists() async {
    try {
      final artists = await _remote.getFeaturedArtists();
      return Right(artists);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Artist>>> searchArtists(String query) async {
    try {
      final artists = await _remote.searchArtists(query);
      return Right(artists);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
