import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/booking.dart';

abstract class BookingRepository {
  Future<Either<Failure, List<TimeSlot>>> getAvailableSlots(
    String providerId,
    DateTime date,
  );
  Future<Either<Failure, Booking>> createBooking({
    required String providerId,
    required String providerType,
    required String slotId,
    required DateTime scheduledAt,
    String? notes,
  });
  Future<Either<Failure, List<Booking>>> getMyBookings();
  Future<Either<Failure, Booking>> getBookingById(String id);
  Future<Either<Failure, void>> cancelBooking(String id);
}
