import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/features/product_details/data/repository/review_repository.dart';

import 'review_state.dart';

class ReviewCubit extends Cubit<ReviewState> {
  final ReviewRepository reviewRepository;
  
  ReviewCubit(this.reviewRepository) : super(ReviewInitial());

  void loadProductReviews(String productId) async {
    emit(ReviewLoading());
    final result = await reviewRepository.getProductReviews(productId);
     
    result.when(
      success: (reviews) => emit(ReviewLoaded(reviews)),
      failure: (error) => emit(ReviewError(error.toString())),
    );
  }

}
