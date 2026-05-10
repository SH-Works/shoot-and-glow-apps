import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/booking_repository.dart';

@injectable
class CancelBookingUseCase implements UseCase<void, CancelBookingParams> {
  final BookingRepository _repository;
  CancelBookingUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(CancelBookingParams params) {
    return _repository.cancelBooking(params.bookingId);
  }
}

class CancelBookingParams extends Equatable {
  final String bookingId;
  const CancelBookingParams(this.bookingId);

  @override
  List<Object> get props => [bookingId];
}
