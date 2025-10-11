import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza/core/common/widgets/buttons/main_elevated_button.dart';
import 'package:laza/core/constants/app_colors.dart';
import 'package:laza/core/constants/app_strings.dart';
import 'package:laza/features/cart/controller/cubit/cart_cubit.dart';

class CartErrorState extends StatelessWidget {
  final String errorMessage;
  
  const CartErrorState({
    super.key,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            color: AppColors.red,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            '${AppStrings.errorPrefix}$errorMessage',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          MainElevatedButton(
            text: AppStrings.reloadCart,
            onPressed: () => context.read<CartCubit>().loadLocalCart(),
          ),
        ],
      ),
    );
  }
}
