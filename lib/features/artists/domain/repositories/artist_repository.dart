import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/artist.dart';

abstract class ArtistRepository {
  Future<Either<Failure, List<Artist>>> getArtists({
    int page = 1,
    String? city,
    String? specialty,
  });
  Future<Either<Failure, Artist>> getArtistById(String id);
  Future<Either<Failure, List<Artist>>> getFeaturedArtists();
  Future<Either<Failure, List<Artist>>> searchArtists(String query);
}
