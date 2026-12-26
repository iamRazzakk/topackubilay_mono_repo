import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';
import 'common_models.dart';

class AppealRef {
  const AppealRef({required this.id, required this.code, required this.status, required this.category});

  factory AppealRef.fromJson(Object? json) {
    final map = asMap(json);
    return AppealRef(
      id: asString(map['id']),
      code: asString(map['code']),
      status: asString(map['status'], 'open'),
      category: asString(map['category']),
    );
  }

  final String id;
  final String code;
  final String status;
  final String category;
}

class ReviewModel {
  const ReviewModel({
    required this.id,
    required this.code,
    required this.rating,
    required this.author,
    this.text,
    this.status,
    this.appeal,
    this.createdAt,
  });

  factory ReviewModel.fromJson(JsonMap json) => ReviewModel(
        id: asString(json['id']),
        code: asString(json['code']),
        rating: asInt(json['rating']),
        author: PartyRef.fromJson(json['author']),
        text: asStringOrNull(json['text']),
        status: asStringOrNull(json['status']),
        appeal: json['appeal'] == null ? null : AppealRef.fromJson(json['appeal']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String code;
  final int rating;
  final PartyRef author;
  final String? text;
  final String? status;
  final AppealRef? appeal;
  final DateTime? createdAt;

  bool get canAppeal => appeal == null;
}

class AppealModel {
  const AppealModel({
    required this.id,
    required this.code,
    required this.category,
    required this.status,
    this.description,
    this.reviewCode,
    this.reviewRating,
    this.reviewText,
    this.createdAt,
  });

  factory AppealModel.fromJson(JsonMap json) {
    final review = asMap(json['review']);
    return AppealModel(
      id: asString(json['id']),
      code: asString(json['code']),
      category: asString(json['category']),
      status: asString(json['status'], 'open'),
      description: asStringOrNull(json['description']),
      reviewCode: asStringOrNull(review['code']),
      reviewRating: review['rating'] == null ? null : asInt(review['rating']),
      reviewText: asStringOrNull(review['text']),
      createdAt: asDate(json['createdAt']),
    );
  }

  final String id;
  final String code;
  final String category;

  /// open / review_removed / dismissed
  final String status;
  final String? description;
  final String? reviewCode;
  final int? reviewRating;
  final String? reviewText;
  final DateTime? createdAt;

  String get statusLabel => switch (status) {
        'open' => l10n.modelsAppealUnderReview,
        'review_removed' => l10n.modelsAppealReviewRemoved,
        'dismissed' => l10n.modelsAppealDismissed,
        _ => status,
      };
}
