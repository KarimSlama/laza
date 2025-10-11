import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:laza/features/product_details/data/model/review_response.dart';
import 'package:laza/features/product_details/data/model/review_request.dart';

import 'review_constants_ep.dart';

part 'review_service.g.dart';

@RestApi()
abstract class ReviewService {
  factory ReviewService(Dio dio) = _ReviewService;

  @POST(ReviewConstantsEp.reviews)
  Future<List<ReviewResponse>> getProductReviews(@Body() Map<String, dynamic> body);
}
