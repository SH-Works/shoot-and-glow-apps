import '../../domain/entities/photographer.dart';

class PhotographyPortfolioModel extends PhotographyPortfolio {
  const PhotographyPortfolioModel({
    required super.id,
    required super.imageUrl,
    super.caption,
  });

  factory PhotographyPortfolioModel.fromJson(Map<String, dynamic> json) {
    return PhotographyPortfolioModel(
      id: json['id'] as String,
      imageUrl: json['image_url'] as String,
      caption: json['caption'] as String?,
    );
  }
}

class PhotographerModel extends Photographer {
  const PhotographerModel({
    required super.id,
    required super.name,
    required super.bio,
    super.avatarUrl,
    required super.genres,
    required super.rating,
    required super.reviewCount,
    required super.priceFrom,
    required super.city,
    required super.portfolio,
    required super.isAvailable,
    required super.equipment,
  });

  factory PhotographerModel.fromJson(Map<String, dynamic> json) {
    return PhotographerModel(
      id: json['id'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      genres: List<String>.from(json['genres'] as List? ?? []),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: json['review_count'] as int? ?? 0,
      priceFrom: (json['price_from'] as num?)?.toDouble() ?? 0,
      city: json['city'] as String? ?? '',
      portfolio: (json['portfolio'] as List? ?? [])
          .map((e) => PhotographyPortfolioModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isAvailable: json['is_available'] as bool? ?? true,
      equipment: List<String>.from(json['equipment'] as List? ?? []),
    );
  }
}
