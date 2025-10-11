import 'package:laza/core/networking/api_result.dart';
import 'package:laza/core/networking/api_error_handler.dart';
import 'package:laza/features/product_details/data/model/review_response.dart';
import 'package:laza/features/product_details/data/network/review_service.dart';

class ReviewRepository {
  final ReviewService reviewService;

  const ReviewRepository(this.reviewService);

  Future<ApiResult<List<ReviewResponse>>> getProductReviews(String productId) async {
    try {
      final body = {'productId': productId};
      final response = await reviewService.getProductReviews(body);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
