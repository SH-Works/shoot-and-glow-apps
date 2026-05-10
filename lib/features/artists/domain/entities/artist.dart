import 'package:equatable/equatable.dart';

class Portfolio extends Equatable {
  final String id;
  final String imageUrl;
  final String? caption;

  const Portfolio({required this.id, required this.imageUrl, this.caption});

  @override
  List<Object?> get props => [id];
}

class Artist extends Equatable {
  final String id;
  final String name;
  final String bio;
  final String? avatarUrl;
  final List<String> specialties;
  final double rating;
  final int reviewCount;
  final double priceFrom;
  final String city;
  final List<Portfolio> portfolio;
  final bool isAvailable;

  const Artist({
    required this.id,
    required this.name,
    required this.bio,
    this.avatarUrl,
    required this.specialties,
    required this.rating,
    required this.reviewCount,
    required this.priceFrom,
    required this.city,
    required this.portfolio,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [id];
}
