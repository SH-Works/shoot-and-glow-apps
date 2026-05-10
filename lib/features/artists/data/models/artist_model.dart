import '../../domain/entities/artist.dart';

class PortfolioModel extends Portfolio {
  const PortfolioModel({
    required super.id,
    required super.imageUrl,
    super.caption,
  });

  factory PortfolioModel.fromJson(Map<String, dynamic> json) {
    return PortfolioModel(
      id: json['id'] as String,
      imageUrl: json['image_url'] as String,
      caption: json['caption'] as String?,
    );
  }
}

class ArtistModel extends Artist {
  const ArtistModel({
    required super.id,
    required super.name,
    required super.bio,
    super.avatarUrl,
    required super.specialties,
    required super.rating,
    required super.reviewCount,
    required super.priceFrom,
    required super.city,
    required super.portfolio,
    required super.isAvailable,
  });

  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    return ArtistModel(
      id: json['id'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      specialties: List<String>.from(json['specialties'] as List? ?? []),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: json['review_count'] as int? ?? 0,
      priceFrom: (json['price_from'] as num?)?.toDouble() ?? 0,
      city: json['city'] as String? ?? '',
      portfolio: (json['portfolio'] as List? ?? [])
          .map((e) => PortfolioModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isAvailable: json['is_available'] as bool? ?? true,
    );
  }
}
