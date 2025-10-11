
import 'package:laza/features/product_details/data/model/review_response.dart';

sealed class ReviewState {}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewLoaded extends ReviewState {
  final List<ReviewResponse> reviews;
  ReviewLoaded(this.reviews);
}

class ReviewError extends ReviewState {
  final String message;
  ReviewError(this.message);
}

class ReviewRatingLoaded extends ReviewState {
  final double rating;
  ReviewRatingLoaded(this.rating);
}
