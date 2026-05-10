import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

@injectable
class CreateBookingUseCase implements UseCase<Booking, CreateBookingParams> {
  final BookingRepository _repository;
  CreateBookingUseCase(this._repository);

  @override
  Future<Either<Failure, Booking>> call(CreateBookingParams params) {
    return _repository.createBooking(
      providerId: params.providerId,
      providerType: params.providerType,
      slotId: params.slotId,
      scheduledAt: params.scheduledAt,
      notes: params.notes,
    );
  }
}

class CreateBookingParams extends Equatable {
  final String providerId;
  final String providerType;
  final String slotId;
  final DateTime scheduledAt;
  final String? notes;

  const CreateBookingParams({
    required this.providerId,
    required this.providerType,
    required this.slotId,
    required this.scheduledAt,
    this.notes,
  });

  @override
  List<Object?> get props => [providerId, providerType, slotId, scheduledAt, notes];
}
