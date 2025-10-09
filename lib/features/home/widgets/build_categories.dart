import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza/core/helper/helper_functions.dart';
import 'package:laza/features/home/controller/cubit/home_cubit.dart';
import 'package:laza/features/home/controller/cubit/home_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/app_colors.dart';

Widget buildCategoriesChip(context, index) {
  return BlocBuilder<HomeCubit, HomeState>(
    buildWhen: (previous, current) =>
        current is CategoriesLoading ||
        current is CategoriesSuccess ||
        current is CategoriesError,
    builder: (context, state) {
      final isLoading = state is CategoriesLoading;

      if (state is! CategoriesSuccess && !isLoading) {
        return SizedBox.shrink();
      }

      return Skeletonizer(
        enabled: isLoading,
        child: Container(
          margin: EdgeInsets.only(right: 10.w),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppHelperFunctions.isDark(context)
                ? AppColors.grey.withValues(alpha: .1)
                : Colors.grey[100],
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Row(
            spacing: 14.w,
            children: [
              isLoading
                  ? Bone.square(
                      size: 24.w, borderRadius: BorderRadius.circular(4.r))
                  : SvgPicture.network(
                      (state as CategoriesSuccess)
                          .categories
                          .categories[index]
                          .coverPictureUrl,
                      color: AppHelperFunctions.isDark(context)
                          ? AppColors.white
                          : AppColors.black,
                      width: 24.w,
                    ),
              Text(
                isLoading
                    ? 'Category Name'
                    : (state as CategoriesSuccess)
                        .categories
                        .categories[index]
                        .name,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    },
  );
}