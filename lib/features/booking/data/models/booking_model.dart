import '../../domain/entities/booking.dart';

class TimeSlotModel extends TimeSlot {
  const TimeSlotModel({
    required super.id,
    required super.startTime,
    required super.endTime,
    required super.isAvailable,
  });

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    return TimeSlotModel(
      id: json['id'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: DateTime.parse(json['end_time'] as String),
      isAvailable: json['is_available'] as bool? ?? true,
    );
  }
}

class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.customerId,
    required super.providerId,
    required super.providerType,
    required super.providerName,
    super.providerAvatarUrl,
    required super.scheduledAt,
    super.endAt,
    required super.totalPrice,
    required super.status,
    super.notes,
    required super.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      customerId: json['customer_id'] as String,
      providerId: json['provider_id'] as String,
      providerType: json['provider_type'] as String,
      providerName: json['provider_name'] as String,
      providerAvatarUrl: json['provider_avatar_url'] as String?,
      scheduledAt: DateTime.parse(json['scheduled_at'] as String),
      endAt: json['end_at'] != null
          ? DateTime.parse(json['end_at'] as String)
          : null,
      totalPrice: (json['total_price'] as num).toDouble(),
      status: _parseStatus(json['status'] as String),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  static BookingStatus _parseStatus(String status) {
    switch (status) {
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'completed':
        return BookingStatus.completed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }

  Map<String, dynamic> toJson() => {
        'provider_id': providerId,
        'provider_type': providerType,
        'scheduled_at': scheduledAt.toIso8601String(),
        if (notes != null) 'notes': notes,
      };
}
