import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/core/helper/app_pricing_calculate.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';
import 'package:laza/features/cart/controller/cubit/cart_state.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';
import 'package:laza/features/cart/widgets/cart_empty_state.dart';
import 'package:laza/features/cart/widgets/cart_error_state.dart';
import 'package:laza/features/cart/widgets/cart_list_items.dart';
import 'package:laza/features/cart/widgets/checkout_button.dart';
import 'package:laza/features/cart/widgets/delivery_address_section.dart';
import 'package:laza/features/cart/widgets/order_info_section.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          AppStrings.cartTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          switch (state) {
            case CartLoading():
              return const Center(
                child: CircularProgressIndicator(),
              );
            case CartLoaded():
              if (state.cart.items.isEmpty) {
                return const CartEmptyState();
              }
              return _buildCartContent(context, state.cart);

            case CartError():
              return CartErrorState(errorMessage: state.message);

            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildCartContent(BuildContext context, CartResponse cart) {
    final subtotal = cart.items.fold<double>(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );

    final shippingCost = AppPricingCalculator.getShippingCost('Egypt');
    final taxCost = AppPricingCalculator.calculateTax(subtotal, 'Egypt');
    final totalAmount = subtotal + shippingCost + double.parse(taxCost);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 20.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cart Items
          CartListItems(cart: cart),

          // Delivery Address Section
          const DeliveryAddressSection(),

          // Order Info Section
          OrderInfoSection(
            subtotal: subtotal,
            shippingCost: shippingCost,
            taxCost: double.parse(taxCost),
            totalAmount: totalAmount,
          ),

          // Checkout Button
          const CheckoutButton(),
        ],
      ),
    );
  }

}
