import 'package:equatable/equatable.dart';

class PhotographyPortfolio extends Equatable {
  final String id;
  final String imageUrl;
  final String? caption;

  const PhotographyPortfolio({required this.id, required this.imageUrl, this.caption});

  @override
  List<Object?> get props => [id];
}

class Photographer extends Equatable {
  final String id;
  final String name;
  final String bio;
  final String? avatarUrl;
  final List<String> genres;
  final double rating;
  final int reviewCount;
  final double priceFrom;
  final String city;
  final List<PhotographyPortfolio> portfolio;
  final bool isAvailable;
  final List<String> equipment;

  const Photographer({
    required this.id,
    required this.name,
    required this.bio,
    this.avatarUrl,
    required this.genres,
    required this.rating,
    required this.reviewCount,
    required this.priceFrom,
    required this.city,
    required this.portfolio,
    required this.isAvailable,
    required this.equipment,
  });

  @override
  List<Object?> get props => [id];
}
