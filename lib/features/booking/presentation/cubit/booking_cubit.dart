import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/booking.dart';
import '../../domain/usecases/cancel_booking_usecase.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_available_slots_usecase.dart';
import '../../domain/usecases/get_my_bookings_usecase.dart';

part 'booking_state.dart';

@injectable
class BookingCubit extends Cubit<BookingState> {
  final GetAvailableSlotsUseCase _getSlotsUseCase;
  final CreateBookingUseCase _createBookingUseCase;
  final GetMyBookingsUseCase _getMyBookingsUseCase;
  final CancelBookingUseCase _cancelBookingUseCase;

  BookingCubit(
    this._getSlotsUseCase,
    this._createBookingUseCase,
    this._getMyBookingsUseCase,
    this._cancelBookingUseCase,
  ) : super(const BookingInitial());

  Future<void> loadAvailableSlots(String providerId, DateTime date) async {
    emit(const BookingSlotsLoading());
    final result = await _getSlotsUseCase(
      GetSlotsParams(providerId: providerId, date: date),
    );
    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (slots) => emit(BookingSlotsLoaded(slots)),
    );
  }

  Future<void> createBooking({
    required String providerId,
    required String providerType,
    required String slotId,
    required DateTime scheduledAt,
    String? notes,
  }) async {
    emit(const BookingCreating());
    final result = await _createBookingUseCase(
      CreateBookingParams(
        providerId: providerId,
        providerType: providerType,
        slotId: slotId,
        scheduledAt: scheduledAt,
        notes: notes,
      ),
    );
    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (booking) => emit(BookingCreated(booking)),
    );
  }

  Future<void> loadMyBookings() async {
    emit(const BookingListLoading());
    final result = await _getMyBookingsUseCase(const NoParams());
    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (bookings) => emit(BookingListLoaded(bookings)),
    );
  }

  Future<void> cancelBooking(String bookingId) async {
    final result = await _cancelBookingUseCase(CancelBookingParams(bookingId));
    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (_) => loadMyBookings(),
    );
  }
}
