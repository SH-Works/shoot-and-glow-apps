import 'package:equatable/equatable.dart';

class Review extends Equatable {
  final String id;
  final String customerId;
  final String customerName;
  final String? customerAvatarUrl;
  final String providerId;
  final double rating;
  final String comment;
  final DateTime createdAt;

  const Review({
    required this.id,
    required this.customerId,
    required this.customerName,
    this.customerAvatarUrl,
    required this.providerId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id];
}
