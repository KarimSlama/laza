import 'package:flutter/material.dart';
import 'package:laza/core/constants/app_strings.dart';

class OrderInfoSection extends StatelessWidget {
  final double subtotal;
  final double shippingCost;
  final double taxCost;
  final double totalAmount;

  const OrderInfoSection({
    super.key,
    required this.subtotal,
    required this.shippingCost,
    required this.taxCost,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.orderInfo,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 16),
          _buildOrderInfoRow(AppStrings.subtotal, '\$${subtotal.toStringAsFixed(2)}', context),
          _buildOrderInfoRow(AppStrings.shippingCost, '\$${shippingCost.toStringAsFixed(2)}', context),
          _buildOrderInfoRow(AppStrings.taxCost, '\$${taxCost.toStringAsFixed(2)}', context),
          const Divider(color: Colors.grey, height: 24),
          _buildOrderInfoRow(
            AppStrings.totalAmount,
            '\$${totalAmount.toStringAsFixed(2)}',
            context,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoRow(String label, String value, BuildContext context, {bool isTotal = false}) {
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
}
