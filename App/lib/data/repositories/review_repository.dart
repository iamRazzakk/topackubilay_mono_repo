import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/review_models.dart';

class ReviewRepository {
  ReviewRepository(this._api);

  final ApiClient _api;

  /// Reviews about someone (targetType: customer / technician / company).
  Future<Paginated<ReviewModel>> forTarget(String targetType, String targetId, {int page = 1}) => _api.get(
        ApiEndpoints.reviews,
        query: {'targetType': targetType, 'targetId': targetId, 'page': page, 'limit': 10},
        map: Mappers.page(ReviewModel.fromJson),
      );

  Future<Paginated<ReviewModel>> mine({int page = 1}) =>
      _api.get(ApiEndpoints.myReviews, query: {'page': page, 'limit': 10}, map: Mappers.page(ReviewModel.fromJson));

  Future<Paginated<AppealModel>> myAppeals({int page = 1}) =>
      _api.get(ApiEndpoints.myAppeals, query: {'page': page, 'limit': 10}, map: Mappers.page(AppealModel.fromJson));

  Future<ReviewModel> create({required String jobId, required int rating, String? text}) => _api.post(
        ApiEndpoints.reviews,
        body: {'jobId': jobId, 'rating': rating, if (text != null && text.isNotEmpty) 'text': text},
        map: Mappers.object(ReviewModel.fromJson),
      );

  Future<AppealModel> appeal(String reviewId, {required String category, String? description}) => _api.post(
        ApiEndpoints.reviewAppeal(reviewId),
        body: {'category': category, if (description != null && description.isNotEmpty) 'description': description},
        map: Mappers.object(AppealModel.fromJson),
      );
}
