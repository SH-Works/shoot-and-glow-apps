import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

@injectable
class GetMyBookingsUseCase implements UseCase<List<Booking>, NoParams> {
  final BookingRepository _repository;
  GetMyBookingsUseCase(this._repository);

  @override
  Future<Either<Failure, List<Booking>>> call(NoParams params) {
    return _repository.getMyBookings();
  }
}
