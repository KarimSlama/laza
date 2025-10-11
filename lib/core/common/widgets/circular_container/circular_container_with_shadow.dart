import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../helper/helper_functions.dart';

class CircularContainerWithShadow extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const CircularContainerWithShadow({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppHelperFunctions.isDark(context)
            ? AppColors.black.withValues(alpha: .8)
            : AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        onPressed: onPressed,
      ),
    );
  }
}
