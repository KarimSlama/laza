import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/core/routing/routes.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/helper/helper_functions.dart';
import '../controller/cubit/home_cubit.dart';
import '../controller/cubit/home_state.dart';

Widget buildProductCard(context, index) {
  return BlocBuilder<HomeCubit, HomeState>(
    buildWhen: (previous, current) =>
        current is ProductsLoading ||
        current is ProductsSuccess ||
        current is ProductsError,
    builder: (context, state) {
      final isLoading = state is ProductsLoading;
      switch (state) {
        case ProductsSuccess():
          return Skeletonizer(
            enabled: isLoading,
            child: GestureDetector(
              onTap: () => context.pushNamed(Routes.productDetailsScreen,
                  arguments: state.products.items[index]),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image
                    Expanded(
                      flex: 3,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15.r),
                              topRight: Radius.circular(15.r),
                            ),
                            child: Hero(
                              tag: state.products.items[index].id,
                              child: Image.network(
                                width: double.infinity,
                                height: 200.h,
                                fit: BoxFit.cover,
                                state.products.items[index].coverPictureUrl,
                                errorBuilder: (context, error, stackTrace) =>
                                    Center(
                                  child: Icon(Icons.broken_image,
                                      size: 60, color: Colors.grey),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 10.h,
                            right: 10.w,
                            child: Container(
                              padding: EdgeInsets.all(6.w),
                              decoration: BoxDecoration(
                                color: AppHelperFunctions.isDark(context)
                                    ? AppColors.grey.withValues(alpha: .1)
                                    : AppColors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: .1),
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.favorite_border,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Product Details
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Column(
                          spacing: 12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(state.products.items[index].name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleSmall),
                            Text('${state.products.items[index].price} \$',
                                style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );

        case ProductsError():
          return Text(state.error);
        default:
          return SizedBox.shrink();
      }
    },
  );
}
