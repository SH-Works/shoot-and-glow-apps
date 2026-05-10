import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/photographer.dart';

abstract class PhotographerRepository {
  Future<Either<Failure, List<Photographer>>> getPhotographers({
    int page = 1,
    String? city,
    String? genre,
  });
  Future<Either<Failure, Photographer>> getPhotographerById(String id);
  Future<Either<Failure, List<Photographer>>> getFeaturedPhotographers();
  Future<Either<Failure, List<Photographer>>> searchPhotographers(String query);
}
