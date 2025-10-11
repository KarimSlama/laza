import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/helper/app_pricing_calculate.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';
import 'package:laza/features/cart/controller/cubit/cart_state.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';
import 'package:laza/features/cart/widgets/cart_list_items.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
        title: Text(
          'Cart',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF8F4EFF),
              ),
            );
          }

          if (state is CartError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<CartCubit>().loadLocalCart(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8F4EFF),
                    ),
                    child: const Text(
                      'Retry',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is CartLoaded) {
            if (state.cart.items.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.grey,
                      size: 64,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Your cart is empty',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              );
            }

            return _buildCartContent(context, state.cart);
          }

          return const SizedBox.shrink();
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cart Items
          CartListItems(cart: cart),

          const SizedBox(height: 24),

          // Delivery Address Section
          _buildDeliveryAddressSection(),

          const SizedBox(height: 24),

          // Order Info Section
          _buildOrderInfoSection(
            subtotal: subtotal,
            shippingCost: shippingCost,
            taxCost: double.parse(taxCost),
            totalAmount: totalAmount,
          ),

          const SizedBox(height: 24),

          // Checkout Button
          _buildCheckoutButton(context, totalAmount),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildDeliveryAddressSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery Address',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              IconButton(
                onPressed: () {
                  // TODO: Navigate to address selection
                },
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.location_on,
                color: Color(0xFFFF9500),
                size: 20,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Chhatak, Sunamgonj 12/8AB\nEgypt',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoSection({
    required double subtotal,
    required double shippingCost,
    required double taxCost,
    required double totalAmount,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Info',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 16),
          _buildOrderInfoRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
          _buildOrderInfoRow(
              'Shipping Cost', '\$${shippingCost.toStringAsFixed(2)}'),
          _buildOrderInfoRow('Tax Cost', '\$${taxCost.toStringAsFixed(2)}'),
          const Divider(color: Colors.grey, height: 24),
          _buildOrderInfoRow(
            'Total Amount',
            '\$${totalAmount.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoRow(String label, String value,
      {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal 
              ? Theme.of(context).textTheme.titleSmall
              : Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: isTotal 
              ? Theme.of(context).textTheme.titleSmall
              : Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(BuildContext context, double totalAmount) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Navigate to checkout
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Checkout functionality coming soon!'),
              backgroundColor: Color(0xFF8F4EFF),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8F4EFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Checkout',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
