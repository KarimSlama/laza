import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';
import 'package:laza/features/cart/data/model/cart_response.dart';

class CartListItems extends StatelessWidget {
  final CartResponse cart;

  const CartListItems({
    super.key,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children:
          cart.items.map((item) => _buildCartItem(context, item)).toList(),
    );
  }

  Widget _buildCartItem(BuildContext context, CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Product Image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.productCoverUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image,
                        color: Colors.grey,
                        size: 32,
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.productName,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                     Text(
                       '${AppStrings.weightInGrams}${item.weightInGrams.toStringAsFixed(1)}',
                       style: Theme.of(context).textTheme.bodySmall,
                     ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${item.totalPrice.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => context
                              .read<CartCubit>()
                              .decrementQuantity(item.productId),
                          icon: const Icon(
                            Iconsax.arrow_circle_down_copy,
                            size: 20,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '${item.quantity}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        IconButton(
                          onPressed: () => context
                              .read<CartCubit>()
                              .incrementQuantity(item.productId),
                          icon: const Icon(
                            Iconsax.arrow_circle_up_copy,
                            size: 20,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {
                            _showRemoveDialog(context, item);
                          },
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 20,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showRemoveDialog(BuildContext context, CartItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2A2A2A),
          title: Text(
            AppStrings.removeItem,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          content: Text(
            '${AppStrings.removeItemConfirmation} "${item.productName}" ${AppStrings.fromYourCart}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                AppStrings.cancel,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                       color: Colors.grey,
                     ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<CartCubit>().removeFromCart(item.productId);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(AppStrings.itemRemovedFromCart),
                  ),
                );
              },
              child: Text(
                AppStrings.remove,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                       color: Colors.red,
                     ),
              ),
            ),
          ],
        );
      },
    );
  }
}
