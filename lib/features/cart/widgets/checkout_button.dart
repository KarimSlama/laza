import 'package:flutter/material.dart';
import 'package:laza/core/common/widgets/buttons/main_elevated_button.dart';
import 'package:laza/core/constants/app_strings.dart';

class CheckoutButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CheckoutButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MainElevatedButton(
      text: AppStrings.checkout,
      onPressed: onPressed ?? () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.checkoutFunctionalityComingSoon),
          ),
        );
      },
    );
  }
}
