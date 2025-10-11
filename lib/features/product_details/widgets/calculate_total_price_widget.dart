import 'package:flutter/material.dart';

import '../../../core/helper/app_pricing_calculate.dart';

class CalculateTotalPriceWidget extends StatelessWidget {
  const CalculateTotalPriceWidget({
    super.key,
    required this.price,
  });

  final double price;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Price', style: Theme.of(context).textTheme.titleMedium),
            Text(
              'with VAT, SD',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        Text(
            '\$ ${AppPricingCalculator.calculateTotalPrice(price, 'EG').toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}
