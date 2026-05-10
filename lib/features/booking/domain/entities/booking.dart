import 'package:equatable/equatable.dart';

class TimeSlot extends Equatable {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final bool isAvailable;

  const TimeSlot({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [id];
}

enum BookingStatus { pending, confirmed, completed, cancelled }

class Booking extends Equatable {
  final String id;
  final String customerId;
  final String providerId;
  final String providerType;
  final String providerName;
  final String? providerAvatarUrl;
  final DateTime scheduledAt;
  final DateTime? endAt;
  final double totalPrice;
  final BookingStatus status;
  final String? notes;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.customerId,
    required this.providerId,
    required this.providerType,
    required this.providerName,
    this.providerAvatarUrl,
    required this.scheduledAt,
    this.endAt,
    required this.totalPrice,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id];
}
