import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:laza/core/common/widgets/buttons/main_elevated_button.dart';
import 'package:laza/core/common/widgets/texts/read_more_text.dart';
import 'package:laza/core/common/widgets/texts/section_heading.dart';
import 'package:laza/core/constants/spacing.dart';
import 'package:laza/core/helper/extensions.dart';
import 'package:laza/core/helper/helper_functions.dart';
import 'package:laza/core/service_locator/dependency_injections.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';
import 'package:laza/features/cart/controller/cubit/cart_state.dart';
import 'package:laza/features/home/data/model/products_response.dart';
import 'package:laza/features/product_details/controller/cubit/review_cubit.dart';
import 'package:laza/features/product_details/widgets/review_section.dart';

import '../../core/common/widgets/circular_container/circular_container_with_shadow.dart';
import 'widgets/calculate_total_price_widget.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Items product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<ReviewCubit>()..loadProductReviews(product.id),
        ),
        BlocProvider.value(
          value: getIt<CartCubit>(),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              spacing: 7.h,
              children: [
                Stack(
                  children: [
                    SizedBox(
                      height: AppHelperFunctions.screenHeight(context) / 2,
                      width: double.infinity,
                      child: Hero(
                        tag: product.id,
                        child: Image.network(
                          product.coverPictureUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFFB8E6D5),
                              child: const Center(
                                child: Icon(Icons.checkroom,
                                    size: 100, color: Colors.white),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // Header Buttons (Foreground)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircularContainerWithShadow(
                              icon: Iconsax.arrow_left_1_copy,
                              onPressed: () => context.pop(),
                            ),
                            CircularContainerWithShadow(
                              icon: Iconsax.heart,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(10),
                Column(
                  spacing: 10.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Info
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        spacing: 10.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '\$ ${product.price.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),

                          verticalSpace(10),
                          // Description
                          Text(
                            'Description',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          AppReadMoreText(text: product.description, lines: 3),

                          verticalSpace(10),

                          // Reviews
                          SectionHeading(text: 'Reviews'),

                          // Review Item
                          ReviewSection(productId: product.id),
                          // Total Price
                          CalculateTotalPriceWidget(price: product.price),
                        ],
                      ),
                    ),
                  ],
                ),
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, cartState) {
                    return Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 10, vertical: 8),
                      child: MainElevatedButton(
                        text: 'Add To Cart',
                        onPressed: () {
                          context.read<CartCubit>().addToCart(
                                product.id,
                                'M',
                              );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Product added to cart!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
