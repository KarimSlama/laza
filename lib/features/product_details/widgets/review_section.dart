import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart';

import '../../../core/common/widgets/texts/read_more_text.dart';
import '../../../core/common/widgets/texts/text_span.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/cubit/review_cubit.dart';
import '../controller/cubit/review_state.dart';

class ReviewSection extends StatelessWidget {
  final String productId;
  const ReviewSection({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, state) {
        if (state is ReviewLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ReviewError) {
          return Center(child: Text('No Reviews yet'));
        } else if (state is ReviewLoaded) {
          final reviews = state.reviews;
          return reviews.isEmpty
              ? Center(child: const Text('No reviews yet'))
              : Column(
                  spacing: 10.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: reviews
                      .take(1)
                      .map((review) => _buildReviewItem(review, context))
                      .toList(),
                );
        } else if (state is ReviewRatingLoaded) {
          return const SizedBox.shrink();
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildReviewItem(review, BuildContext context) {
    return Column(
      spacing: 10.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(review.userAvatar),
              child: review.userAvatar.isEmpty
                  ? const Icon(Icons.person, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.userName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    DateFormat('dd MMM, yyyy')
                        .format(DateTime.parse(review.createdAt)),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                SpanText(
                    text: review.rating.toString(),
                    actionText: 'rating',
                    actionTextStyle: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(color: AppColors.grey)),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      Iconsax.star_1,
                      size: 16.sp,
                      color: index < review.rating.floor()
                          ? AppColors.orange
                          : AppColors.grey.withValues(alpha: .4),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        AppReadMoreText(
          text: review.comment,
          lines: 2,
        ),
      ],
    );
  }
}
