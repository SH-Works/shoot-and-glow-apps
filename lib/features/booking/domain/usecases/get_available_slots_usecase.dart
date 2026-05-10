import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

@injectable
class GetAvailableSlotsUseCase
    implements UseCase<List<TimeSlot>, GetSlotsParams> {
  final BookingRepository _repository;
  GetAvailableSlotsUseCase(this._repository);

  @override
  Future<Either<Failure, List<TimeSlot>>> call(GetSlotsParams params) {
    return _repository.getAvailableSlots(params.providerId, params.date);
  }
}

class GetSlotsParams extends Equatable {
  final String providerId;
  final DateTime date;
  const GetSlotsParams({required this.providerId, required this.date});

  @override
  List<Object> get props => [providerId, date];
}
