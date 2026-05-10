part of 'booking_cubit.dart';

abstract class BookingState extends Equatable {
  const BookingState();
  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingSlotsLoading extends BookingState {
  const BookingSlotsLoading();
}

class BookingSlotsLoaded extends BookingState {
  final List<TimeSlot> slots;
  const BookingSlotsLoaded(this.slots);

  @override
  List<Object> get props => [slots];
}

class BookingCreating extends BookingState {
  const BookingCreating();
}

class BookingCreated extends BookingState {
  final Booking booking;
  const BookingCreated(this.booking);

  @override
  List<Object> get props => [booking];
}

class BookingListLoading extends BookingState {
  const BookingListLoading();
}

class BookingListLoaded extends BookingState {
  final List<Booking> bookings;
  const BookingListLoaded(this.bookings);

  @override
  List<Object> get props => [bookings];
}

class BookingError extends BookingState {
  final String message;
  const BookingError(this.message);

  @override
  List<Object> get props => [message];
}
