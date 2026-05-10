import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';

@Singleton(as: BookingRepository)
class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource _remote;
  BookingRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, List<TimeSlot>>> getAvailableSlots(
    String providerId,
    DateTime date,
  ) async {
    try {
      final slots = await _remote.getAvailableSlots(providerId, date);
      return Right(slots);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Booking>> createBooking({
    required String providerId,
    required String providerType,
    required String slotId,
    required DateTime scheduledAt,
    String? notes,
  }) async {
    try {
      final booking = await _remote.createBooking({
        'provider_id': providerId,
        'provider_type': providerType,
        'slot_id': slotId,
        'scheduled_at': scheduledAt.toIso8601String(),
        if (notes != null) 'notes': notes,
      });
      return Right(booking);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Booking>>> getMyBookings() async {
    try {
      final bookings = await _remote.getMyBookings();
      return Right(bookings);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Booking>> getBookingById(String id) async {
    try {
      final booking = await _remote.getBookingById(id);
      return Right(booking);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> cancelBooking(String id) async {
    try {
      await _remote.cancelBooking(id);
      return const Right(null);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
