import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:laza/core/common/widgets/layouts/grid_view_layout.dart';
import 'package:laza/core/common/widgets/text_form/custom_text_field.dart';
import 'package:laza/core/common/widgets/texts/section_heading.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/constants/spacing.dart';
import 'package:laza/core/helper/helper_functions.dart';
import 'package:laza/core/service_locator/dependency_injections.dart';
import 'package:laza/features/home/controller/cubit/home_cubit.dart';
import 'package:laza/gen/assets.gen.dart';

import '../../core/constants/app_strings.dart';
import 'widgets/build_categories.dart';
import 'widgets/build_products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>()
        ..fetchCategories()
        ..fetchProducts(),
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Iconsax.bag_2_copy))
          ],
          leading: IconButton(
              onPressed: () {}, icon: SvgPicture.asset(Assets.icons.menu)),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              spacing: 10.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Text(AppStrings.hello,
                    style: Theme.of(context).textTheme.headlineMedium),
                Text(AppStrings.welcomeToLaza,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(color: AppColors.grey)),
                verticalSpace(10),
                Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: CustomTextField(
                          controller: TextEditingController(),
                          isBorderEnabled: false,
                          hintText: AppStrings.searchHint,
                          prefixIcon: Icon(
                            Iconsax.search_normal_1_copy,
                            color: Colors.grey[400],
                            size: 22.sp,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(Iconsax.microphone_2,
                          color: Colors.white, size: 22.sp),
                    ),
                  ],
                ),

                SectionHeading(text: AppStrings.chooseBrand),

                SizedBox(
                  height: 50.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) =>
                        buildCategoriesChip(context, index),
                  ),
                ),

                SectionHeading(text: AppStrings.newArrival, onPressed: () {}),

                // Products Grid

                GridViewLayout(
                  itemCount: 4,
                  itemBuilder: (context, index) =>
                      buildProductCard(context, index),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
